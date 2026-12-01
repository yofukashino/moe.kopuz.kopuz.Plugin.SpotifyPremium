#!/usr/bin/env bash

set -euo pipefail

REPO_URL="https://github.com/FormalSnake/kopuz-plugin-spotify.git"

CUR_DIR="$PWD"

COMMIT=$(yq -r '.modules[-1].sources[0].commit' "$CUR_DIR/moe.kopuz.kopuz.Plugin.SpotifyPremium.yml")

WORKDIR="$(mktemp -d -t kopuz-flatpak-XXXXXX)"

cd "$WORKDIR"

git clone $REPO_URL kopuz-plugin
git -C kopuz-plugin checkout "$COMMIT"

REPO_DIR="$WORKDIR/kopuz-plugin"

python -m venv venv

source ./venv/bin/activate

pip install flatpak-cargo-generator

flatpak-cargo-generator "$REPO_DIR/Cargo.lock" -o "cargo-sources.json"


cp "cargo-sources.json" "$CUR_DIR/cargo-sources.json"

