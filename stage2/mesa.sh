export SOURCE_VERSION=26.2.7
export SOURCE_NAME=mesa-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://mesa.freedesktop.org/archive/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	meson setup ..                 \
		--prefix=/usr    \
		--buildtype=release      \
		-D platforms=wayland \
		-D gallium-drivers=auto  \
		-D vulkan-drivers=auto   \
		-D valgrind=disabled     \
		-D video-codecs=all      \
		-D libunwind=disabled    \
		-D glx=disabled
}

build() {
	ninja
}

install() {
	ninja install
}

