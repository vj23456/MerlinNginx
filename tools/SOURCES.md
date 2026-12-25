# 构建输入与上游许可

包含构建工具与传递依赖。每项链接指向对应的 Alpine 打包脚本、上游源代码下载位置和补丁。实际分发内容以 core.xz 及 kc-web 为准。ARMv7 的 libcurl 从 [curl 8.24.0](https://curl.se/download/curl-8.24.0.tar.xz) 单独交叉编译。具体输入文件和 SHA-256 见 [runtime.lock](runtime.lock)。

|项目|版本|上游许可|
|---|---|---|
|[acl](https://gitlab.alpinelinux.org/alpine/aports/-/tree/8bac74716d06c84627ab02d101fd9d2bafd0a34c/main/acl)|2.3.2-r1|LGPL-2.1-or-later AND GPL-2.0-or-later|
|[alpine-keys](https://gitlab.alpinelinux.org/alpine/aports/-/tree/b9f23becced4d7b3ccc0fa0f28530243ccd314a0/main/alpine-keys)|2.6-r0|MIT|
|[apk-tools](https://gitlab.alpinelinux.org/alpine/aports/-/tree/1ab06b81452f9ddca1beed16552c2244afe2fac1/main/apk-tools)|3.0.15-r0|GPL-2.0-only|
|[argon2](https://gitlab.alpinelinux.org/alpine/aports/-/tree/33283848034c9885d984c8e8697c645c57324938/main/argon2)|20190702-r5|Apache-2.0 OR CC0-1.0|
|[brotli](https://gitlab.alpinelinux.org/alpine/aports/-/tree/e3aa9d35acbcb4c1f595629ed44299f586ccca59/main/brotli)|1.2.1-r0|MIT|
|[busybox](https://gitlab.alpinelinux.org/alpine/aports/-/tree/4d62dac8d4f41291a4424ce7bc29773a53d72336/main/busybox)|1.38.0-r13|GPL-2.0-only|
|[c-ares](https://gitlab.alpinelinux.org/alpine/aports/-/tree/863067b6a03960f8a8c52f4b8f668f71601ea706/main/c-ares)|1.34.9-r0|MIT|
|[ca-certificates](https://gitlab.alpinelinux.org/alpine/aports/-/tree/1c5642bff0a86736a8ae3a78f13977867add64ff/main/ca-certificates)|20261020-r0|MPL-2.0 AND MIT|
|[curl](https://gitlab.alpinelinux.org/alpine/aports/-/tree/12256f18f979810fd867a920ef3c2b3262c0f15f/main/curl)|8.24.0-r0|curl|
|[libedit](https://gitlab.alpinelinux.org/alpine/aports/-/tree/64eafb25d375638d91df992d3603256ff8df52e2/main/libedit)|20260512.3.1-r0|BSD-3-Clause|
|[libidn2](https://gitlab.alpinelinux.org/alpine/aports/-/tree/8240e09aa2fdd8f9979b2016be082273965aff0c/main/libidn2)|2.3.8-r0|GPL-2.0-or-later OR LGPL-3.0-or-later|
|[libpsl](https://gitlab.alpinelinux.org/alpine/aports/-/tree/6bd45b53fb316dc01bda59f5feaf1e127eb64f22/main/libpsl)|0.21.5-r3|MIT|
|[libunistring](https://gitlab.alpinelinux.org/alpine/aports/-/tree/30d9f19340385b2cd16eaf1cc6a9a8b30c4afe1c/main/libunistring)|1.4.2-r0|GPL-2.0-or-later OR LGPL-3.0-or-later|
|[libxml2](https://gitlab.alpinelinux.org/alpine/aports/-/tree/28cefc597a1524f6bfd57ad73c234ce901f09834/main/libxml2)|2.13.9-r5|MIT|
|[musl](https://gitlab.alpinelinux.org/alpine/aports/-/tree/68e3a21a1aa6cc7d2b493f6dcf2e3489d85bccac/main/musl)|1.2.6-r7|MIT|
|[ncurses](https://gitlab.alpinelinux.org/alpine/aports/-/tree/ab3642382454a22a21319ef99ee271d18233b069/main/ncurses)|6.6_p20261114-r0|X11|
|[nghttp2](https://gitlab.alpinelinux.org/alpine/aports/-/tree/f1de02360edd4c640f0661262a930f4cad6c2c2f/main/nghttp2)|1.71.0-r0|MIT|
|[nginx](https://gitlab.alpinelinux.org/alpine/aports/-/tree/00b8abe640a460af79c4c359cffa1e5828d41a26/main/nginx)|1.30.9-r0|BSD-2-Clause|
|[openssl](https://gitlab.alpinelinux.org/alpine/aports/-/tree/50ad5d792191f346db948d0ca6614c561e3d3b4b/main/openssl)|3.5.10-r0|Apache-2.0|
|[pcre2](https://gitlab.alpinelinux.org/alpine/aports/-/tree/da48785f59e5dda94cfe8e5017f13499dbde6e8d/main/pcre2)|10.49-r0|BSD-3-Clause|
|[php84](https://gitlab.alpinelinux.org/alpine/aports/-/tree/abdc84a1f1bccd4c68832ca4f4faf648b606066a/community/php84)|8.4.29-r0|PHP-3.01 BSD-3-Clause LGPL-2.0-or-later MIT Zend-2.0|
|[xz](https://gitlab.alpinelinux.org/alpine/aports/-/tree/9d880e4d52b41141cc81ecd3e4ad39d7eb607923/main/xz)|5.8.5-r0|GPL-2.0-or-later AND 0BSD AND Public-Domain AND LGPL-2.1-or-later|
|[zlib](https://gitlab.alpinelinux.org/alpine/aports/-/tree/b2950bb0ed4be3c96c018350a4d1848316bf211c/main/zlib)|1.4-r0|Zlib|
|[zstd](https://gitlab.alpinelinux.org/alpine/aports/-/tree/feb6f46f38c5a25cb9b9cebb594733e9edea6be1/main/zstd)|1.6.0-r1|BSD-3-Clause OR GPL-2.0-or-later|
