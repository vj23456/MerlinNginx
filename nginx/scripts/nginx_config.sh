#!/bin/sh
# BusyBox ash. The UI and the boot hooks share the same locked state changes.
. /koolshare/scripts/base.sh
umask 022
ROOT=/koolshare/nginx
HELPER=$ROOT/kc-web
CFG=/koolshare/configs/nginx
WWW=$CFG/www
RUN=/tmp/kc-nginx
CORE=$RUN/core
WORK=$RUN/work
LOG=/tmp/upload/nginx_log.txt
NG=$CFG/nginx/nginx.conf
PHP=$CFG/php8-fpm.ini
enabled() { [ "$(dbus get "nginx_$1")" = 1 ]; }
say() { printf '【%s】: %s\n' "$(date '+%Y年%m月%d日 %H:%M:%S')" "$*"; }
hook() {
    local cmd key label
    case "$1" in
        custom_cmd) key=nginx_start_b64; label=启动 ;;
        custom_stop_cmd) key=nginx_stop_b64; label=关闭 ;;
        *) return 1 ;;
    esac
    if [ "$1" = custom_cmd ]; then
        enabled cmd_enable || return 0
    else
        # 启动命令执行过就记录状态，即使之后关闭开关也要补执行一次关闭命令，避免残留进程
        enabled cmd_enable || [ -f "$RUN/cmd_active" ] || return 0
        rm -f "$RUN/cmd_active"
    fi
    cmd=$(dbus get "$key" | /bin/base64 -d) || return 1
    [ -n "$cmd" ] || return 0
    [ "$1" = custom_cmd ] && : >"$RUN/cmd_active"
    # Never include command text, output or secrets in the Web log.
    say "▶️执行自定义${label}命令…"
    set -- 30
    if timeout --help 2>&1 | grep -q -- '-t SECS';then set -- -t 30;fi
    if timeout "$@" /bin/sh -c "$cmd" </dev/null >/dev/null 2>&1 9>&-; then
        say "🟢自定义${label}命令执行完成"
    else
        say "🔴自定义${label}命令执行失败或超时。"
    fi
}
pid_for() {
    local p
    [ -f "$RUN/$1.pid" ] || return 1
    read -r p <"$RUN/$1.pid"
    case "$p" in ''|*[!0-9]*) return 1 ;; esac
    [ "$p" -gt 1 ] && [ "$(readlink "/proc/$p/exe")" = "$CORE/loader" ] || return 1
    echo "$p"
}
ready() {
    pid_for nginx >/dev/null || return 1
    if enabled php_enable; then pid_for php >/dev/null && [ -S "$WORK/php.sock" ] || return 1; fi
}
runtime() {
    [ -d "$CORE" ] && [ -x "$CORE/loader" ] && return 0
    local src="$RUN/stage" checksum
    checksum=$(openssl dgst -sha256 "$ROOT/core.xz" | awk '{print $NF}')
    [ -n "$checksum" ] && [ "$checksum" = "$(awk '$2=="core.xz"{print $1}' "$ROOT/SHA256SUMS")" ] ||
        { say "❌运行包校验失败，请重新安装插件。"; return 1; }
    rm -f "$RUN/decode-ok"
    rm -rf "$src"
    mkdir "$src" || return 1
    ( "$HELPER" core <"$ROOT/core.xz" && touch "$RUN/decode-ok" ) | tar -xf - -C "$src" &&
        [ -f "$RUN/decode-ok" ] && [ -x "$src/loader" ] && [ -x "$src/nginx" ] && [ -x "$src/php-fpm" ] ||
        { rm -rf "$src" "$RUN/decode-ok"; say "❌运行环境解包失败，请重新安装插件。"; return 1; }
    rm -f "$RUN/decode-ok"
    mv "$src" "$CORE" || return 1
}
ensure_dirs() {
    # 从 nginx 校验失败日志中提取缺失路径，补齐其父目录，兼容任意配置写法与 include
    local p d created=0
    while IFS= read -r p; do
        case "$p" in
            /*/*) d=${p%/*} ;;
            *) continue ;;
        esac
        [ -d "$d" ] && continue
        mkdir -p "$d" 2>/dev/null || continue
        chown -R 65534:65534 "$d" 2>/dev/null
        created=1
    done <<EOF
$(sed -n 's/.*[()] "\([^"]*\)" failed (2: No such file or directory).*/\1/p' "$RUN/test.log")
EOF
    [ "$created" = 1 ]
}
test_conf() {
    local i=0 kind=$1 conf=$2
    while :; do
        if [ "$kind" = nginx ]; then ng_test "$conf"; else php_test "$conf"; fi >"$RUN/test.log" 2>&1 && return 0
        [ "$kind" = nginx ] && [ "$i" -lt 10 ] && ensure_dirs || break
        i=$((i+1))
    done
    say "❌配置校验失败，保留原配置："; head -c 512 "$RUN/test.log"; echo; return 1
}
prepare_env() {
    runtime || return 1
    export PHP_INI_SCAN_DIR="$RUN/empty" TMPDIR="$WORK" HOME="$WORK"
    mkdir -p "$WORK" "$WORK/logs" "$RUN/empty" || return 1
    [ ! -L "$WORK" ] && chown -R 65534:65534 "$WORK" && chmod 700 "$WORK" || return 1
    local ip
    if enabled firewall; then
        echo 'listen 8866;'
        [ ! -s /proc/net/if_inet6 ] && [ ! -f /proc/net/if_inet6 ] || echo 'listen [::]:8866;'
    else
        echo 'listen 127.0.0.1:8866;'
        ip=$(nvram get lan_ipaddr)
        if echo "$ip" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$' && [ "$ip" != 127.0.0.1 ]; then
            echo "listen $ip:8866;"
        fi
    fi >"$RUN/listen.conf"
}
run_low() {
    "$HELPER" run "$CORE/loader" --library-path "$CORE" "$@" 9>&-
}
run_root() {
    "$CORE/loader" --library-path "$CORE" "$@" 9>&-
}
run() {
    if enabled root_enable; then run_root "$@"; else run_low "$@"; fi
}
root_user() {
    # 部分固件的 UID 0 账户为 admin 且组名不同，nginx 只写用户名时还会按同名查找组
    local u gid grp
    u=$(awk -F: '$3==0 && $1 ~ /^[A-Za-z_][A-Za-z0-9_-]*$/ {print $1; exit}' /etc/passwd 2>/dev/null)
    gid=$(awk -F: -v u="${u:-root}" '$1==u {print $4; exit}' /etc/passwd 2>/dev/null)
    grp=$(awk -F: -v g="${gid:-0}" '$3==g && $1 ~ /^[A-Za-z_][A-Za-z0-9_-]*$/ {print $1; exit}' /etc/group 2>/dev/null)
    echo "${u:-root} ${grp:-root}"
}
ng_test() {
    local g="daemon off; pid $WORK/master.pid;"
    enabled root_enable && g="$g user $(root_user);"
    run "$CORE/nginx" -e stderr -p "$WORK/" -g "$g" -t -c "$1"
}
php_test() {
    run_low "$CORE/php-fpm" -t -c "$CFG/php.ini" -y "$1"
}
# Only manage the plugin's dedicated chain, never other INPUT rules.
fw_clear() {
    local tool
    for tool in iptables ip6tables; do
        "$tool" -nL KC_NGX_8866 >/dev/null 2>&1 || continue
        "$tool" -D INPUT -j KC_NGX_8866 2>/dev/null
        "$tool" -F KC_NGX_8866 2>/dev/null
        "$tool" -X KC_NGX_8866 2>/dev/null
    done
}
ports() {
    local np min=1024
    np=$(pid_for nginx) || return
    enabled root_enable && min=1
    netstat -lntp 2>/dev/null | awk -v p="$np/" -v min="$min" 'index($NF,p)==1 && /LISTEN/ {
       addr=$4; sub(/:[0-9]+$/, "", addr); sub(/^.*:/,"",$4)
       if ($4+0>=min && $4+0<=65535) print (index(addr,":")?"6":"4"),addr,$4
    }' | sort -u
}
firewall() {
    local family tool ports port
    fw_clear
    ports >"$RUN/ports"
    dbus set nginx_port="$(awk '!seen[$3]++{printf "%s%s",s,$3;s=","}' "$RUN/ports")"
    enabled firewall || return 0
    for family in 4 6;do
        tool=iptables; [ "$family" = 4 ] || tool=ip6tables
        ports=$(awk -v f="$family" '$1==f && ($2=="0.0.0.0" || $2=="::"){print $3}' "$RUN/ports")
        [ -n "$ports" ] || continue
        "$tool" -N KC_NGX_8866 || return 1
        for port in $ports; do
            "$tool" -A KC_NGX_8866 -p tcp --dport "$port" -j ACCEPT || return 1
        done
        "$tool" -I INPUT -j KC_NGX_8866 || return 1
    done
}
stop_instance() {
    local name p i
    for name in nginx php; do
        p=$(pid_for "$name") || continue
        kill -QUIT "$p" 2>/dev/null
        i=0
        while pid_for "$name" >/dev/null; do
            i=$((i+1))
            [ "$i" != 20 ] || kill -TERM "$p" 2>/dev/null
            [ "$i" -le 40 ] || { say "🔴$name 进程未退出，已停止操作。"; return 1; }
            usleep 100000
        done
    done
    rm -f "$RUN/nginx.pid" "$RUN/php.pid" "$WORK/php.sock" "$WORK/master.pid"
    dbus set nginx_status="已停止"
    dbus set nginx_port=
}
stop_all() {
    local active=0
    pid_for nginx >/dev/null && active=1
    cru d kcNginxWatch >/dev/null 2>&1
    fw_clear
    if pid_for nginx >/dev/null || pid_for php >/dev/null; then
        say "⛔关闭 Nginx 和 PHP-FPM 进程…"
    fi
    stop_instance || return 1
    if [ "$active" = 1 ] || [ -f "$RUN/cmd_active" ]; then hook custom_stop_cmd; fi
    rm -rf "$WORK" "$CORE" "$RUN/empty"
    say "✅Nginx 和 PHP-FPM 已停止"
}
launch() {
    local i=0 ng_g="daemon off; pid $WORK/master.pid;"
    if enabled php_enable;then
        nohup env -i PATH=/bin:/usr/bin HOME="$WORK" TMPDIR="$WORK" PHP_INI_SCAN_DIR="$RUN/empty" "$HELPER" run "$CORE/loader" --library-path "$CORE" "$CORE/php-fpm" -F -c "$CFG/php.ini" -y "$PHP" </dev/null >"$RUN/php.log" 2>&1 9>&- &
        echo $! >"$RUN/php.pid"
    fi
    if enabled root_enable; then
        ng_g="$ng_g user $(root_user);"
        nohup env -i PATH=/bin:/usr/bin HOME="$WORK" TMPDIR="$WORK" PHP_INI_SCAN_DIR="$RUN/empty" "$CORE/loader" --library-path "$CORE" "$CORE/nginx" -e stderr -p "$WORK/" -g "$ng_g" -c "$NG" </dev/null >"$RUN/nginx.log" 2>&1 9>&- &
    else
        nohup env -i PATH=/bin:/usr/bin HOME="$WORK" TMPDIR="$WORK" PHP_INI_SCAN_DIR="$RUN/empty" "$HELPER" run "$CORE/loader" --library-path "$CORE" "$CORE/nginx" -e stderr -p "$WORK/" -g "$ng_g" -c "$NG" </dev/null >"$RUN/nginx.log" 2>&1 9>&- &
    fi
    echo $! >"$RUN/nginx.pid"
    while [ "$i" -lt 40 ];do
        usleep 150000
        if ready && [ -s "$WORK/master.pid" ] && [ "$(cat "$WORK/master.pid")" = "$(pid_for nginx)" ]; then
            return 0
        fi
        i=$((i+1))
    done
    say "🔴Nginx 启动失败，请检查端口冲突和配置！"
    for f in "$RUN/nginx.log" "$RUN/php.log";do
        [ ! -f "$f" ] || [ -L "$f" ] || tail -n 3 "$f" | head -c 500
        echo
    done
    stop_instance
    return 1
}
start_all() {
    local np pp was_active=0
    say "🟠启动 Nginx 服务，准备运行环境并校验配置…"
    prepare_env && test_conf nginx "$NG" || return 1
    if enabled php_enable; then
        [ -c /dev/null ] || { say "❌系统 /dev/null 异常，PHP 无法启动，请联系管理员。"; return 1; }
        test_conf php "$PHP" || return 1
    fi
    fw_clear
    pid_for nginx >/dev/null && was_active=1
    stop_instance || return 1
    if [ "$was_active" = 1 ] || [ -f "$RUN/cmd_active" ]; then hook custom_stop_cmd; fi
    launch || return 1
    if ! firewall;then
        fw_clear; dbus set nginx_firewall=0
        say "🔴外部访问规则应用失败，已撤销。"
        stop_instance; return 1
    fi
    dbus set nginx_status="运行中"
    dbus set nginx_htpcore="$(run "$CORE/nginx" -v 2>&1 | awk -F/ '/nginx version/{print "Nginx "$2}')"
    dbus set nginx_phpcore="$(run_low "$CORE/php-fpm" -c "$CFG/php.ini" -v 2>&1 | awk '/^PHP [0-9]/{print "PHP "$2;exit}')"
    cru d kcNginxWatch >/dev/null 2>&1
    if enabled watchdog;then cru a kcNginxWatch "*/1 * * * * /koolshare/scripts/nginx_config.sh scan";fi
    np=$(pid_for nginx)
    say "🟢Nginx 启动成功，PID：${np}，端口：$(dbus get nginx_port)"
    if enabled php_enable; then
        pp=$(pid_for php)
        say "🟢PHP-FPM 启动成功，PID：${pp}"
    fi
    hook custom_cmd
    return 0
}
status() {
    local n p
    n=$(pid_for nginx)
    p=$(pid_for php)
    if [ -n "$n" ];then n="Nginx 运行正常（PID $n）"
    elif enabled enable;then n="Nginx 未运行";else n="Nginx 未启用";fi
    if [ -n "$p" ];then p="PHP 运行正常（PID $p）"
    elif enabled enable && enabled php_enable;then p="PHP 未运行";else p="PHP 未启用";fi
    http_response "$n|$p"
}
target() {
    case "$(dbus get nginx_conf_target)" in
        nginx) kind=nginx; file=$NG ;;
        php) kind=php; file=$PHP ;;
        *) return 1 ;;
    esac
}
edit() {
    local count i=0
    count=$(dbus get nginx_edit_count)
    case "$count" in ''|*[!0-9]*) return 1;; esac
    [ "$count" -ge 1 ] && [ "$count" -le 64 ] || return 1
    while [ "$i" -lt "$count" ];do
        dbus get "nginx_edit_content_$i"
        i=$((i+1))
    done | tr -d '\r\n' | /bin/base64 -d >"$RUN/incoming"
}
save_conf() {
    local kind file tmp
    target || return 1
    tmp="$file.new"
    if [ "$1" = uploadconf ]; then
        [ -f /tmp/upload/nginx_upload_conf ] && [ ! -L /tmp/upload/nginx_upload_conf ] || return 1
        mv -f /tmp/upload/nginx_upload_conf "$RUN/incoming" || return 1
    else
        edit || return 1
    fi
    [ -s "$RUN/incoming" ] && [ "$(wc -c <"$RUN/incoming")" -le 65536 ] || { say "❌配置须在 1 至 65536 字节之间。"; return 1; }
    cp "$RUN/incoming" "$tmp" && chmod 644 "$tmp" && prepare_env && test_conf "$kind" "$tmp" ||
        { rm -f "$tmp"; return 1; }
    cp "$file" "$file.prev" && mv -f "$tmp" "$file" || return 1
    if enabled enable && ! start_all;then
        say "⚠️新配置无法启动，恢复上一份配置。"
        mv -f "$file.prev" "$file"
        start_all || say "🔴旧配置也未能启动，请检查。"
        return 1
    fi
    rm -f "$file.prev"
    say "✅配置已通过校验并保存"
}
site_upload() {
    local up=/tmp/upload/nginx_upload_www.tar.gz tmp=$CFG/.site.$$ limit
    [ -f "$up" ] && [ ! -L "$up" ] && [ -s "$up" ] || return 1
    limit=$(df -k /jffs | awk 'END{print $4-2048}')
    [ "$limit" -gt 0 ] || { say "❌JFFS 空间不足。";return 1; }
    [ "$limit" -lt 32768 ] || limit=32768
    mkdir "$tmp" || return 1
    if ! (cd "$tmp" && "$HELPER" site "$up" "$limit");then
        rm -rf "$tmp"; rm -f "$up"
        say "❌站点包无效、超出空间或含不支持的路径和链接，原站点未变。";return 1
    fi
    rm -f "$up"
    if [ -d "$tmp/www" ] && [ "$(ls -A "$tmp" | wc -l)" -eq 1 ];then
        mv "$tmp/www" "$tmp.inner" && rmdir "$tmp" && mv "$tmp.inner" "$tmp" || return 1
    fi
    mv "$WWW" "$tmp.old" || return 1
    mv "$tmp" "$WWW" || { mv "$tmp.old" "$WWW";return 1; }
    rm -rf "$tmp.old"
    say "✅站点已更新"
}
web_action() {
    case "$1" in
        web_submit)
            local mode
            mode=$(dbus get nginx_enable)
            [ "$mode" != 2 ] || dbus set nginx_enable=1
            if enabled enable;then
                if [ "$mode" = 2 ]; then say "🔁重启 Nginx 服务…"; else say "▶️开启 Nginx 服务…"; fi
                start_all || { pid_for nginx >/dev/null || dbus set nginx_enable=0; return 1; }
            else
                say "ℹ️停止 Nginx 服务…"
                stop_all
            fi ;;
        saveconf|uploadconf) save_conf "$1" ;;
        uploadwww) site_upload ;;
    esac
}
# Use a unique, short-lived download per request, including concurrent editors.
download() {
    local path token
    token=$(openssl rand -hex 8) || return 1
    [ "${#token}" = 16 ] || return 1
    path="/tmp/upload/nginx_export_$token"
    (umask 077; set -C; : >"$path") || return 1
    case "$1" in
        readconf) target && cat "$file" >"$path" ;;
        downloadwww) tar -czf "$path" -C "$WWW" . ;;
    esac || { rm -f "$path"; return 1; }
    (sleep 90; rm -f "$path") </dev/null >/dev/null 2>&1 9>&- &
    http_response "${path##*/}"
}
main() {
    local rc=0 key
    case "$2" in
        status) status;return ;;
        readconf|downloadwww)
            download "$2" || http_response error
            return ;;
        web_submit|saveconf|uploadconf|uploadwww)
            rm -f "$LOG"; : >"$LOG"
            http_response "$1"
            web_action "$2" >>"$LOG" 2>&1 || rc=$?
            if [ "$2" = saveconf ] || [ "$2" = uploadconf ];then
                dbus list nginx_edit_content_ | cut -d= -f1 | while read -r key; do
                    case "$key" in nginx_edit_content_[0-9]*) dbus remove "$key";;esac
                done
                dbus remove nginx_edit_count;dbus remove nginx_conf_target
                rm -f "$RUN/incoming"
                enabled enable || rm -rf "$CORE" "$WORK"
            fi
            [ "$rc" = 0 ] || say "❌操作失败，请检查上方提示。" >>"$LOG"
            echo DD01N05S >>"$LOG"
            return "$rc" ;;
        ?*) http_response error;return 1 ;;
    esac
    case "$1" in
        start|boot_up) enabled enable || return 0;start_all ;;
        stop) stop_all ;;
        scan) enabled enable && enabled watchdog || return 0
            if ! ready;then start_all;fi ;;
        nat) enabled enable && ready && firewall || : ;;
    esac
}
mkdir -p /tmp/upload
if [ ! -d "$RUN" ];then mkdir -m 755 "$RUN" || [ -d "$RUN" ] || exit 1;fi
[ ! -L "$RUN" ] && [ "$(ls -ldn "$RUN"|awk '{print $1,$3}')" = "drwxr-xr-x 0" ] || exit 1
case "$0" in */N68nginx.sh) set -- nat ;;esac
exec 9>"$RUN/lock"
flock -x 9 || exit 1
main "$@"
