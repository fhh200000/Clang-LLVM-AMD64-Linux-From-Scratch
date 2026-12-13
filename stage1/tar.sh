#!/bin/bash

export SOURCE_VERSION="1.35"
export SOURCE_NAME=tar-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.linuxfromscratch.org/patches/lfs/13.1/tar-1.35-acl_fix-1.patch
	wget https://ftp.gnu.org/gnu/tar/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	patch -Np1 -i ../tar-1.35-acl_fix-1.patch
	popd
	FORCE_UNSAFE_CONFIGURE=1 ../configure --prefix=/usr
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

