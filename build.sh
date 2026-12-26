#!/usr/bin/env bash
# Builds dist/transcription-fake-microphone, for this kind of computer. Only needs Docker.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [ ! -d local-dev/proto ]; then
  echo "There are no protos. Run: git submodule update --init" >&2
  exit 1
fi

docker build --target binary --output dist .
echo "Built dist/transcription-fake-microphone"
