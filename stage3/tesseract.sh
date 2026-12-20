#!/bin/bash

export SOURCE_VERSION="5.5.3"
export SOURCE_NAME=tesseract-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/tesseract-ocr/tesseract/archive/${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {	
	pushd ..
	patch -Np1 -i ${SCRIPT_DIR}/tesseract-fix-clang-build.patch
	./autogen.sh
	popd
	../configure --prefix=/usr --disable-static
}

build() {
	make -j$(nproc)
}

install() {
	make install
}

