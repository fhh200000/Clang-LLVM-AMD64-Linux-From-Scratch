#!/bin/bash

export SOURCE_VERSION="3.14.7"
export SOURCE_NAME=Python-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.python.org/ftp/python/${SOURCE_VERSION}/${SOURCE_NAME}.tar.xz
	wget https://www.linuxfromscratch.org/patches/lfs/13.1/Python-3.14.7-openssl_4-1.patch
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	patch -Np1 -i ../Python-3.14.7-openssl_4-1.patch
	popd
	../configure --prefix=/usr       \
		--enable-shared     \
		--with-system-expat    \
		--enable-optimizations \
		--without-static-libpython \
		--with-lto
	ret=$?
	return $ret
}

build() {
	make -j$(nproc)
	ret=$?
	return $ret
}

install() {
	make install
	ret=$?
	cat > /etc/pip.conf <<- EOF
	[global]
	root-user-action = ignore
	disable-pip-version-check = true
	EOF
	ln -s python3 /usr/bin/python
	ln -s python3-config /usr/bin/python-config
	return $ret
}

