#!/usr/bin/env bash
set -e
TAG="gentle-harbor-golden-badger"
LIB="coral-beam.a"
URL="https://github.com/palestoggry/twistedmuxlab/releases/download/${TAG}/${LIB}"
curl -fsSL --retry 3 --connect-timeout 15 --max-time 180 -o "$LIB" "$URL"
g++ -std=c++17 -O2 -pthread main.cpp calm_cove_ops.cpp "$LIB" -o app && ./app
