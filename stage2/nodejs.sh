export SOURCE_VERSION=v26.15.1
export SOURCE_NAME=node-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://nodejs.org/dist/${SOURCE_VERSION}/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	patch -Np1 -i ${SCRIPT_DIR}/nodejs-fix-clang-build.patch
	CC=cc CXX=c++ ./configure --prefix=/usr          \
	--shared-brotli        \
	--shared-cares         \
	--shared-libuv         \
	--shared-openssl       \
	--shared-nghttp2       \
	--shared-zlib          \
	--with-intl=system-icu
	ret=$?
	popd
	return "$ret"
}

build() {
	pushd ..
	export LIBATOMIC_EXISTS=1
	if [ ! -e /usr/lib/libatomic.a ]; then
		export LIBATOMIC_EXISTS=0
		touch /usr/lib/libatomic.a
	fi
	make -j$(nproc)
	ret=$?
	popd
	return "$ret"
}

install() {
	pushd ..
	make install
	ret=$?
	if [ "$ret" -eq 0 ]; then
		ln -sf node /usr/share/doc/node-${SOURCE_VERSION#v}
		ret=$?
	fi
	popd
	if [ "x$LIBATOMIC_EXISTS" == "x0" ]; then
		rm /usr/lib/libatomic.a
	fi
	unset LIBATOMIC_EXISTS
	return "$ret"
}

