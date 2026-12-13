#!/bin/bash

export SOURCE_VERSION="4.0.1"
export SOURCE_NAME=mpdecimal-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.bytereef.org/software/mpdecimal/releases/mpdecimal-${SOURCE_VERSION}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	../configure --prefix=/usr \
		--disable-static  \
		--docdir=/usr/share/doc/${SOURCE_NAME}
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

