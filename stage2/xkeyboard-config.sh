export SOURCE_VERSION=2.49
export SOURCE_NAME=xkeyboard-config-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://anduin.linuxfromscratch.org/BLFS/xkeyboard/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	meson setup --prefix=/usr --buildtype=release ..
}

build() {
	ninja
}

install() {
	ninja install
}

