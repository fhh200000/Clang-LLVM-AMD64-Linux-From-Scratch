export SOURCE_VERSION=2.2.6
export SOURCE_NAME=glycin-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://download.gnome.org/sources/glycin/2.2/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
}
prebuild() {
	pushd ..
	cargo vendor
	popd
	meson setup --prefix=/usr           \
	--buildtype=release     \
	-D libglycin-gtk4=false \
	-D tests=false ..
}

build() {
	ninja
}

install() {
	ninja install
}

