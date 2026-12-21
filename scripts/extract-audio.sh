#!/usr/bin/env bash
# Audio Extraction and Transcription Script
# Usage: extract-audio.sh <input_video> <output_dir> [whisper_model] [model_dir]
# Example: extract-audio.sh video.mp4 /tmp/audio medium ~/whisper-models
# model_dir: where Whisper stores/loads models. Defaults to $WHISPER_MODEL_DIR;
#            if neither is set, Whisper uses its own cache (~/.cache/whisper).

set -euo pipefail

[[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" ]] && export PATH="$HOME/bin:$PATH"

INPUT="${1:?Usage: extract-audio.sh <input_video> <output_dir> [whisper_model] [model_dir]}"
OUTPUT_DIR="${2:?Specify output directory}"
MODEL="${3:-base}"  # tiny|base|small|medium|large
MODEL_DIR="${4:-${WHISPER_MODEL_DIR:-}}"  # empty = Whisper's default cache

# Validate input
if [[ ! -f "$INPUT" ]]; then
    echo "ERROR: File not found: $INPUT" >&2
    exit 1
fi

if [[ "$MODEL_DIR" == -* ]]; then
    echo "ERROR: model_dir must not start with '-': $MODEL_DIR" >&2
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

WHISPER_MODEL_ARGS=()
if [[ -n "$MODEL_DIR" ]]; then
    mkdir -p "$MODEL_DIR"
    WHISPER_MODEL_ARGS=(--model_dir "$MODEL_DIR")
fi

echo "=== Audio Extraction ==="
echo "Input: $INPUT"
echo "Model: $MODEL"
echo "Model dir: ${MODEL_DIR:-Whisper default cache}"

# Get audio stream info
AUDIO_INFO=$(ffprobe -v error -select_streams a:0 -show_entries stream=codec_name,sample_rate,channels,bit_rate -of json "$INPUT" 2>/dev/null)
echo "Audio info: $AUDIO_INFO"

# Extract audio as WAV (16kHz mono - optimal for Whisper)
AUDIO_FILE="${OUTPUT_DIR}/audio.wav"
echo ""
echo "Extracting audio to WAV (16kHz mono)..."
ffmpeg -i "$INPUT" \
    -vn \
    -acodec pcm_s16le \
    -ar 16000 \
    -ac 1 \
    "$AUDIO_FILE" \
    -y -loglevel warning 2>&1

echo "Audio extracted: $AUDIO_FILE"

# Detect silence segments
echo ""
echo "=== Silence Detection ==="
SILENCE_FILE="${OUTPUT_DIR}/silence.txt"
ffmpeg -i "$AUDIO_FILE" \
    -af "silencedetect=noise=-30dB:d=0.5" \
    -f null - 2>&1 | grep -E "silence_(start|end)" > "$SILENCE_FILE" || true

if [[ -s "$SILENCE_FILE" ]]; then
    echo "Silence segments detected (see ${SILENCE_FILE}):"
    cat "$SILENCE_FILE"
else
    echo "No significant silence detected"
fi

# Audio volume analysis
echo ""
echo "=== Volume Analysis ==="
VOLUME_FILE="${OUTPUT_DIR}/volume.txt"
ffmpeg -i "$AUDIO_FILE" \
    -af "volumedetect" \
    -f null - 2>&1 | grep -E "(mean_volume|max_volume|histogram)" > "$VOLUME_FILE" || true

if [[ -s "$VOLUME_FILE" ]]; then
    cat "$VOLUME_FILE"
fi

# Transcription with Whisper
echo ""
echo "=== Transcription (Whisper $MODEL) ==="

# Check if whisper is available
if command -v whisper &>/dev/null; then
    whisper "$AUDIO_FILE" \
        --model "$MODEL" \
        ${WHISPER_MODEL_ARGS[@]+"${WHISPER_MODEL_ARGS[@]}"} \
        --output_dir "$OUTPUT_DIR" \
        --output_format all \
        --verbose False \
        2>&1

    echo "Transcription complete. Output files:"
    ls -la "${OUTPUT_DIR}"/audio.{txt,json,srt,vtt,tsv} 2>/dev/null || true
else
    echo "WARNING: whisper CLI not found."
    echo "Install with: pip install openai-whisper"
    echo "Skipping transcription."
fi

# Write audio metadata (model dir is JSON-escaped: it can be any user path)
MODEL_DIR_JSON=$(python3 -c 'import json, sys; print(json.dumps(sys.argv[1] or None))' "$MODEL_DIR")  # null = Whisper default cache
cat > "${OUTPUT_DIR}/audio_metadata.json" <<EOF
{
  "source": "$(basename "$INPUT")",
  "audio_file": "$AUDIO_FILE",
  "whisper_model": "$MODEL",
  "whisper_model_dir": $MODEL_DIR_JSON,
  "silence_file": "$SILENCE_FILE",
  "volume_file": "$VOLUME_FILE",
  "sample_rate": 16000,
  "channels": 1
}
EOF

echo ""
echo "=== Done ==="
echo "Audio:         $AUDIO_FILE"
echo "Transcription: ${OUTPUT_DIR}/audio.json"
echo "Silence:       $SILENCE_FILE"
echo "Volume:        $VOLUME_FILE"
