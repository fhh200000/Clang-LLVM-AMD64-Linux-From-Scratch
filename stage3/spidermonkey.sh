#!/bin/bash

export SOURCE_VERSION="140.17.0"
export SOURCE_NAME="firefox-${SOURCE_VERSION}"
export SCRIPT_DIR=$(pwd)

download() {
	wget https://archive.mozilla.org/pub/firefox/releases/${SOURCE_VERSION}esr/source/${SOURCE_NAME}esr.source.tar.xz
	tar -xf ${SOURCE_NAME}esr.source.tar.xz
	wget https://www.linuxfromscratch.org/patches/blfs/svn/spidermonkey-${SOURCE_VERSION}-python_3.14_fixes-1.patch
}

prebuild() {	
	pushd ../
	patch -Np1 -i ../spidermonkey-${SOURCE_VERSION}-python_3.14_fixes-1.patch 
	patch -Np1 -i ${SCRIPT_DIR}/spidermonkey-fix-clang-rust-build.patch
	cat > mozconfig <<'EOF'
ac_add_options --prefix=/usr
ac_add_options --enable-project=js
ac_add_options --disable-debug-symbols
ac_add_options --disable-jemalloc
ac_add_options --enable-readline
ac_add_options --enable-rust-simd
ac_add_options --with-intl-api
ac_add_options --with-system-icu
ac_add_options --with-system-zlib
EOF
	popd
	return 0
}

build() {
	pushd ..
	export MOZBUILD_STATE_PATH=$(pwd)/mozbuild
	MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=none ./mach build -j1
	ret=$?
	popd
	return $ret
}

install() {
	pushd ..
	MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=none ./mach install &&
		rm -v /usr/lib/libjs_static.ajs &&
		sed -i '/@NSPR_CFLAGS@/d' /usr/bin/js140-config &&
		sed '$i#define XP_UNIX' -i /usr/include/mozjs-140/js-config.h
	ret=$?
	popd
	return $ret
}

