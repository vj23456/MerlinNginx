# MerlinNginx

## 是什么？

运行于华硕路由器 KoolCenter 软件中心，基于 BusyBox 环境的 Nginx + PHP-FPM 插件，用于搭建轻量级 Web 服务。

## 功能

- 一键启停 Nginx 服务
- 可单独选择是否启用 PHP 组件
- 服务进程守护与外部访问防火墙自动放行
- 服务启动成功后自动执行自定义命令
- 在线编辑 / 上传覆盖 Nginx 与 PHP 配置文件
- 上传压缩包自动解压覆盖 `/opt/etc/www/` 站点目录

## 配置路径

- Nginx：`/opt/etc/nginx/nginx.conf`
- PHP：`/opt/etc/php8-fpm.ini`
- Html：`/opt/etc/www/`

## 机型支持

在 asuswrt 为基础的固件上，插件目前支持 HND 和 MTK 架构的路由器。
