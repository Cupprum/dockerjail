#!/bin/bash

set -e
set -u
set -o pipefail

case ${1:-} in
  build)
    docker build -t clanker-jail $(dirname -- "$0")
    ;;
  run)
    docker run -it --rm \
      -v "${2:?usage: $0 run <path>}:/home/clanker/workspace:z" \
      -v "/home/x42/.ssh:/root/.ssh:z" \
      -v "opencode-config:/root/.local/share/opencode" \
      -v "claude-config:/root/.claude" \
      -v "bash-history:/root/.bash_history" \
      -e "DEEPSEEK_API_KEY=$DEEPSEEK_API_KEY" \
      clanker-jail
    ;;
  *)
    echo "Usage: $0 [build|run]"
    exit 1
    ;;
esac
