#!/bin/sh

source /koolshare/scripts/base.sh
alias echo_date='echo 【$(TZ=UTC-8 date -R +%Y年%m月%d日\ %X)】'
eval $(dbus export nginx_)

# 配置路径
NGINX_CONF=/opt/etc/nginx/nginx.conf
PHP_CONF=/opt/etc/php8-fpm.ini
PHP_CONF_OLD=/opt/etc/php8-fpm.conf
WWW_DIR=/opt/etc/www
LOG_FILE=/tmp/upload/nginx_log.txt
VIEW_FILE=/tmp/upload/nginx_view.txt
UPLOAD_DIR=/tmp/upload

ensure_dirs(){
	mkdir -p ${UPLOAD_DIR} >/dev/null 2>&1
	mkdir -p ${WWW_DIR} >/dev/null 2>&1
}

get_php_conf(){
	if [ -f "${PHP_CONF}" ]; then
		echo "${PHP_CONF}"
	elif [ -f "${PHP_CONF_OLD}" ]; then
		cp -f "${PHP_CONF_OLD}" "${PHP_CONF}" >/dev/null 2>&1
		echo "${PHP_CONF}"
	else
		echo "${PHP_CONF}"
	fi
}

get_conf_file(){
	local target=$1
	if [ "${target}" = "php" ]; then
		get_php_conf
	else
		echo "${NGINX_CONF}"
	fi
}

# 获取可用的 base64 解码工具
get_base64_bin(){
	if [ -x "/koolshare/bin/base64_decode" ]; then
		printf "%s" "/koolshare/bin/base64_decode"
	elif [ -x "/bin/base64" ]; then
		printf "%s" "/bin/base64"
	elif [ -x "/usr/bin/base64" ]; then
		printf "%s" "/usr/bin/base64"
	elif [ -x "/koolshare/bin/base64" ]; then
		printf "%s" "/koolshare/bin/base64"
	fi
}

decode_base64_to(){
	local content=$1
	local outfile=$2
	local b64_bin
	b64_bin="$(get_base64_bin)"
	if [ -n "${b64_bin}" ]; then
		printf "%s" "${content}" | "${b64_bin}" -d > "${outfile}" 2>/dev/null && return 0
	fi
	if command -v openssl >/dev/null 2>&1; then
		printf "%s" "${content}" | openssl enc -base64 -d > "${outfile}" 2>/dev/null && return 0
	fi
	return 1
}

ensure_opt_dir(){
	if [ ! -d "/opt" ]; then
		local dfinfo=$(df -h)
		local dev=$(echo "${dfinfo}" | grep -w "/jffs" | awk '{print $1}')
		local usb_path=$(echo "${dfinfo}" | grep -w "${dev}" | grep -v "/jffs" | awk '{print $6}')
		[ -d "${usb_path}/nginx/opt" ] && ln -sf ${usb_path}/nginx/opt /tmp/opt && chmod -R 755 ${usb_path}/nginx/opt >/dev/null 2>&1
	fi
}

update_runtime_info(){
	local status np pp
	np=$(pidof nginx 2>/dev/null)
	pp=$(pidof php8-fpm 2>/dev/null)
	if [ -n "${np}" ]; then
		if [ "${nginx_php_enable}" = "1" ]; then
			[ -n "${pp}" ] && status="运行中" || status="已停止"
		else
			status="运行中"
		fi
	else
		status="已停止"
	fi
	dbus set nginx_status="${status}"
	dbus set nginx_htpcore=$(nginx -v 2>&1 | awk '{print $3}' | tr '/' ' ' | awk '{print toupper(substr($0,1,1)) substr($0,2)}')
	dbus set nginx_phpcore=$(php8-fpm -v 2>&1 | awk '/^PHP [0-9]/{print $1, $2; exit}' | tr '/' ' ' | awk '{print toupper(substr($0,1,1)) substr($0,2)}')
	dbus set nginx_core="$(dbus get nginx_htpcore)<br>$(dbus get nginx_phpcore)"
}

