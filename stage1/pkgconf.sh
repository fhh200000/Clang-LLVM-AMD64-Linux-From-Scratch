#!/bin/bash

export SOURCE_VERSION="3.0.5"
export SOURCE_NAME=pkgconf-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://distfiles.ariadne.space/pkgconf/${SOURCE_NAME}.tar.xz
	wget https://github.com/mesonbuild/meson/releases/download/1.12.0/meson-1.12.0.tar.gz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	tar -xf ../../meson-1.12.0.tar.gz
	python3 ./meson-1.12.0/meson.py setup --prefix=/usr --buildtype=release ..
	return $?
}

build() {
	ninja
	return $?
}

install() {
	ninja install
	ret=$?
	mv /usr/share/doc/pkgconf{,-3.0.5}
	ln -sv pkgconf   /usr/bin/pkg-config
	ln -sv pkgconf.1 /usr/share/man/man1/pkg-config.1
	return $ret
}

