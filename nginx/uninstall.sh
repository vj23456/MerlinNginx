#!/bin/sh
. /koolshare/scripts/base.sh
if [ -f /koolshare/nginx/owned ]; then
    sh /koolshare/scripts/nginx_config.sh stop || exit 1
    rm -rf /koolshare/nginx
fi
for name in S10nginx N68nginx; do
    f=/koolshare/init.d/$name.sh
    [ "$(readlink "$f")" != /koolshare/scripts/nginx_config.sh ] || rm -f "$f"
done
rm -f /koolshare/scripts/nginx_config.sh /koolshare/res/icon-nginx.png /koolshare/webs/Module_nginx.asp
rm -f /tmp/upload/nginx_log.txt /tmp/upload/nginx_view.txt /tmp/upload/nginx_www_backup.tar.gz /tmp/upload/nginx_upload_www.tar.gz /tmp/upload/nginx_upload_conf
for prefix in nginx_ softcenter_module_nginx_; do
    dbus list "$prefix" | cut -d= -f1 | while read -r key; do
        case "$key" in "${prefix}"*) dbus remove "$key" ;; esac
    done
done
rm -f /koolshare/scripts/uninstall_nginx.sh
echo_date "已卸载。保留配置和站点 /koolshare/configs/nginx。"
exit 0