handle_firewall(){
	netstat -anp | grep "^tcp.*nginx" | while read -r line; do
		if echo "$line" | grep -q "LISTEN"; then
			local protocol=$(echo "$line" | awk '{print $1}')
			local address=$(echo "$line" | awk '{print $4}')
			if echo "$address" | grep -q "^[0-9.]*:[0-9]*$"; then
				local type="IPv4"
				local port="${address##*:}"
			else
				local type="IPv6"
				local port="${address##*:}"
			fi
			if [ "${nginx_firewall}" = "1" ]; then
				[ $type = "IPv4" ] && (iptables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT 2>/dev/null || iptables -t filter -I INPUT -p ${protocol} --dport ${port} -j ACCEPT)
				[ $type = "IPv6" ] && (ip6tables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT 2>/dev/null || ip6tables -t filter -I INPUT -p ${protocol} --dport ${port} -j ACCEPT)
			else
				[ $type = "IPv4" ] && (iptables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT 2>/dev/null && iptables -t filter -D INPUT -p ${protocol} --dport ${port} -j ACCEPT)
				[ $type = "IPv6" ] && (ip6tables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT 2>/dev/null && ip6tables -t filter -D INPUT -p ${protocol} --dport ${port} -j ACCEPT)
			fi
			if [ -z "${allport}" ]; then
				allport="${port}"
			elif echo ",${allport%,}," | grep -v -q ",${port},"; then
				allport="${allport},${port}"
			fi
		fi
		dbus set nginx_port=${allport}
	done
}

remove_firewall(){
	netstat -anp | grep "^tcp.*nginx" | while read -r line; do
		if echo "$line" | grep -q "LISTEN"; then
			local protocol=$(echo "$line" | awk '{print $1}')
			local address=$(echo "$line" | awk '{print $4}')
			if echo "$address" | grep -q "^[0-9.]*:[0-9]*$"; then
				local type="IPv4"
				local port="${address##*:}"
			else
				local type="IPv6"
				local port="${address##*:}"
			fi
			[ $type = "IPv4" ] && (iptables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT 2>/dev/null && iptables -t filter -D INPUT -p ${protocol} --dport ${port} -j ACCEPT)
			[ $type = "IPv6" ] && (ip6tables -C INPUT -p ${protocol} --dport ${port} -j ACCEPT 2>/dev/null && ip6tables -t filter -D INPUT -p ${protocol} --dport ${port} -j ACCEPT)
		fi
	done
}

start_nginx(){ # 启动服务
	ensure_dirs
	ensure_opt_dir

	# 处理旧防火墙
	echo "${nginx_port}" | awk -F',' '{for(i=1;i<=NF;i++) print $i}' | while read port; do
		[ -z "${port}" ] && continue
		iptables -C INPUT -p tcp --dport ${port} -j ACCEPT 2>/dev/null && iptables -t filter -D INPUT -p tcp --dport ${port} -j ACCEPT
		ip6tables -C INPUT -p tcp --dport ${port} -j ACCEPT 2>/dev/null && ip6tables -t filter -D INPUT -p tcp --dport ${port} -j ACCEPT
	done

	if [ "${nginx_enable}" = "1" ]; then
		if [ "${nginx_watchdog}" = "1" ]; then
			cru a nginxTimer "*/1 * * * * /koolshare/scripts/nginx_config.sh scan"
		else
			cru d nginxTimer 2>/dev/null
		fi
		killall nginx >/dev/null 2>&1 && sleep 1
		killall php8-fpm >/dev/null 2>&1 && sleep 1
		if [ "${nginx_php_enable}" = "1" ]; then
			echo_date "🟠启动 PHP 组件..."
			php8-fpm -y "$(get_php_conf)" >/dev/null 2>&1 &
		else
			echo_date "ℹ️PHP 组件未启用，跳过启动"
		fi
		echo_date "🟠启动 Nginx 进程..."
		nginx -c "${NGINX_CONF}" >/dev/null 2>&1 &
		sleep 1
		if pidof nginx >/dev/null 2>&1; then
			echo_date "🟢Nginx 启动成功，pid：$(pidof nginx)"
			if [ -n "${nginx_custom_cmd}" ]; then
				echo_date "▶️执行自定义命令：${nginx_custom_cmd}"
				eval "${nginx_custom_cmd}" 2>&1
			fi
		else
			echo_date "🔴Nginx 进程启动失败，请检查你的配置！"
		fi
	fi

	# 处理防火墙
	handle_firewall

	# 处理状态与版本变量
	update_runtime_info
}

