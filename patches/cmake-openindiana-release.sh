#!/bin/sh
set -e
export PATH="$HOME/local/bin:$PATH"
cd "$(dirname "$0")/.."
rm -rf build
mkdir build
cd build
cmake -G "Unix Makefiles" \
  -DCMAKE_BUILD_TYPE=Release \
  -DONATIVE=ON \
  -DFFMPEG=OFF \
  -DBINKDEC=ON \
  -DUSE_VULKAN=OFF \
  -DUSE_DX12=OFF \
  -DSDL2=ON \
  -DSDL2_DIR=/usr/lib/amd64/cmake/SDL2 \
  ../neo

cd ../build
gmake -j$(psrinfo | wc -l)