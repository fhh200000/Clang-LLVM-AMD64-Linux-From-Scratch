#!/bin/bash

export SOURCE_VERSION="0.3.113"
export SOURCE_NAME=libaio-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://codeberg.org/jmoyer/libaio/releases/download/${SOURCE_NAME}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	sed -i '/install.*libaio.a/s/^/#/' ../src/Makefile
	case "$(uname -m)" in
		i?86) sed -e 's/off_t/off64_t/' -i ../harness/cases/23.t ;;
	esac
}

build() {
	pushd ..
	make
	ret=$?
	popd
	return $ret
}

install() {
	pushd ..
	make install
	ret=$?
	popd
	return $ret
}

