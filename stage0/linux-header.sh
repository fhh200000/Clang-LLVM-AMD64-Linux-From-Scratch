#!/bin/bash

export SOURCE_VERSION=7.1.8
export SOURCE_NAME=linux-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.kernel.org/pub/linux/kernel/v7.x/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	make mrproper
	ret=$?
	popd
	return $ret
}

build() {
	pushd ..
	make headers
	ret=$?
	popd
	return $ret
}

install() {
	pushd ..
	mkdir -p $LFS/usr
	cp -rv usr/include $LFS/usr/
	find $LFS/usr/include -type f ! -name '*.h' -delete
	ret=$?
	popd
	return $ret
}

