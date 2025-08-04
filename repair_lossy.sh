#!/bin/sh -e
input="$1"
name="$(basename "$input" .mp3)"
in_wav="$name.lossy.wav"
out_wav="$name.restored.wav"
ffmpeg -i "$input" -c:a pcm_f32le -y "./audio/$name.lossy.wav"
./run_in_docker.sh python3 inference_long.py --in_wav "/audio/$in_wav" --out_wav "/audio/$out_wav" --ckpt model/pytorch_model.bin
echo "Supposedly restored audio saved to: ./audio/$out_wav"
echo "Do you want to play it? [y(es,mpv) / s(=yes,squishyball) / n(o)]"
read play
if [ "$play" == "y" ]; then
	mpv "./audio/$out_wav"
elif [ "$play" == "s" ]; then
	squishyball -d default "./audio/$out_wav" "./audio/$in_wav"
fi

