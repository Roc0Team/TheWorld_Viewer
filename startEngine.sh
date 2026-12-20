#!/usr/bin/env bash
set -euo pipefail

# Run the standard Godot editor binary without loading the project.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

exec "${SCRIPT_DIR}/startEditor.sh" noedit noproject
