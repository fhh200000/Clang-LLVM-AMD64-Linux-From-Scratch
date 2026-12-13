#!/bin/bash

export SOURCE_VERSION=2.44
export SOURCE_NAME=glibc-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://ftp.gnu.org/gnu/glibc/${SOURCE_NAME}.tar.xz
	wget https://www.linuxfromscratch.org/patches/lfs/13.1/glibc-fhs-1.patch
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	patch -Np1 -i ../glibc-fhs-1.patch
	patch -Np1 -i ${SCRIPT_DIR}/glibc-add-sfp_handle_exceptions.patch 
	ret=$?
	popd
	CC="clang --sysroot=${LFS}" CXX="clang++ --sysroot=${LFS}" CFLAGS="-O3 -march=native -mtune=native" ../configure \
		--prefix=/usr                      \
		--host=$LFS_TGT                    \
		--build=$(../scripts/config.guess) \
		--disable-werror                   \
		--disable-nscd                     \
		libc_cv_slibdir=/usr/lib           \
		--enable-kernel=5.10
	return $?
}

build() {
	make -j$(nproc)
}

install() {
	make DESTDIR=$LFS install
	sed '/RTLDLIST=/s@/usr@@g' -i $LFS/usr/bin/ldd
}

