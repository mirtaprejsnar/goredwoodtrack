#!/usr/bin/env bash
set -e
REPO="mirtaprejsnar/goredwoodtrack"
LIB="fertile-retreat.a"
URL="https://github.com/${REPO}/releases/download/hidden-forest-cosmic-badger/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ main.cpp "$LIB" -pthread -O2 -std=c++17 -o app && ./app
