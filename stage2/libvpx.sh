export SOURCE_VERSION=1.17.0
export SOURCE_NAME=libvpx-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/webmproject/libvpx/archive/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	CC=cc CXX=c++ CFLAGS="-march=native -mtune=native -ffunction-sections -fdata-sections" \
		CXXFLAGS="-march=native -mtune=native -ffunction-sections -fdata-sections" \
		LDFLAGS="-Wl,--gc-sections" \
			../configure --prefix=/usr   \
		--enable-shared \
		--disable-static
}

build() {
	make -j$(nproc)
}

install() {
	make install
}

