export SOURCE_VERSION=1.6.0
export SOURCE_NAME=libei-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://gitlab.freedesktop.org/libinput/libei/-/archive/${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	meson setup ..                  \
		--prefix=/usr     \
		--buildtype=release
}

build() {
	ninja
}

install() {
	ninja install
}

