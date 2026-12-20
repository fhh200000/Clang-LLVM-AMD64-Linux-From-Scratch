export SOURCE_VERSION=1.16.2
export SOURCE_NAME=kirigami-addons-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://download.kde.org/stable/kirigami-addons/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	cmake -D CMAKE_INSTALL_PREFIX=/usr \
		-D CMAKE_BUILD_TYPE=Release         \
		-D BUILD_TESTING=OFF                \
		-W no-author ..
}
build() {
	make -j$(nproc)
}

install() {
	make install
}