stop_nginx(){ # 停止服务
	local had_running=0
	cru d nginxTimer 2>/dev/null

	if pidof nginx >/dev/null 2>&1 || pidof php8-fpm >/dev/null 2>&1; then
		had_running=1
	fi

	# 处理防火墙
	remove_firewall

	killall nginx >/dev/null 2>&1
	killall php8-fpm >/dev/null 2>&1
	if [ "${had_running}" = "1" ] && [ -n "${nginx_custom_stop_cmd}" ]; then
		echo_date "▶️执行关闭时命令：${nginx_custom_stop_cmd}"
		eval "${nginx_custom_stop_cmd}" 2>&1
	fi
	dbus set nginx_status="已停止"
	dbus set nginx_watchdog="0"
	dbus set nginx_firewall="0"
	dbus set nginx_port=""
}

scan_nginx(){ # 扫描服务
	[ "${nginx_enable}" != "1" ] && dbus set nginx_enable="1"
	[ "${nginx_watchdog}" != "1" ] && dbus set nginx_watchdog="1"

	# 处理防火墙
	handle_firewall

	# 处理状态变量
	update_runtime_info

	local need_start=0
	pidof nginx >/dev/null 2>&1 || need_start=1
	if [ "${nginx_php_enable}" = "1" ]; then
		pidof php8-fpm >/dev/null 2>&1 || need_start=1
	fi
	[ "${need_start}" = "1" ] && start_nginx
}

check_status(){
	local nginx_ret php_ret np pp
	if [ "${nginx_enable}" != "1" ]; then
		nginx_ret="Nginx 未启用"
		php_ret="PHP 未启用"
	else
		np=$(pidof nginx 2>/dev/null)
		pp=$(pidof php8-fpm 2>/dev/null)
		if [ -n "${np}" ]; then
			nginx_ret="Nginx 运行正常（PID：${np}）"
		else
			nginx_ret="Nginx 进程未运行！"
		fi
		if [ "${nginx_php_enable}" != "1" ]; then
			php_ret="PHP 未启用"
		elif [ -n "${pp}" ]; then
			php_ret="PHP 运行正常（PID：${pp}）"
		else
			php_ret="PHP 进程未运行！"
		fi
	fi
	http_response "${nginx_ret}|${php_ret}"
}

read_conf(){
	local target=$(dbus get nginx_conf_target)
	local file=$(get_conf_file "${target}")
	ensure_dirs
	if [ -f "${file}" ]; then
		cp -f "${file}" "${VIEW_FILE}"
	else
		true > "${VIEW_FILE}"
	fi
	http_response "$1"
}

save_conf(){
	local target count content i txt file
	target=$(dbus get nginx_conf_target)
	count=$(dbus get nginx_edit_count)
	if [ -z "${count}" ] || [ "${count}" -lt 1 ] 2>/dev/null; then
		echo_date "❌没有可保存的配置内容"
		return 1
	fi
	content=""
	i=0
	while [ "$i" -lt "$count" ]; do
		txt=$(dbus get nginx_edit_content_$i)
		content="${content}${txt}"
		i=$((i+1))
	done
	ensure_dirs
	if ! decode_base64_to "${content}" "${UPLOAD_DIR}/nginx_edit_tmp"; then
		echo_date "❌配置内容解码失败，请重试"
		rm -f "${UPLOAD_DIR}/nginx_edit_tmp" >/dev/null 2>&1
		clear_edit_dbus
		return 1
	fi
	file=$(get_conf_file "${target}")
	mkdir -p "$(dirname "${file}")" >/dev/null 2>&1
	mv -f "${UPLOAD_DIR}/nginx_edit_tmp" "${file}"
	chmod 644 "${file}" >/dev/null 2>&1
	echo_date "✅配置已保存：${file}"
	clear_edit_dbus
	if [ "${nginx_enable}" = "1" ]; then
		echo_date "🔄重启服务以应用新配置..."
		start_nginx
	fi
}

clear_edit_dbus(){
	dbus list nginx_edit_content_ 2>/dev/null | cut -d "=" -f 1 | while read -r key; do
		[ -n "${key}" ] && dbus remove "${key}" >/dev/null 2>&1
	done
	dbus remove nginx_edit_count >/dev/null 2>&1
	dbus remove nginx_conf_target >/dev/null 2>&1
}

upload_conf(){
	local target file up="${UPLOAD_DIR}/nginx_upload_conf"
	target=$(dbus get nginx_conf_target)
	ensure_dirs
	if [ ! -s "${up}" ]; then
		echo_date "❌未检测到上传的配置文件"
		dbus remove nginx_conf_target >/dev/null 2>&1
		return 1
	fi
	file=$(get_conf_file "${target}")
	mkdir -p "$(dirname "${file}")" >/dev/null 2>&1
	mv -f "${up}" "${file}"
	chmod 644 "${file}" >/dev/null 2>&1
	echo_date "✅已使用上传文件覆盖：${file}"
	dbus remove nginx_conf_target >/dev/null 2>&1
	if [ "${nginx_enable}" = "1" ]; then
		echo_date "🔄重启服务以应用新配置..."
		start_nginx
	fi
}

