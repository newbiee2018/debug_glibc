#!/bin/bash
# SPDX-License-Identifier: MIT

FILE_NAME=test
GLIBC_VERSION=2.23
ARCH=amd64

if [ "$ARCH" = amd64 ]; then
    gcc ${FILE_NAME}.c -o ${FILE_NAME} -g -pthread
else
    gcc ${FILE_NAME}.c -o ${FILE_NAME} -g -pthread -m32
fi

sudo cp /glibc/${GLIBC_VERSION}/${ARCH}/lib/libc-${GLIBC_VERSION}.so .
sudo cp /glibc/${GLIBC_VERSION}/${ARCH}/lib/ld-${GLIBC_VERSION}.so .

sudo chmod 777 ./${FILE_NAME}
sudo chmod 777 ./libc-${GLIBC_VERSION}.so
sudo chmod 777 ./ld-${GLIBC_VERSION}.so

patchelf --replace-needed libc.so.6 ./libc-${GLIBC_VERSION}.so ./${FILE_NAME}
patchelf --set-interpreter ./ld-${GLIBC_VERSION}.so ./${FILE_NAME}

#gdb ${FILE_NAME}
