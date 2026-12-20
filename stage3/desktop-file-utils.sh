#!/bin/bash

export SOURCE_VERSION="0.29"
export SOURCE_NAME=desktop-file-utils-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.freedesktop.org/software/desktop-file-utils/releases/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {	
	meson setup --prefix=/usr --buildtype=release ..
}

build() {
	ninja
}

install() {
	ninja install
}

