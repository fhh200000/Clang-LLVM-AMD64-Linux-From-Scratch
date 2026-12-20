export SOURCE_VERSION=2.3.1
export SOURCE_NAME=gpgme-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.gnupg.org/ftp/gcrypt/gpgme/${SOURCE_NAME}.tar.bz2
	tar -xf ${SOURCE_NAME}.tar.bz2
}

prebuild() {
	../configure --prefix=/usr
}

build() {
	make -j$(nproc)
}

install() {
	make install
}

