#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

./run.sh --setup --dev

# Seed both kept paths in case the old project has neither.
mkdir -p data
if [[ ! -e .env && ! -L .env ]]; then
  umask 077
  set -o noclobber
  cat .env.example > .env
fi
