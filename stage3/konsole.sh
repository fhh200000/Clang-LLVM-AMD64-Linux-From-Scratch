export SOURCE_VERSION=26.12.0
export SOURCE_NAME=konsole-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://download.kde.org/stable/release-service/${SOURCE_VERSION}/src/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
	wget https://www.linuxfromscratch.org/patches/blfs/svn/konsole-adjust_scrollbar-1.patch
}

prebuild() {
	pushd ..
	patch -Np1 -i ../konsole-adjust_scrollbar-1.patch
	popd
	cmake -D CMAKE_INSTALL_PREFIX=/usr \
		-D CMAKE_BUILD_TYPE=Release         \
		-D BUILD_TESTING=OFF                \
		-D WITH_LIBSSH=OFF                  \
		-D WITH_X11=OFF                     \
		-W no-author ..
}
build() {
	make -j$(nproc)
}

install() {
	make install
}
