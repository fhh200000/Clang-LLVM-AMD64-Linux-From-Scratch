#!/bin/bash

export SOURCE_VERSION="0.28.9"
export SOURCE_NAME=exiv2-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/Exiv2/exiv2/archive/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	pushd ..
	patch -Np1 -i ${SCRIPT_DIR}/exiv2-fix-clang-build.patch
	popd
	cmake -D CMAKE_INSTALL_PREFIX=/usr   \
	-D CMAKE_BUILD_TYPE=Release    \
	-D EXIV2_ENABLE_VIDEO=yes      \
	-D EXIV2_ENABLE_WEBREADY=yes   \
	-D EXIV2_ENABLE_CURL=yes       \
	-D EXIV2_BUILD_SAMPLES=no      \
	-D CMAKE_SKIP_INSTALL_RPATH=ON \
	-G Ninja ..
}

build() {
	ninja
}

install() {
	ninja install
}

