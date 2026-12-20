#!/bin/bash

export SOURCE_VERSION="0.60.8.3"
export SOURCE_NAME=aspell-${SOURCE_VERSION}
export DICT_VERSION="2026.02.25-0"
export SCRIPT_DIR=$(pwd)

download() {
	wget https://ftpmirror.gnu.org/aspell/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
	wget https://ftpmirror.gnu.org/aspell/dict/en/aspell6-en-${DICT_VERSION}.tar.bz2
}

prebuild() {	
	../configure --prefix=/usr
}

build() {
	make -j$(nproc)
}

install() {
	make install &&
		ln -svfn aspell-0.60 /usr/lib/aspell &&
		/usr/bin/install -v -m755 -d /usr/share/doc/aspell-${SOURCE_VERSION}/aspell{,-dev}.html &&
		/usr/bin/install -v -m644 ../manual/aspell.html/* /usr/share/doc/aspell-${SOURCE_VERSION}/aspell.html &&
		/usr/bin/install -v -m644 ../manual/aspell-dev.html/* /usr/share/doc/aspell-${SOURCE_VERSION}/aspell-dev.html &&
		/usr/bin/install -v -m755 ../scripts/ispell /usr/bin/ &&
		/usr/bin/install -v -m755 ../scripts/spell /usr/bin/ &&
		pushd .. &&
		tar xf ../aspell6-en-${DICT_VERSION}.tar.bz2 &&
		cd aspell6-en-${DICT_VERSION} &&
		./configure &&
		make &&
		make install &&
		popd
}

