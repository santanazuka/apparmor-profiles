#!/bin/sh
# Symlink AppArmor profiles (mirroring dir structure) into /etc/apparmor.d
# Usage: sudo ./sync.sh (defaults: script directory, /etc/apparmor.d)

SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
DEST="/etc/apparmor.d"
S_NAME=$(basename "$0")

# Symlink every profile file, creating any missing nested dirs first
find "$SRC" -type f ! -name "$S_NAME" ! -name "README.md" ! -name "check.sh" ! -name ".gitignore" | while IFS= read -r f; do
    rel=${f#"$SRC"}
    mkdir -p "$(dirname "$DEST$rel")"
    ln -sf "$SRC$rel" "$DEST$rel"
done


