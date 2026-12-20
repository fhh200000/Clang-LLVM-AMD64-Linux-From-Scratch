export SOURCE_VERSION=6.140.0
export SOURCE_NAME=qtwebengine-everywhere-src-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://mirrors.tuna.tsinghua.edu.cn/qt/official_releases/qtwebengine/6.140/6.140.0/src/${SOURCE_NAME}.tar.xz
	tar -xf ${SOURCE_NAME}.tar.xz
	wget https://www.linuxfromscratch.org/patches/blfs/svn/qtwebengine-6.140.0-icu4c_79-1.patch
}

prebuild() {
	pushd ..
	patch -Np1 -i ../qtwebengine-6.140.0-icu4c_79-1.patch
	patch -Np1 -i ${SCRIPT_DIR}/qtwebengine-fix-clang-build.patch
	sed -e '/skip_stdlib_files = \[/,/\]/{/"profiler_builtins",/d}' \
		-i src/3rdparty/chromium/build/rust/std/BUILD.gn
	sed -e '/ifndef SYS_SECCOMP/,+2 d' \
		-i src/3rdparty/chromium/sandbox/linux/system_headers/linux_seccomp.h
	patch -Np1 -i ${SCRIPT_DIR}/qtwebengine-remove-gl.diff
	popd
	cmake -D CMAKE_MESSAGE_LOG_LEVEL=STATUS             \
		-D QT_FEATURE_webengine_system_ffmpeg=ON      \
		-D QT_FEATURE_webengine_system_icu=ON         \
		-D QT_FEATURE_webengine_proprietary_codecs=ON \
		-D QT_FEATURE_webengine_webrtc_pipewire=ON    \
		-D QT_BUILD_EXAMPLES_BY_DEFAULT=OFF           \
		-D QT_GENERATE_SBOM=OFF                       \
		-G Ninja -W no-author ..
}

build() {
	export LIBATOMIC_EXISTS=1
	if [ ! -e /usr/lib/libatomic.a ]; then
	export LIBATOMIC_EXISTS=0
	touch /usr/lib/libatomic.a
	fi
	ninja
}

install() {
	ninja install
	if [ "x$LIBATOMIC_EXISTS" == "x0" ]; then
	rm /usr/lib/libatomic.a
	fi
	unset LIBATOMIC_EXISTS
}

