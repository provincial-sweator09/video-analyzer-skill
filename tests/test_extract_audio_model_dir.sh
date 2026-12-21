#!/usr/bin/env bash
# Test: extract-audio.sh passes --model_dir from the 4th argument or $WHISPER_MODEL_DIR,
# and passes nothing when neither is set. A stub `whisper` on PATH records its arguments.
#
# Override the script under test with EXTRACT_AUDIO=/path/to/extract-audio.sh.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCRIPT="${EXTRACT_AUDIO:-$REPO_DIR/scripts/extract-audio.sh}"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

fail() { echo "  $*" >&2; exit 1; }

# Synthetic 2 s video with a sine-tone audio track.
ffmpeg -nostdin -loglevel error -f lavfi -i "color=c=blue:s=160x120:r=10:d=2" \
    -f lavfi -i "sine=frequency=440:duration=2" -shortest -pix_fmt yuv420p "$WORK/tone.mp4"

# Stub whisper: record arguments, one per line.
mkdir -p "$WORK/bin"
cat > "$WORK/bin/whisper" <<STUB
#!/usr/bin/env bash
printf '%s\n' "\$@" > "\$WHISPER_ARGS_LOG"
STUB
chmod +x "$WORK/bin/whisper"

run() {  # run <case-name> [env assignments...] -- [extra script args...]
    local name="$1"; shift
    local envs=()
    while [[ "$1" != "--" ]]; do envs+=("$1"); shift; done
    shift
    # HOME=$WORK: on Git Bash the script prepends $HOME/bin to PATH, which is then the stub dir.
    env -u WHISPER_MODEL_DIR ${envs[@]+"${envs[@]}"} HOME="$WORK" PATH="$WORK/bin:$PATH" WHISPER_ARGS_LOG="$WORK/$name.args" \
        bash "$SCRIPT" "$WORK/tone.mp4" "$WORK/out-$name" tiny "$@" > "$WORK/$name.log" 2>&1 \
        || fail "$name: extract-audio.sh exited non-zero"$'\n'"$(tail -5 "$WORK/$name.log")"
    [[ -f "$WORK/$name.args" ]] || fail "$name: whisper was not called"
}

# 1. Neither set: no --model_dir.
run none --
if grep -Fqx -- "--model_dir" "$WORK/none.args"; then fail "none: --model_dir passed although nothing was set"; fi
python3 -c 'import json, sys; sys.exit(json.load(open(sys.argv[1]))["whisper_model_dir"] is not None)' "$WORK/out-none/audio_metadata.json" \
    || fail "none: audio_metadata.json should record whisper_model_dir as null"

# 2. Env var set: --model_dir <env dir>, directory created.
run env "WHISPER_MODEL_DIR=$WORK/models-env" --
grep -F -A1 -x -- "--model_dir" "$WORK/env.args" | tail -1 | grep -Fqx -- "$WORK/models-env" \
    || fail "env: expected --model_dir $WORK/models-env"
[[ -d "$WORK/models-env" ]] || fail "env: model dir was not created"

# 3. Argument overrides env var.
run arg "WHISPER_MODEL_DIR=$WORK/models-env" -- "$WORK/models-arg"
grep -F -A1 -x -- "--model_dir" "$WORK/arg.args" | tail -1 | grep -Fqx -- "$WORK/models-arg" \
    || fail "arg: expected --model_dir $WORK/models-arg (argument should override env)"
python3 -c 'import json, sys; sys.exit(json.load(open(sys.argv[1]))["whisper_model_dir"] != sys.argv[2])' "$WORK/out-arg/audio_metadata.json" "$WORK/models-arg" \
    || fail "arg: audio_metadata.json missing, invalid, or not recording the model dir"
