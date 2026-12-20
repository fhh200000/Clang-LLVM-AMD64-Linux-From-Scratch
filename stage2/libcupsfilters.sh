export SOURCE_VERSION=2.1.2
export SOURCE_NAME=libcupsfilters-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/OpenPrinting/libcupsfilters/releases/download/${SOURCE_VERSION}/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	../configure --prefix=/usr    \
	--disable-static \
		    --docdir=/usr/share/doc/libcupsfilters-${SOURCE_VERSION}
}

build() {
	make -j$(nproc)
}

install() {
	make install
}

