#!/bin/bash

export SOURCE_VERSION="6.6"
export SOURCE_NAME=ncurses-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://ftp.gnu.org/gnu/ncurses/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	../configure --prefix=/usr    \
		--with-shared    \
		--without-normal \
		--without-debug  \
		--without-cxx-binding \
		--with-abi-version=5 \
		--enable-widec
}

build() {
	make -j$(nproc) sources libs
}

install() {
	cp -av lib/lib*.so.5* /usr/lib
	ln -sfv libncursesw.so.5 /usr/lib/libcurses.so.5
}
