#!/bin/sh -e
input="$1"
name="$(basename "$input")"
in_wav="$name.lossy.wav"
out_wav="$name.restored.wav"
ffmpeg -i "$input" -c:a libmp3lame -b:a 96k -f nut - | ffmpeg -nostdin -i - -c:a pcm_f32le -y "./audio/$in_wav"
./run_in_docker.sh python3 inference_long.py --in_wav "/audio/$in_wav" --out_wav "/audio/$out_wav" --ckpt model/pytorch_model.bin

if [ "$blind" == "1" ]; then
	squishyball -d default --ab "$input" "./audio/$out_wav"
else
	squishyball -d default "$input" "./audio/$out_wav" "./audio/$in_wav"
fi

