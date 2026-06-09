#!/bin/bash
set -euo pipefail

JAVA17_HOME="${HOME}/.local/share/java17"
export JAVA_HOME="$JAVA17_HOME"
export PATH="$JAVA17_HOME/bin:$PATH"

WORKSPACE_ROOT="$(find /workspaces -maxdepth 1 -mindepth 1 -type d 2>/dev/null | head -1)"
cd "${WORKSPACE_ROOT:-/workspaces/kotlin-ranges-union}"
chmod +x gradlew
./gradlew dependencies --no-daemon
