export SOURCE_VERSION=3.8.1
export SOURCE_NAME=libsoup-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://download.gnome.org/sources/libsoup/3.8/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}

prebuild() {
	pushd ..
	sed 's/apiversion/soup_version/' -i docs/reference/meson.build
	popd
	meson setup --prefix=/usr --buildtype=release --wrap-mode=nofallback ..
}

build() {
	ninja
}

install() {
	ninja install
}

