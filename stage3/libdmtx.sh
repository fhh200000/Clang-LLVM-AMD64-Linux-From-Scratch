#!/bin/bash

export SOURCE_VERSION="0.7.8"
export SOURCE_NAME=libdmtx-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/dmtx/libdmtx/archive/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	sed -i 's/3.5/3.10/' ../CMakeLists.txt &&
	cmake -D CMAKE_INSTALL_PREFIX=/usr ..
}

build() {
	make -j$(nproc)
}

install() {
	make install
}

