#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

ensure_dir() { mkdir -p "$1"; }
today() { date +%F; }
timestamp() { date +%Y%m%d-%H%M%S; }
default_state() { printf 'tentative\n'; }

slugify() {
  printf '%s' "$1" | tr '[:upper:]' '[:lower:]' \
    | sed 's/[^a-z0-9]/-/g; s/-\{2,\}/-/g; s/^-//; s/-$//'
}

source_id_for() { printf 'src-%s-%s\n' "$2" "$(slugify "$1")"; }

captured_at_iso() {
  python3 -c 'from datetime import datetime; print(datetime.now().astimezone().isoformat(timespec="seconds"))'
}

# Escape a value for use inside a double-quoted YAML scalar.
yaml_quote() {
  python3 -c 'import sys; v=sys.argv[1]; print(v.replace("\\","\\\\").replace("\"","\\\"").replace("\n"," "))' "$1"
}

validate_date() {
  if [[ ! "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] \
    || ! python3 -c 'import sys,datetime; datetime.date.fromisoformat(sys.argv[1])' "$1" 2>/dev/null; then
    echo "Date must be a real YYYY-MM-DD date: $1" >&2; exit 1
  fi
}

validate_client_key() {
  [[ "$1" =~ ^[A-Za-z0-9-]+$ ]] || { echo "ClientKey must use letters, numbers, and hyphens only: $1" >&2; exit 1; }
}

validate_domain() {
  [[ "$1" == core || "$1" =~ ^client/[A-Za-z0-9-]+$ ]] || { echo "Unsupported domain: $1" >&2; exit 1; }
}

client_key_from_domain() {
  if [[ "$1" =~ ^client/([A-Za-z0-9-]+)$ ]]; then
    printf '%s\n' "${BASH_REMATCH[1]}"
  else
    echo "Domain is not client-scoped: $1" >&2; exit 1
  fi
}

relative_path() {
  python3 -c 'import os,sys; print(os.path.relpath(sys.argv[2], sys.argv[1]))' "$ROOT" "$1"
}

write_if_missing() {
  local path="$1"
  [[ -e "$path" ]] && return 0
  cat > "$path"
}
