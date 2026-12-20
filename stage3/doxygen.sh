export SOURCE_VERSION=1.18.0
export SOURCE_NAME=doxygen-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://doxygen.nl/files/${SOURCE_NAME}.src.tar.gz
	tar -xf ${SOURCE_NAME}.src.tar.gz
}

prebuild() {
	grep -rl '^#!.*python$' .. | xargs sed -i '1s/python/&3/'
	pushd ..
	patch -Np1 -i ${SCRIPT_DIR}/doxygen-fix-clang-build.patch
	popd
	cmake -G "Unix Makefiles"          \
		-D CMAKE_BUILD_TYPE=Release  \
		-D CMAKE_INSTALL_PREFIX=/usr \
		-D build_wizard=ON           \
		-D force_qt=Qt6              \
		-D use_libclang=ON			 \
		-W no-author ..
}
build() {
	make -j$(nproc)
}

install() {
	make install
}
