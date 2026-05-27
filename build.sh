#!/bin/bash
set -e
cd "$(dirname "$0")"
ca65 -o SMW_NES.o SMW_NES.s && \
ca65 -o header.o header.s && \
ca65 -o chr_data.o chr_data.s && \
ld65 -C mmc3.cfg -o SMW_NES.nes SMW_NES.o header.o chr_data.o && \
echo "Build successful."
