#!/bin/bash

export SOURCE_VERSION="2.1.13-stable"
export SOURCE_NAME=libevent-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/libevent/libevent/releases/download/release-${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	sed -i 's/python/&3/' ../event_rpcgen.py
	../configure --prefix=/usr --disable-static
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

