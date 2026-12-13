#!/bin/bash

export SOURCE_VERSION="1.4.4"
export SOURCE_NAME=rpcsvc-proto-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget  https://github.com/thkukuk/rpcsvc-proto/releases/download/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	../configure --sysconfdir=/etc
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

