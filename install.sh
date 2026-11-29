#!/bin/bash
# Builds the extension and installs it into this user's LibreOffice (Linux and macOS).
# LibreOffice must be closed. On Windows, install the .oxt through the Extension Manager.
set -euo pipefail
cd "$(dirname "$0")"

if pgrep -x soffice.bin >/dev/null 2>&1 || pgrep -x soffice >/dev/null 2>&1; then
    echo "Close LibreOffice and run this again." >&2
    exit 1
fi

UNOPKG=$(command -v unopkg || true)
[ -z "$UNOPKG" ] && [ -x /Applications/LibreOffice.app/Contents/MacOS/unopkg ] && UNOPKG=/Applications/LibreOffice.app/Contents/MacOS/unopkg
[ -z "$UNOPKG" ] && { echo "unopkg not found. Install LibreOffice." >&2; exit 1; }

python3 build.py
"$UNOPKG" remove io.github.daidojikaneda.calcprintpanel >/dev/null 2>&1 || true
"$UNOPKG" remove local.painelimpressao.calc >/dev/null 2>&1 || true   # original extension: its buttons would show twice
"$UNOPKG" add dist/CalcPrintPanel.oxt
echo "Installed. Open Calc."
