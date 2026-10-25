#!/bin/bash

set -e
set -u
set -o pipefail

case ${1:-} in
  build)
    docker build -t clanker-jail .
    ;;
  run)
    docker run -it --rm \
      -v "${2:?usage: $0 run <path>}:/home/clanker/workspace:z" \
      -e "DEEPSEEK_API_KEY=$DEEPSEEK_API_KEY" \
      clanker-jail
    ;;
  *)
    echo "Usage: $0.sh [build|run]"
    exit 1
    ;;
esac
