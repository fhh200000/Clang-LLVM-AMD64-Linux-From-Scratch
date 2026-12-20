export SOURCE_VERSION=1.26.12
export SOURCE_NAME=mupdf-${SOURCE_VERSION}-source
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.mupdf.com/downloads/archive/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	pushd ..
	cat > user.make << EOF
USE_SYSTEM_BROTLI := yes
USE_SYSTEM_FREETYPE := yes
USE_SYSTEM_HARFBUZZ := yes
USE_SYSTEM_JBIG2DEC := no
USE_SYSTEM_JPEGXR := no # not used without HAVE_JPEGXR
USE_SYSTEM_LCMS2 := no # lcms2mt is strongly preferred
USE_SYSTEM_LIBJPEG := yes
USE_SYSTEM_MUJS := no # build needs source anyway
USE_SYSTEM_OPENJPEG := yes
USE_SYSTEM_ZLIB := yes
USE_SYSTEM_GLUT := yes
USE_SYSTEM_CURL := yes
USE_SYSTEM_GUMBO := no
EOF
	ret=$?
	popd
	return "$ret"
}

build() {
	pushd ..
	make -j$(nproc) LD="ld -m elf_x86_64" build=release shared=yes verbose=yes
	ret=$?
	popd
	return "$ret"
}

install() {
	pushd ..
	make -j$(nproc) LD="ld -m elf_x86_64" prefix=/usr shared=yes \
		docdir=/usr/share/doc/mupdf-${SOURCE_VERSION} install &&
	ln -sfv libmupdf.so.26.12 /usr/lib/libmupdf.so.26 &&
	ln -sfv libmupdf.so.26 /usr/lib/libmupdf.so &&
	chmod 755 /usr/lib/libmupdf.so.26.12 &&
	ln -sfv mupdf-x11 /usr/bin/mupdf
	ret=$?
	popd
	return "$ret"
}
