#!/bin/sh
# BusyBox ash. No shared /opt files or system-wide service management.
. /koolshare/scripts/base.sh
set -e
umask 022
SRC=$(cd "$(dirname "$0")" && pwd)
ROOT=/koolshare/nginx
CFG=/koolshare/configs/nginx
CTL=/koolshare/scripts/nginx_config.sh
fail() { echo_date "$*"; exit 1; }
case "$(uname -m)" in
    aarch64) cpu=aarch64 ;;
    armv7*|armv8l) cpu=armv7 ;;
    *) fail "不支持当前 CPU 架构" ;;
esac
payload="$SRC/runtime/$cpu"
[ -s "$payload/core.xz" ] && [ -s "$payload/kc-web" ] || fail "安装包缺少 $cpu 运行环境，请检查平台。"
[ -d /koolshare/scripts ] && [ -x /usr/bin/skipd ] || fail "未检测到软件中心"
[ ! -L "$ROOT" ] && [ ! -L "$CFG" ] || fail "插件目录为软链接，请先检查。"
if [ -e "$ROOT" ] && [ ! -f "$ROOT/owned" ]; then fail "已有同名目录，已停止安装。"; fi
if [ -e "$CFG" ] && [ ! -f "$CFG/.merlin-nginx" ]; then fail "已有同名配置目录，未覆盖。"; fi
if [ -e "$CTL" ] && [ ! -f "$ROOT/owned" ]; then
    fail "检测到旧版或其他 Nginx，先备份 /opt/etc 下配置和站点，并在旧版停用、卸载后再安装。"
fi
space=$(df -k /jffs | awk 'END{print $4}')
need=$(du -sk "$payload" | awk '{print $1}')
same=0
if [ -f "$ROOT/owned" ] && [ -f "$ROOT/SHA256SUMS" ] &&
    cmp "$payload/SHA256SUMS" "$ROOT/SHA256SUMS" &&
    cmp "$payload/core.xz" "$ROOT/core.xz" &&
    cmp "$payload/kc-web" "$ROOT/kc-web";then
    same=1
    need=0
fi
[ "$space" -gt "$((need + 2260))" ] || fail "JFFS 需要至少 $((need + 2260)) KiB 可用空间，包括安装暂存与 2 MiB 预留。"
check_file() {
    local expected actual
    expected=$(awk -v f="$1" '$2==f {print $1}' "$payload/SHA256SUMS")
    actual=$(openssl dgst -sha256 "$payload/$1" | awk '{print $NF}')
    [ -n "$expected" ] && [ "$actual" = "$expected" ] || fail "运行环境校验失败：$1"
}
check_file kc-web
check_file core.xz
echo_date "安装 $cpu 私有运行环境，现有 Entware 和其他 Web 服务保持不变。"
new="$ROOT.stage.$$"
mkdir "$new"
trap 'rm -rf "$new"' EXIT
if [ "$same" = 0 ];then
    cp "$payload/"* "$new/"
    chmod 755 "$new/kc-web"
    : >"$new/owned"
fi
enabled=0
# Never inherit another installation's autostart, WAN or command settings.
if [ -f "$ROOT/owned" ];then
    enabled=$(dbus get nginx_enable || :)
else
    for key in enable watchdog firewall php_enable root_enable cmd_enable; do dbus set nginx_$key=0;done
    dbus remove nginx_start_b64 || :
    dbus remove nginx_stop_b64 || :
fi
if [ -f "$ROOT/owned" ]; then
    sh "$CTL" stop || fail "无法停止原有插件实例"
    if [ "$same" = 0 ];then mv "$ROOT" "$new.previous";fi
fi
if [ "$same" = 0 ] && ! mv "$new" "$ROOT"; then
    [ ! -d "$new.previous" ] || mv "$new.previous" "$ROOT"
    fail "运行环境写入失败"
fi
mkdir -p "$CFG"
: >"$CFG/.merlin-nginx"
for name in nginx php8-fpm.d php.ini php8-fpm.ini www; do
    if [ ! -e "$CFG/$name" ] && [ ! -L "$CFG/$name" ]; then
        cp -R "$SRC/defaults/$name" "$CFG/"
    fi
done
for part in scripts/nginx_config.sh webs/Module_nginx.asp res/icon-nginx.png; do
    cp "$SRC/$part" "/koolshare/$part.new"
    mv -f "/koolshare/$part.new" "/koolshare/$part"
done
cp "$SRC/uninstall.sh" /koolshare/scripts/uninstall_nginx.sh
chmod 755 "$CTL" /koolshare/scripts/uninstall_nginx.sh
ln -sf "$CTL" /koolshare/init.d/S10nginx.sh
ln -sf "$CTL" /koolshare/init.d/N68nginx.sh
rm -rf "$new.previous"
ver=$(cat "$SRC/version")
dbus set nginx_version="$ver"
dbus set softcenter_module_nginx_version="$ver"
dbus set softcenter_module_nginx_install=1
dbus set softcenter_module_nginx_name=nginx
dbus set softcenter_module_nginx_title=Nginx
dbus set softcenter_module_nginx_description="轻量 Web 服务器、反向代理及可选 PHP-FPM"
for key in enable watchdog firewall php_enable root_enable cmd_enable; do
    if [ -z "$(dbus get nginx_$key)" ]; then dbus set nginx_$key=0; fi
done
dbus set nginx_status="已停止"
dbus set nginx_port=
if [ "$enabled" = 1 ]; then
    sh "$CTL" start || { dbus set nginx_enable=0; echo_date "启动失败，已停用，请检查插件日志。"; }
fi
echo_date "Nginx $ver 安装完成。配置和站点位于 $CFG。"
exit 0
