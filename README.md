# MerlinNginx

在华硕 KoolCenter / SoftCenter 中运行 Nginx 和可选的 PHP-FPM。支持静态站点、反向代理、配置编辑、站点备份和进程守护。适配 ASUSWRT、ROG、TUF 和 TS 主题。

## 安装与使用

|软件中心|随包运行环境|
|---|---|
|HND|ARMv7 和 AArch64，安装时按 `uname -m` 选择一份|
|MTK、IPQ64|AArch64|
|QCA、IPQ32|ARMv7|

1. 从软件中心安装 Nginx。安装器根据 JFFS 可用空间判断能否安装，保留至少 2 MiB。无需 Entware 或 USB2JFFS。更新运行环境时还需要暂存新文件的空间。
2. 默认服务关闭。在基础设置中按需勾选 PHP 和守护，再打开总开关。运行中修改设置请点「重启&保存」。守护每分钟检查一次。
3. 用浏览器访问 `http://路由器的LAN地址:8866/`。开启 PHP 后可访问 `/php/index.php` 检查动态页。端口冲突时先在配置管理里调整监听配置。
4. 默认配置仅监听回环与 LAN 的 IPv4 地址。开启外部访问会改变示例配置的监听范围，并放行本实例的通配 TCP 监听端口。自定义 listen 时须自行核对所有监听地址、端口与固件防火墙。不要将未经保护的站点暴露到公网。

## 配置与站点

|用途|位置|
|---|---|
|Nginx 配置| `/koolshare/configs/nginx/nginx/nginx.conf` |
|PHP-FPM 主配置和进程池| `/koolshare/configs/nginx/php8-fpm.ini`、`php8-fpm.d/www.conf` |
|PHP 参数| `/koolshare/configs/nginx/php.ini` |
|站点根目录| `/koolshare/configs/nginx/www/` |
|运行包| `/koolshare/nginx/` |
|临时运行环境与日志| `/tmp/kc-nginx/` |

- Nginx 与 PHP-FPM 使用 UID/GID 65534 运行，选用 1024 及以上端口。不要赋予进程修改插件程序和配置的权限。低权限运行仍与系统共享用户及网络，**只部署可信脚本**。
- 在线配置限 64 KiB，先检查语法。运行中应用新配置失败会尝试恢复上一份。修改 Nginx 配置时保留 `include /tmp/kc-nginx/listen.conf;` 可继续使用默认监听开关。
- 站点上传会替换整个目录。请先「下载当前文件」备份，再上传普通文件和目录组成的 tar.gz，可用 `tar --format=ustar -czf site.tar.gz -C www .` 制作。禁止链接和特殊文件，单文件上限 16 MiB，总量含目录和块开销上限 32 MiB，并受 JFFS 剩余空间限制。
- 更新和卸载保留配置与站点。旧版 1.0.0 使用共享 `/opt`，请先备份 `/opt/etc/nginx`、PHP 配置、`/opt/etc/www` 和受影响的共享文件，确认旧版卸载范围后停用并移除旧版。新版本不会自动接管旧目录。迁移时先恢复站点，再参照新配置逐项迁移监听、路径及 PHP 套接字。

## 自定义命令

默认禁止。只有需要以 **root** 执行启停命令的管理员才应开启。通过 SSH 在路由器上执行以下命令，然后刷新插件页，勾选自定义启停命令，确认提示并保存。授权期间，请将后台访问权严格限制给可信管理员。

```sh
touch /jffs/.kc-nginx-commands && chmod 600 /jffs/.kc-nginx-commands
```

取消勾选并保存可停用。执行 `rm -f /jffs/.kc-nginx-commands` 可撤销本机授权。插件不会自行创建授权文件。命令默认超时 30 秒，请勿填写口令或令牌。

## 构建

使用 Python 3 的开发者版打包器和仓库内的多平台规则。正式软件中心使用构建服务器维护的打包器与规则。

```sh
python3 build.py --all --rule nginx.json --output-dir ../nginx-packages
```

仓库已带独立运行包，正常打包无需重新编译。重建运行包需在 Linux x86_64 下安装 Bash、GNU tar、binutils、make、curl、xz、Perl、标准构建工具及 musl 交叉工具链。确保 PATH 中有 `arm-linux-musleabihf-gcc`、`aarch64-linux-musl-gcc` 和配套 strip，执行 `bash tools/rebuild-runtime.sh`。输入校验值和下载地址见 [runtime.lock](tools/runtime.lock)，源码、补丁和许可信息见 [SOURCES.md](tools/SOURCES.md)。Alpine 镜像可能轮换旧版文件，可用 CACHE_DIR 指向留存的同版依赖缓存。

构建时校验 SHA-256 和 Alpine 包签名，按 ELF 依赖收集所需动态库。ARMv7 另外编译精简 libcurl，保留 HTTP(S)。启动时校验、解压对应架构的运行包，停用后释放临时运行文件。
