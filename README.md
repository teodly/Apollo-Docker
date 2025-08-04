# Apollo for ROCm in Docker

This is Dockerfile and convenience scripts for using **[Apollo: Band-sequence Modeling for High-Quality Audio Restoration](https://github.com/JusperLee/Apollo)** ([my fork](https://github.com/teodly/Apollo)).


## How to use

Install Docker, wget, FFmpeg and, if you want to do listening tests, squishyball.

Build Docker image and download weights:

```
./build.sh
```


### Try to undo lossy compression on a short audio fragment

Must fit in VRAM so several seconds maximum. Convert lossy compressed file to a .wav in the `./audio` directory, then:

```
./inference_short.sh input.wav output.wav
```

and you'll find supposedly restored audio in `./audio/output.wav`


### Try to undo lossy compression on a whole track

```
./repair_lossy.sh /path/to/audio/file.mp3
```

After file is processed, output path will be printed and you will be able to listen to it.


### Evaluate the algorithm yourself (listening test)

Input should be a lossless audio file. squishyball must be installed.

```
./listen.sh /path/to/audio/file.flac
```

After file is processed, playback using squishyball will start instantly. You will be able to compare different versions of the file: original (ground truth), restored and lossy compressed.

If environment variable `blind=1` is set, squishyball will start in A/B blind test mode and your task is to choose what sounds better, only original and restored versions are available then.


## Tested with

Radeon RX 6600 XT

This GPU is not officially supported by ROCm, if yours is, you may want to remove `-e HSA_OVERRIDE_GFX_VERSION=10.3.0 -e HCC_AMDGPU_TARGET=gfx1030` from `run_in_docker.sh`


## License

This repository itself is dedicated to the public domain, feel free to adapt to your projects without giving attribution.

Note that it includes Apollo licensed under [CC-BY-SA 4.0 International](https://github.com/JusperLee/Apollo/blob/main/LICENSE)
