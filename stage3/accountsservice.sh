#!/bin/bash

export SOURCE_VERSION=26.27.3
export SOURCE_NAME=accountsservice-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://gitlab.freedesktop.org/accountsservice/accountsservice/-/archive/${SOURCE_VERSION}/${SOURCE_NAME}.tar.bz2
	tar -xf ${SOURCE_NAME}.tar.bz2
}

prebuild() {
	sed -i '/^SIMULATED_SYSTEM_LOCALE/s/en_IE.UTF-8/en_HK.iso88591/' ../tests/test-daemon.py
	meson setup --prefix=/usr --buildtype=release -D admin_group=adm ..
}

build() {
	ninja
}

install() {
	ninja install
}
