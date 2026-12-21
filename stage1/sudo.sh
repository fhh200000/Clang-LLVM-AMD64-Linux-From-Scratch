#!/bin/bash

export SOURCE_VERSION="1.9.17p2"
export SOURCE_NAME=sudo-${SOURCE_VERSION}
export SCRIPT_DIR=$(pwd)

download() {
	wget https://www.sudo.ws/dist/${SOURCE_NAME}.tar.gz
	tar -xf ${SOURCE_NAME}.tar.gz
}

prebuild() {
	sed -e 's/\([->.a-zA-Z_]*\)->length/ASN1_STRING_length(\1)/' \
		-i ../lib/iolog/hostcheck.c
	../configure --prefix=/usr         \
            --libexecdir=/usr/lib \
            --with-env-editor     \
            --docdir=/usr/share/doc/sudo-1.9.17p2 \
            --with-passprompt="[sudo] password for %p: "
	return $?
}

build() {
	make -j$(nproc)
	return $?
}

install() {
	make install
	ret=$?
	cat > /etc/sudoers.d/00-sudo << "EOF"
%wheel ALL=(ALL) ALL
EOF
	cat > /etc/pam.d/sudo << "EOF"
# Begin /etc/pam.d/sudo

# include the default auth settings
auth      include     system-auth

# include the default account settings
account   include     system-account

# Set default environment variables for the service user
session   required    pam_env.so

# include system session defaults
session   include     system-session

# End /etc/pam.d/sudo
EOF
	chmod 644 /etc/pam.d/sudo
	return $ret
}

