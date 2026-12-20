#!/usr/bin/env bash
set -euo pipefail

# Run the project using the standard Godot editor binary.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

exec "${SCRIPT_DIR}/startEditor.sh" noedit
