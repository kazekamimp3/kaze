#!/bin/bash
# usage: proc_act.sh NN "A B [C]"
set -e
cd /workspace/tts/pirate_saga/rewrite/act$1
N=$1; P=$2
# wait for all parts to exist and be stable
while true; do ok=1; for p in $P; do f=Act${N}_${p}_raw.wav; [ -s "$f" ] || ok=0; done
  if [ $ok = 1 ]; then s1=$(cat Act${N}_*_raw.wav | wc -c); sleep 20; s2=$(cat Act${N}_*_raw.wav | wc -c); [ "$s1" = "$s2" ] && break; fi
  sleep 30; done
AF="adynamicequalizer=dfrequency=6500:dqfactor=1.5:tfrequency=6500:tqfactor=1.5:threshold=0.02:ratio=4:range=8:attack=2:release=60:mode=cutabove,dynaudnorm=f=150:g=15:p=0.9:m=10"
IN=""; FC=""; CAT=""; i=0
for p in $P; do IN="$IN -i Act${N}_${p}_raw.wav"; FC="$FC[$i]$AF[s$i];"; CAT="$CAT[s$i]"; i=$((i+1)); done
ffmpeg -nostats -y -loglevel error $IN -filter_complex "${FC}${CAT}concat=n=$i:v=0:a=1,loudnorm=I=-16:TP=-1.5:LRA=7,aresample=24000" -ac 1 /tmp/g$N.wav
DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 /tmp/g$N.wav)
BR=96k; awk "BEGIN{exit !($DUR*12000>24500000)}" && BR=80k; awk "BEGIN{exit !($DUR*10000>24500000)}" && BR=72k
OUT=../fixed/S7NS_PirateSaga_Act$N.mp3
ffmpeg -nostats -y -loglevel error -i /tmp/g$N.wav -af "volume=1.5dB,aresample=96000,alimiter=limit=0.76:level=false:attack=0.5:release=40,aresample=24000" -ac 1 -b:a $BR $OUT
ffmpeg -nostats -i $OUT -af ebur128=peak=true -f null - 2>&1 | rg "^\s+(I|Peak):"
echo "Act$N dur=$DUR br=$BR size=$(stat -c%s $OUT)"
