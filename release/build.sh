#!/bin/sh
set -e
version=5.4-2
export DEBIAN_FRONTEND=noninteractive SOURCE_DATE_EPOCH=1767225600 LC_ALL=C.UTF-8
apt-get update -qq
apt-get install -y -qq --no-install-recommends gcc g++ make pkg-config libc6-dev libx11-dev libxft-dev libxrender-dev libxinerama-dev libxext-dev libfribidi-dev libfontconfig-dev libfreetype-dev xz-utils curl ca-certificates unzip >/dev/null
work=$(mktemp -d)
cd "$work"
curl -sSfLo xft.tar.xz https://xorg.freedesktop.org/archive/individual/lib/libXft-2.3.9.tar.xz
curl -sSfLo harfbuzz.tar.xz https://github.com/harfbuzz/harfbuzz/releases/download/15.2.0/harfbuzz-15.2.0.tar.xz
curl -sSfLo kawkab.zip https://github.com/aiaf/kawkab-mono/releases/download/v0.501/kawkab-mono-0.501.zip
sha256sum -c - <<'SUMS'
60a25b78945ed6932635b3bb1899a517d31df7456e69867ffba27f89ff3976f5  xft.tar.xz
e2ec49090744383cdbe7df808c1cedaafba06a97be8dc4211fe546ba585f12cb  harfbuzz.tar.xz
11c06f57dddefaf0166d74caaa072865ab6ff8d34076e7ec5d2c20edda145666  kawkab.zip
SUMS
flags="-O2 -fstack-protector-strong -D_FORTIFY_SOURCE=2 -ffile-prefix-map=$work=."
mkdir xft harfbuzz menu kawkab
tar xf xft.tar.xz -C xft --strip-components=1
tar xf harfbuzz.tar.xz -C harfbuzz --strip-components=1
(cd xft && ./configure --quiet --disable-shared --enable-static --prefix="$work/lib" CFLAGS="$flags" && make -s -C src && make -s -C src install && make -s install-data) >/dev/null
g++ $flags -std=c++17 -fno-exceptions -fno-rtti -fno-threadsafe-statics -DHAVE_FREETYPE=1 -DHAVE_PTHREAD=1 -I/usr/include/freetype2 -c harfbuzz/src/harfbuzz.cc -o harfbuzz.o
unzip -qj kawkab.zip '*.otf' '*/OFL.txt' -d kawkab
cp /src/*.c /src/*.h menu/
cd menu
cp config.def.h config.h
defs="-D_DEFAULT_SOURCE -D_BSD_SOURCE -D_XOPEN_SOURCE=700 -D_POSIX_C_SOURCE=200809L -DVERSION=\"5.4\" -DXINERAMA"
inc="-I$work/lib/include -I$work/harfbuzz/src -I/usr/include/freetype2 -I/usr/include/fribidi"
gcc -std=c99 $flags $defs $inc dmenu.c drw.c util.c arabic.c "$work/harfbuzz.o" -o dmenu -s -Wl,-z,relro,-z,now "$work/lib/lib/libXft.a" -l:libXrender.a -l:libXinerama.a -l:libXext.a -l:libfribidi.a -lX11 -lfontconfig -lfreetype -lm
gcc -std=c99 $flags $defs stest.c util.c -o stest -s -Wl,-z,relro,-z,now 2>/dev/null
out="$work/dmenu-arabic"
mkdir -p "$out/fonts" "$out/licenses"
cp dmenu "$out/dmenu-arabic"
cp stest /src/release/dmenu-arabic-run "$out/"
cp "$work"/kawkab/*.otf "$out/fonts/"
cp /src/LICENSE "$out/licenses/dmenu.txt"
cp "$work/xft/COPYING" "$out/licenses/libXft.txt"
cp "$work/harfbuzz/COPYING" "$out/licenses/HarfBuzz.txt"
for name in xrender xinerama xext; do cp /usr/share/doc/lib$name-dev/copyright "$out/licenses/lib$name.txt"; done
cat /usr/share/doc/libfribidi-dev/copyright /usr/share/common-licenses/LGPL-2.1 > "$out/licenses/FriBidi.txt"
cp "$work/kawkab/OFL.txt" "$out/licenses/KawkabMono.txt"
chmod -R u=rwX,go=rX "$out"
cd "$work"
tar --sort=name --mtime=@$SOURCE_DATE_EPOCH --owner=0 --group=0 --numeric-owner -cf - dmenu-arabic | gzip -9n > "/out/dmenu-arabic-$version-x86_64.tar.gz"
