export SOURCE_VERSION=4.0.9
export SOURCE_NAME=libical-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://github.com/libical/libical/releases/download/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	cmake -D CMAKE_INSTALL_PREFIX=/usr                \
		-D CMAKE_BUILD_TYPE=Release                 \
		-D LIBICAL_STATIC=NO                        \
		-D LIBICAL_BUILD_DOCS=false                 \
		-D LIBICAL_GLIB_VAPI=true                   \
		-D LIBICAL_JAVA_BINDINGS=OFF                \
		-D LIBICAL_GOBJECT_INTROSPECTION=true       \
		..
}

build() {
	make -j1
}

install() {
	make install
}

