export SOURCE_VERSION=2.63.5
export SOURCE_NAME=librsvg-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget  https://download.gnome.org/sources/librsvg/2.63/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	sed -e "/OUTDIR/s|,| / 'librsvg-${SOURCE_VERSION}', '--no-namespace-dir',|" \
		-e "/output/s|Rsvg-2.0|librsvg-${SOURCE_VERSION}|"                      \
		-i ../doc/meson.build
	meson setup --prefix=/usr --buildtype=release ..
}

build() {
	ninja
}

install() {
	ninja install
}

