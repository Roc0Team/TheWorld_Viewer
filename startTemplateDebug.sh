#!/usr/bin/env bash
set -euo pipefail

# Run the project with the Godot template_debug binary.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

project=(--path "${SCRIPT_DIR}/TheWorld")

# Copy all CMake-built native libraries (Debug and Release).
shopt -s nullglob
libraries=("${SCRIPT_DIR}"/../build/x64/*.so)
if (( ${#libraries[@]} > 0 )); then
	cp -f "${libraries[@]}" "${SCRIPT_DIR}/TheWorld/addons/twviewer/native/"
else
	echo "Warning: no .so libraries found in ${SCRIPT_DIR}/../build/x64" >&2
fi
shopt -u nullglob

if [[ -n "${GODOT_BIN:-}" ]]; then
	executable="${GODOT_BIN}"
else
	executable="${SCRIPT_DIR}/../../godot/bin/godot.linuxbsd.template_debug.x86_64"
fi

if [[ ! -x "$executable" ]]; then
	echo "Godot executable not found or not executable: $executable" >&2
	exit 1
fi

proj_params=(--WorldDepthQuads=7 --WorldCacheQuads=2 --StrictToBuildMode)
command=("$executable" "${project[@]}" --verbose "${proj_params[@]}")
echo "Command: ${command[*]}"

set +e
"${command[@]}" > godot_log.txt 2>&1
exit_code=$?
set -e
exit "$exit_code"
