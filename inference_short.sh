#!/bin/sh
./run_in_docker.sh python3 inference.py --in_wav /audio/"$1" --out_wav /audio/"$2"
