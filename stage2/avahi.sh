export SOURCE_VERSION=0.9-rc5
export SOURCE_NAME=avahi-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
		wget https://github.com/lathiat/avahi/archive/v${SOURCE_VERSION}/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
	wget https://www.linuxfromscratch.org/patches/blfs/svn/avahi-0.9-rc5-ipv6_race_condition_fix-1.patch
}

prebuild() {
	pushd ..
	groupadd -fg 84 avahi &&
		useradd -c "Avahi Daemon Owner" -d /run/avahi-daemon -u 84 \
		-g avahi -s /bin/false avahi
	groupadd -fg 86 netdev
	patch -Np1 -i ../avahi-0.9-rc5-ipv6_race_condition_fix-1.patch
	sed -i '426a if (events & AVAHI_WATCH_HUP) { \
client_free(c); \
return; \
}' avahi-daemon/simple-protocol.c
	./autogen.sh
	popd	
	../configure \
		--prefix=/usr        \
		--sysconfdir=/etc    \
		--localstatedir=/var \
		--disable-static     \
		--disable-libevent   \
		--disable-mono       \
		--disable-monodoc    \
		--disable-python     \
		--disable-qt3        \
		--disable-qt4        \
		--disable-qt5        \
		--enable-core-docs   \
		--disable-manpages   \
		--with-distro=none   \
		--with-dbus-system-address='unix:path=/run/dbus/system_bus_socket'
}

build() {
	make -j$(nproc)
}

install() {
	make install
}

