#!/usr/bin/env bash
set -euo pipefail

archive_name=${1:-}
if [[ ! "$archive_name" =~ ^resume-[0-9a-f]{40}-[0-9]+-[0-9]+\.tar\.gz$ ]]; then
  echo 'Expected a deployment archive name.' >&2
  exit 1
fi

archive="$HOME/$archive_name"
deploy_dir="$HOME/resume-deploy"
mkdir -p "$deploy_dir/releases"
release_dir=$(mktemp -d "$deploy_dir/releases/release.XXXXXXXX")

trap 'rm -f -- "$archive"' EXIT
tar -xzf "$archive" -C "$release_dir"
test -s "$release_dir/build/web/index.html"
test -s "$release_dir/build/web/main.dart.js"

if ! docker network inspect resume_network >/dev/null 2>&1; then
  docker network create resume_network
fi

docker compose \
  --project-name resume \
  --project-directory "$release_dir" \
  up -d --build --wait --wait-timeout 60

previous_release=$(readlink "$deploy_dir/current" || true)
ln -sfnT "$release_dir" "$deploy_dir/current"
if [[ "$previous_release" == "$deploy_dir"/releases/release.* ]]; then
  rm -rf -- "$previous_release"
fi
