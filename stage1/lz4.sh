#!/bin/bash

export SOURCE_VERSION="1.10.0"
export SOURCE_NAME=lz4-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/lz4/lz4/releases/download/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	return 0
}

build() {
	pushd ..
	make BUILD_STATIC=no -j$(nproc)  PREFIX=/usr 
	ret=$?
	popd
	return $ret
}

install() {
	pushd ..
	make BUILD_STATIC=no install  PREFIX=/usr 
	ret=$?
	popd
	return $ret
}

