#!/bin/bash
set -euo pipefail

# note: as a workshop participant using this script is not required, a prebuilt image is downloaded.
# this script builds the dev container image locally. it must be executed in a WSL terminal.
# the image name and tag are taken from the "image" field in devcontainer.json.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

IMAGE="$(sed -n 's/^[[:space:]]*"image":[[:space:]]*"\([^"]*\)".*/\1/p' "$SCRIPT_DIR/devcontainer.json")"
if [[ -z "$IMAGE" ]]; then
  echo "error: could not find \"image\" in devcontainer.json" >&2
  exit 1
fi

echo "Building $IMAGE"
docker build -t "$IMAGE" "$SCRIPT_DIR"

echo
echo "Built $IMAGE. To publish it, run:"
echo "  docker push $IMAGE"
