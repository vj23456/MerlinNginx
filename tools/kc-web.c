/* MerlinNginx: musl, liblzma and zlib. Never set setuid on this program. */
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <grp.h>
#include <limits.h>
#include <lzma.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/prctl.h>
#include <sys/stat.h>
#include <unistd.h>
#include <zlib.h>

#define REQUIRE(test) do { if (!(test)) { fprintf(stderr, "kc-web: rejected at %d\n", __LINE__); exit(1); } } while (0)

/* Only used on the hash-verified, locally installed runtime, never uploads. */
static void core(void) {
    lzma_stream s = LZMA_STREAM_INIT;
    unsigned char in[32768], out[32768];
    REQUIRE(lzma_stream_decoder(&s, 48ull << 20, 0) == LZMA_OK);
    for (;;) {
        if (!s.avail_in) {
            s.next_in = in;
            s.avail_in = fread(in, 1, sizeof in, stdin);
            REQUIRE(!ferror(stdin));
        }
        s.next_out = out;
        s.avail_out = sizeof out;
        lzma_ret ret = lzma_code(&s, feof(stdin) ? LZMA_FINISH : LZMA_RUN);
        size_t n = sizeof out - s.avail_out;
        REQUIRE(s.total_out <= (32u << 20) && fwrite(out, 1, n, stdout) == n);
        if (ret == LZMA_STREAM_END) break;
        REQUIRE(ret == LZMA_OK);
    }
    lzma_end(&s);
    REQUIRE(!fflush(stdout));
}

/* Untar a bounded set of plain ustar files into a NEW directory.
 * Do not pass user paths to a shell, tar, or a second parser. */
static unsigned octal(const unsigned char *s, size_t n) {
    unsigned v = 0;
    for (; n && *s == ' '; ++s, --n) {}
    REQUIRE(n && *s >= '0' && *s <= '7');
    for (; n && *s >= '0' && *s <= '7'; ++s, --n) {
        REQUIRE(v <= UINT_MAX / 8);
        v = v * 8 + (*s - '0');
    }
    REQUIRE(!n || !*s || *s == ' ');
    return v;
}

static void site(const char *archive, unsigned limit) {
    int fd = open(archive, O_RDONLY | O_NOFOLLOW | O_NONBLOCK);
    struct stat st;
    REQUIRE(fd >= 0 && fstat(fd, &st) == 0 && S_ISREG(st.st_mode));
    gzFile z = gzdopen(fd, "rb");
    REQUIRE(z && !gzdirect(z));
    unsigned char h[512], zero[512] = {0};
    unsigned files = 0, blocks = 0;
    for (unsigned entry = 0; ; entry++) {
        REQUIRE(entry < 2048 && gzread(z, h, 512) == 512);
        if (memcmp(h, zero, 512) == 0) {
            REQUIRE(gzread(z, h, 512) == 512 && !memcmp(h, zero, 512));
            break;
        }
        unsigned sum = 0;
        for (int i = 0; i < 512; i++) sum += (i >= 148 && i < 156) ? 32 : h[i];
        REQUIRE(sum == octal(h + 148, 8));
        int dir = h[156] == '5';
        REQUIRE(dir || h[156] == 0 || h[156] == '0');
        unsigned size = octal(h + 124, 12);
        REQUIRE(size <= 16u * 1024 * 1024 && (!dir || !size));
        blocks += 4096 + ((size + 4095u) & ~4095u);
        REQUIRE(blocks <= limit);
        char path[260];
        if (!memcmp(h + 257, "ustar\0", 6) && h[345])
            snprintf(path, sizeof path, "%.155s/%.100s", h+345, h);
        else
            snprintf(path, sizeof path, "%.100s", h);
        REQUIRE(path[0] && path[0] != '/' && !strchr(path, '\\'));
        for (unsigned char *s=(unsigned char *)path; *s; ++s) REQUIRE(*s >= 32);
        int parent = open(".", O_DIRECTORY | O_RDONLY);
        REQUIRE(parent >= 0);
        char *save, *part = strtok_r(path, "/", &save);
        int out = -1;
        while (part) {
            char *next = strtok_r(NULL, "/", &save);
            REQUIRE(strcmp(part, "..") != 0);
            if (dir || next) {
                REQUIRE(mkdirat(parent, part, 0755) == 0 || errno == EEXIST);
                int d = openat(parent, part, O_DIRECTORY | O_RDONLY | O_NOFOLLOW);
                REQUIRE(d >= 0);
                close(parent);
                parent = d;
            } else {
                out = openat(parent, part, O_WRONLY | O_CREAT | O_EXCL | O_NOFOLLOW, 0644);
                REQUIRE(out >= 0);
            }
            part = next;
        }
        close(parent);
        if (dir) continue;
        REQUIRE(out >= 0);
        while (size) {
            size_t n = size > 512 ? 512 : size;
            REQUIRE(gzread(z, h, 512) == 512 && write(out, h, n) == (ssize_t)n);
            size -= n;
        }
        REQUIRE(close(out) == 0);
        ++files;
    }
    /* Consume padding and require an intact gzip trailer. */
    for (int i = 0; ; ++i) {
        int n = gzread(z, h, 512);
        REQUIRE(n >= 0 && i < 256 && !memcmp(h, zero, (size_t)n));
        if (!n) break;
    }
    REQUIRE(files && gzclose(z) == Z_OK);
}

int main(int argc, char **argv) {
    if (argc == 2 && !strcmp(argv[1], "core")) core();
    else if (argc == 4 && !strcmp(argv[1], "site")) {
        unsigned long n = strtoul(argv[3], NULL, 10);
        REQUIRE(n > 0 && n <= 32768);
        umask(022);
        site(argv[2], n * 1024);
    } else if (argc >= 3 && !strcmp(argv[1], "run")) {
        REQUIRE(setgroups(0, NULL) == 0 && setgid(65534) == 0 && setuid(65534) == 0);
        REQUIRE(prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) == 0);
        umask(027);
        execv(argv[2], argv + 2);
        perror("execv");
        return 1;
    } else return 2;
    return 0;
}
