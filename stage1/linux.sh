#!/bin/bash

export SOURCE_VERSION=7.1.3
export SOURCE_NAME=linux-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.kernel.org/pub/linux/kernel/v7.x/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	LLVM=1 make mrproper
	ret=$?
	popd
	return $ret
}

build() {
	pushd ..
	LLVM=1 ./scripts/kconfig/merge_config.sh arch/x86/configs/x86_64_defconfig ${SCRIPT_DIR}/linux-config-fragment
	LLVM=1 make olddefconfig
	LLVM=1 make -j$(nproc)
	ret=$?
	popd
	return $ret
}

install() {
	pushd ..
	LLVM=1 make modules_install
	ret=$?
	cp -fv arch/x86/boot/bzImage /boot/vmlinuz-${SOURCE_VERSION}-lfs-13.1-systemd
	cp -fv System.map /boot/System.map-${SOURCE_VERSION}
	cp -fv .config /boot/config-${SOURCE_VERSION}
	popd
	return $ret
}

