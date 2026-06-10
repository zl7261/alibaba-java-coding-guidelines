#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="alibaba-java-coding-guidelines"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
  cat <<'USAGE'
Install Alibaba Java Coding Guidelines skill.

Usage:
  ./install.sh [--only agents|codex]

Options:
  --only agents   Install only to ~/.agents/skills
  --only codex    Install only to ~/.codex/skills
  -h, --help      Show this help
USAGE
}

TARGET="all"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --only)
      TARGET="${2:-}"
      if [[ "$TARGET" != "agents" && "$TARGET" != "codex" ]]; then
        echo "error: --only must be 'agents' or 'codex'" >&2
        exit 1
      fi
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "error: unknown argument '$1'" >&2
      usage >&2
      exit 1
      ;;
  esac
done

install_to() {
  local root="$1"
  local dest="$root/$SKILL_NAME"

  mkdir -p "$root"
  rm -rf "$dest"
  mkdir -p "$dest"

  cp "$SCRIPT_DIR/SKILL.md" "$dest/SKILL.md"
  cp -R "$SCRIPT_DIR/agents" "$dest/agents"
  cp -R "$SCRIPT_DIR/references" "$dest/references"

  echo "installed: $dest"
}

if [[ "$TARGET" == "all" || "$TARGET" == "agents" ]]; then
  install_to "$HOME/.agents/skills"
fi

if [[ "$TARGET" == "all" || "$TARGET" == "codex" ]]; then
  install_to "$HOME/.codex/skills"
fi
