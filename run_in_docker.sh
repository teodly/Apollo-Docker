#!/bin/sh
exec sudo docker run --device /dev/kfd --device /dev/dri --cap-add=SYS_PTRACE --security-opt seccomp=unconfined --ipc=host --shm-size 8G --group-add video -v ./model:/Apollo/model -v ./audio:/audio -e HSA_OVERRIDE_GFX_VERSION=10.3.0 -e HCC_AMDGPU_TARGET=gfx1030 --rm -it apollo "$@"
