#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "usage: $0 <level>" >&2
    exit 1
fi

LEVEL="$1"

if ! [[ "$LEVEL" =~ ^+$ ]]; then
    echo "error: level must be a number, got '$LEVEL'" >&2
    exit 1
fi

exec ssh "bandit${LEVEL}@bandit.labs.overthewire.org" -p 2220
