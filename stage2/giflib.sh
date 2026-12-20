export SOURCE_VERSION=6.1.3
export SOURCE_NAME=giflib-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://sourceforge.net/projects/giflib/files/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	pushd ..
	cp pic/gifgrid.gif doc/giflib-logo.gif
	popd
}

build() {
	pushd ..
	make -j$(nproc)
	ret=$?
	popd
	return $ret
}

install() {
	pushd ..

	make PREFIX=/usr install &&
	rm -fv /usr/lib/libgif.a &&
	find doc \( -name Makefile\* -o -name \*.1 \
		-o -name \*.xml \) -exec rm -v {} \; &&
	/usr/bin/install -v -dm755 /usr/share/doc/${SOURCE_NAME} &&
	cp -v -R doc/* /usr/share/doc/${SOURCE_NAME}
	ret=$?
	popd
	return $ret
}

