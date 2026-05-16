#!/bin/bash

# GoldenDict: cross-build on Linux for Linux

IMG=goldendict-debtx-builder
CONT=goldendict_build

set -xe

image() {
	cat <<EOF | podman build -t $IMG -f - .
FROM debian:trixie-slim
RUN apt update && \
 apt install -y \
  make
RUN apt install -y \
 gcc g++
RUN apt install -y \
 libqt5svg5-dev \
 libqt5x11extras5-dev \
 qt5-qmake \
 qttools5-dev \
 qtwebengine5-dev
RUN apt install -y \
 libbz2-dev \
 libeb16-dev \
 libhunspell-dev \
 liblzo2-dev \
 libxtst-dev \
 x11proto-record-dev \
 zlib1g-dev
EOF
}

if ! podman container exists $CONT ; then
	if ! podman image exists $IMG ; then
		image
	fi

	podman create --attach --tty \
	 -v $(pwd):/src \
	 --workdir /src \
	 --name $CONT \
	 $IMG \
	 make -j$(nproc)
fi

podman start --attach $CONT
