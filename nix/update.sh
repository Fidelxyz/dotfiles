#!/usr/bin/env bash
set -euo pipefail

ONEPASSWORD_AGENT_SOCKET="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"

# Commits are signed through 1Password, which a cask upgrade may have quit.
ensure_onepassword_agent() {
  open -g -a 1Password
  echo "Waiting for 1Password SSH agent..."

  # ssh-add exits 2 when it cannot reach the agent
  if ! SSH_AUTH_SOCK="$ONEPASSWORD_AGENT_SOCKET" timeout 30 bash -c '
    while ssh-add -l >/dev/null 2>&1; [[ $? -eq 2 ]]; do
      sleep 1
    done
  '; then
    echo "1Password SSH agent did not become available." >&2
    exit 1
  fi
}

cd "$(dirname "${BASH_SOURCE[0]}")"

if ! git diff --quiet HEAD -- flake.nix; then
  echo "flake.nix has uncommitted changes. Commit them before updating." >&2
  exit 1
fi

nix flake update
sudo darwin-rebuild switch --flake .

if git diff --quiet HEAD -- flake.lock; then
  echo "flake.lock is unchanged, nothing to commit."
else
  ensure_onepassword_agent
  git commit --only -m "chore(nix): update flake inputs" -- flake.lock
fi
