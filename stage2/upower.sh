export SOURCE_VERSION=1.91.6
export SOURCE_NAME=upower-v${SOURCE_VERSION}-d7f77cbaa39e59d474a253bc6de5a15ae0cae519
export SCRIPT_DIR=$(pwd)

download() {
	wget https://gitlab.freedesktop.org/upower/upower/-/archive/v${SOURCE_VERSION}/upower-${SOURCE_VERSION}.tar.bz2
	tar -xf upower-${SOURCE_VERSION}.tar.bz2
}

prebuild() {
	meson setup ..            \
		--prefix=/usr       \
		--buildtype=release \
		-D gtk-doc=false    \
		-D man=false 
}

build() {
	ninja
}

install() {
	ninja install
}

