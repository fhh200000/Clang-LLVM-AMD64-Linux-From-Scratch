#!/bin/bash

export SOURCE_VERSION="63"
export SOURCE_TAG=r${SOURCE_VERSION}
export SOURCE_NAME=inih-${SOURCE_TAG}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/benhoyt/inih/archive/${SOURCE_TAG}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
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

