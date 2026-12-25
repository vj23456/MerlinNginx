set -eo pipefail
a=$1; triple=$2; archflags=$3; CC=$triple-gcc
w=$PWD;d=$w/$a-dev/root/usr
cp -L "$a/root/usr/lib/"lib{ssl,crypto}.so.3 "$d/lib/"
mkdir -p "$a/curl";tar xf curl.tar.xz -C "$a/curl" --strip-components=1
cd "$a/curl"
env CC="$CC" CFLAGS="-Os $archflags -ffunction-sections -fdata-sections" LDFLAGS="-Wl,--gc-sections -Wl,-rpath-link,$d/lib -L$d/lib" CPPFLAGS="-I$d/include" PKG_CONFIG=false ./configure --host="$triple" --with-openssl="$d" --with-zlib="$d" --enable-shared --disable-static --disable-docs --disable-manual --disable-ldap --disable-ldaps --disable-rtsp --disable-smb --disable-telnet --disable-dict --disable-mqtt --disable-gopher --disable-tftp --without-libidn2 --without-libpsl --without-libssh2 --without-nghttp2 --without-brotli --without-zstd --with-ca-bundle=/etc/ssl/certs/ca-certificates.crt --without-ca-path
make -C lib -j8
"$triple-strip" -s -o "$w/$a/libcurl.so.4" lib/.libs/libcurl.so.4
readelf -d "$w/$a/libcurl.so.4" |grep NEEDED