download_www(){
	ensure_dirs
	mkdir -p "${WWW_DIR}" >/dev/null 2>&1
	rm -f "${UPLOAD_DIR}/nginx_www_backup.tar.gz"
	tar -czf "${UPLOAD_DIR}/nginx_www_backup.tar.gz" -C "${WWW_DIR}" . >/dev/null 2>&1
}

upload_www(){
	local tmp="${UPLOAD_DIR}/nginx_www_extract" src
	local up="${UPLOAD_DIR}/nginx_upload_www.tar.gz"
	ensure_dirs
	if [ ! -f "${up}" ]; then
		echo_date "❌未检测到上传的压缩包"
		return 1
	fi
	echo_date "📦检测到上传压缩包：${up##*/}"
	rm -rf "${tmp}"
	mkdir -p "${tmp}"
	tar -xzf "${up}" -C "${tmp}" >/dev/null 2>&1
	if [ "$?" != "0" ] || [ -z "$(ls -A "${tmp}" 2>/dev/null)" ]; then
		echo_date "❌压缩包解压失败，请检查压缩包是否完整"
		rm -rf "${tmp}" "${up}"
		return 1
	fi
	src="${tmp}"
	if [ -d "${tmp}/www" ] && [ "$(ls -A "${tmp}" | wc -l)" = "1" ]; then
		src="${tmp}/www"
	fi
	mkdir -p "${WWW_DIR}"
	rm -rf "${WWW_DIR}"/* >/dev/null 2>&1
	cp -rf "${src}"/. "${WWW_DIR}"/ >/dev/null 2>&1
	find "${WWW_DIR}" -type d -exec chmod 755 {} \; >/dev/null 2>&1
	find "${WWW_DIR}" -type f -exec chmod 644 {} \; >/dev/null 2>&1
	rm -rf "${tmp}" "${up}"
	echo_date "✅HTML 文件解压覆盖完成：${WWW_DIR}"
}

case $1 in # 启动项命令
	start|boot_up)
		start_nginx
	;;
	stop)
		stop_nginx
	;;
	scan)
		scan_nginx
	;;
esac

case $2 in # 网页前端操作通知
	web_submit)
		ensure_dirs
		true > ${LOG_FILE}
		http_response "$1"
		if [ "${nginx_enable}" = "1" ]; then
			echo_date "▶️开启Nginx！" | tee -a ${LOG_FILE}
			start_nginx | tee -a ${LOG_FILE}
		elif [ "${nginx_enable}" = "2" ]; then
			echo_date "🔁重启Nginx！" | tee -a ${LOG_FILE}
			dbus set nginx_enable="1"
			nginx_enable="1"
			start_nginx | tee -a ${LOG_FILE}
		else
			echo_date "ℹ️停止Nginx！" | tee -a ${LOG_FILE}
			stop_nginx | tee -a ${LOG_FILE}
		fi
		echo DD01N05S | tee -a ${LOG_FILE}
	;;
	status)
		check_status
	;;
	readconf)
		read_conf "$1"
	;;
	saveconf)
		ensure_dirs
		true > ${LOG_FILE}
		http_response "$1"
		echo_date "💾开始保存配置..." | tee -a ${LOG_FILE}
		save_conf | tee -a ${LOG_FILE}
		echo DD01N05S | tee -a ${LOG_FILE}
	;;
	uploadconf)
		ensure_dirs
		true > ${LOG_FILE}
		http_response "$1"
		echo_date "📤开始覆盖配置文件..." | tee -a ${LOG_FILE}
		upload_conf | tee -a ${LOG_FILE}
		echo DD01N05S | tee -a ${LOG_FILE}
	;;
	uploadwww)
		ensure_dirs
		true > ${LOG_FILE}
		http_response "$1"
		echo_date "📤开始解压覆盖 HTML 目录..." | tee -a ${LOG_FILE}
		upload_www | tee -a ${LOG_FILE}
		echo DD01N05S | tee -a ${LOG_FILE}
	;;
	downloadwww)
		download_www
		http_response "$1"
	;;
	*)
		[ "$2" ] && http_response "$1"
	;;
esac
