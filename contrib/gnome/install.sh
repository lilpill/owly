#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <path-to-built-owly>" >&2
    exit 2
fi

source_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
application_dir="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
program_dir="$HOME/.local/libexec/owly-tray"
launcher="$HOME/.local/bin/owly-tray"

if [ -e "$launcher" ] || [ -L "$launcher" ]; then
    if [ ! -L "$launcher" ] || [ "$(readlink "$launcher")" != "$program_dir/owly-tray" ]; then
        echo "$launcher already exists and does not belong to this install." >&2
        exit 1
    fi
fi

if ! "$1" receive --help | grep -q -- '--json'; then
    echo "Build owly-cli from this checkout before installing the tray app." >&2
    exit 1
fi

install -Dm755 "$1" "$program_dir/owly"
install -Dm755 "$source_dir/owly-tray" "$program_dir/owly-tray"
install -d "$(dirname -- "$launcher")"
ln -sfn "$program_dir/owly-tray" "$launcher"
install -d "$application_dir"
python3 - "$source_dir" "$application_dir" "$launcher" <<'PY'
import sys
from pathlib import Path

source, destination, launcher = map(Path, sys.argv[1:])
entry = "io.github.t4t5.Owly.Tray.desktop"
# Escape both the Exec argument and the desktop entry's string value.
argument = "".join("\\" + char if char in '\\"$`' else char for char in str(launcher))
argument = argument.replace("\\", "\\\\").replace("%", "%%")
text = (source / entry).read_text()
(destination / entry).write_text(text.replace("Exec=owly-tray", f'Exec="{argument}"'))
PY
