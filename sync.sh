#!/bin/sh
# Symlink AppArmor profiles (mirroring the directory structure) into /etc/apparmor.d.
# Usage: sudo ./sync.sh
#
# Skips this script, all Markdown (*.md) files, the LICENSE file, and any
# file or directory whose name starts with a dot (e.g. .git, .gitignore).

set -eu

src_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
dest_dir="/etc/apparmor.d"
script_name=$(basename "$0")

find "$src_dir" \
    -name '.*' -prune -o \
    -type f \
    ! -name "$script_name" \
    ! -name '*.md' \
    ! -name 'LICENSE' \
    -print | \

while IFS= read -r file; do
    rel=${file#"$src_dir"}
    dest="$dest_dir$rel"

    mkdir -p "$(dirname "$dest")"
    ln -sf "$src_dir$rel" "$dest"

    printf '\r\033[K%s -> %s' "${rel#/}" "$dest"
done
printf '\r\033[K'
