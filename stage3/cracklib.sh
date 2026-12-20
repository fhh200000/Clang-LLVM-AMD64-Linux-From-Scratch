#!/bin/bash

export SOURCE_VERSION="2.10.4"
export SOURCE_NAME=cracklib-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/cracklib/cracklib/releases/download/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
	wget https://github.com/cracklib/cracklib/releases/download/v${SOURCE_VERSION}/cracklib-words-${SOURCE_VERSION}.xz
}

prebuild() {
	export PATH=$PATH:$(realpath overlay)
	../configure --prefix=/usr                      \
		--disable-static                   \
		--with-default-dict=/usr/lib/cracklib/pw_dict
}

build() {
	make -j$(nproc)
}

install() {
	make install &&
	/usr/bin/install -v -m755 -d /usr/share/dict /usr/lib/cracklib &&
	/usr/bin/install -v -m644 ../../cracklib-words-${SOURCE_VERSION}.xz /usr/share/dict/cracklib-words.xz &&
	xzcat /usr/share/dict/cracklib-words.xz > /usr/share/dict/cracklib-words &&
	ln -v -sf cracklib-words /usr/share/dict/words &&
	echo $(hostname) >> /usr/share/dict/cracklib-extra-words &&
	create-cracklib-dict /usr/share/dict/cracklib-words /usr/share/dict/cracklib-extra-words
}

