#!/bin/bash

export SOURCE_VERSION="1.25.0"
export SOURCE_NAME=wget-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://ftp.gnu.org/gnu/wget/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	NEW_LINE='#if !defined OPENSSL_NO_SSL3_METHOD '
	NEW_LINE+='&& OPENSSL_VERSION_NUMBER < 0x40000000L'

	sed -i "/SSL3/c $NEW_LINE" ../src/openssl.c
	unset NEW_LINE 

	CC="clang --sysroot=$LFS" CXX="clang++ --sysroot=$LFS" \
		../configure --prefix=/usr      \
		--host=${LFS_TGT} \
		--sysconfdir=/etc  \
		--with-ssl=openssl \
		--without-libpsl \
		--disable-pcre \
		--disable-pcre2 \
		--disable-iri
	return $?
}

build() {
	make -j$(nproc)
	return $?
}

install() {
	make DESTDIR=$LFS install
	ret=$?
	return $ret
}

