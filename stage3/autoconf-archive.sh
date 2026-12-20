#!/bin/bash

export SOURCE_VERSION="2026.11.11"
export SOURCE_NAME=autoconf-archive-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget http://ftpmirror.gnu.org/autoconf-archive/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	../configure --prefix=/usr 
	return $?
}

build() {
	make -j$(nproc)
	return $?
}

install() {
	make install
	ret=$?
	return $ret
}

