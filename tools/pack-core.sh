set -eo pipefail
a=$1; src=$PWD/$a/root; d=$PWD/$a/core; mkdir -p "$d"
cp -L "$src"/lib/ld-musl-*.so.1 "$d/loader"
cp "$src/usr/sbin/nginx" "$d/nginx"; cp "$src/usr/sbin/php-fpm84" "$d/php-fpm"
cp "$src"/usr/lib/php84/modules/*.so "$d/"
if [ "$a" = armv7 ];then cp "$a/libcurl.so.4" "$d/";fi
cd "$d"
for i in 1 2 3 4 5 6 7;do
 for lib in $(readelf -d * |awk -F'[][]' '/NEEDED/{print $2}'|sort -u);do
  case "$lib" in libc.musl-*|libc.so) continue;;esac
  test -e "$lib"||cp -L "$src/usr/lib/$lib" .
 done
done
chmod 755 loader nginx php-fpm
tar --mode=755 --sort=name --mtime=@0 --owner=0 --group=0 --format=ustar -cf - . | xz -T1 --check=crc32 -7 -c > ../release.xz
du -sh . ../release.xz
