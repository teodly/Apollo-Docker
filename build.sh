#!/bin/sh -e
git submodule update --init --recursive
docker build -t apollo .
wget -c -O ./model/pytorch_model.bin https://huggingface.co/JusperLee/Apollo/resolve/main/pytorch_model.bin

