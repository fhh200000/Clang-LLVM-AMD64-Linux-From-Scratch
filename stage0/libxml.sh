#!/bin/bash

export SOURCE_VERSION="2.15.4"
export SOURCE_NAME=libxml2-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://download.gnome.org/sources/libxml2/2.15/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	CC="clang --sysroot=${LFS}" CXX="clang++ --sysroot=${LFS}" \
		meson setup ..          \
			--prefix=/usr       \
			--buildtype=release \
			-D history=enabled  \
			-D icu=enabled 
	return $?
}

build() {
	ninja
	return $?
}

install() {
	DESTDIR=$LFS ninja install
	ret=$?
	sed "s/--static/--shared/" -i ${LFS}/usr/bin/xml2-config
	return $ret
}

