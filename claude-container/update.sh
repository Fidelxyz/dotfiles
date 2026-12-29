#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

docker build --pull --no-cache --tag claude-code .

# OpenCode refreshes its model list when the modification time of the executable changes.
touch claude

docker run --rm --pull=never claude-code --version
