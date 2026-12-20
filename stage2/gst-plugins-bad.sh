export SOURCE_VERSION=1.28.10
export SOURCE_NAME=gst-plugins-bad-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://gstreamer.freedesktop.org/src/gst-plugins-bad/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	meson setup ..            \
		--prefix=/usr       \
		--buildtype=release \
		-D gpl=enabled
}

build() {
	ninja
}

install() {
	ninja install
}

