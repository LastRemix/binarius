#!/bin/sh
set -eu
export LC_ALL=C
src=$1
jobs=${2:-4}
printf '%s\n' '#!/bin/sh' 'for x do if test "$x" = "-shared"; then exec gcc "$@" -Wl,-rpath,'"'"'$ORIGIN'"'"'; fi; done' 'exec gcc "$@"' > local-cc
chmod 755 local-cc
"$src/configure" --cc=./local-cc --prefix=/usr --build-suffix=-lgpl --disable-static --enable-shared --disable-gpl --disable-nonfree --disable-version3 --disable-autodetect --enable-zlib --enable-libdav1d --enable-libjxl --enable-librsvg --disable-network --disable-programs --disable-doc --disable-debug --disable-avdevice --disable-avfilter --disable-encoders --disable-muxers
test "$(awk '/^#define CONFIG_GPL / {print $3}' config.h)" = 0
make -j"$jobs"
make DESTDIR="$PWD/output" install
