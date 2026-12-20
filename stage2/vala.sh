export SOURCE_VERSION=0.56.19
export SOURCE_NAME=vala-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://download.gnome.org/sources/vala/0.56/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	./configure --prefix=/usr
	ret=$?
	popd
	return $ret
}

build() {
	pushd ..
	make -j$(nproc) bootstrap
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

