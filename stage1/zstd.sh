#!/bin/bash

export SOURCE_VERSION="1.5.7"
export SOURCE_NAME=zstd-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/facebook/zstd/releases/download/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

build() {
	pushd ..
	make -j$(nproc) prefix=/usr
	ret=$?
	popd
	return $ret
}

prebuild() {
	return 0
}

install() {
	pushd ..
	make prefix=/usr install
	ret=$?
	popd
	rm -v /usr/lib/libzstd.a
	return $ret
}

