#!/bin/bash

export SOURCE_VERSION="1.24.1"
export SOURCE_NAME=groff-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://ftp.gnu.org/gnu/groff/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	pushd ..
	patch -Np1 -i ${SCRIPT_DIR}/groff-fix-clang-build.patch
	popd
	PAGE=A4 ../configure --prefix=/usr 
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

