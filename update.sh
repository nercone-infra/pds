#!/usr/bin/env bash
# Pulls this repository and the images, then restarts.
set -euo pipefail

cd "$(dirname "$0")"

echo "> Pull"
git pull --ff-only

echo
echo "> Images"
docker compose pull

echo
echo "> Start"
docker compose up -d
