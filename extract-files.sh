#!/usr/bin/env bash
set -euo pipefail
if [[ $# != 1 || ! -f $1 ]]; then echo "usage: $0 /path/to/stock-system.ext4" >&2; exit 2; fi
image=$(realpath "$1")
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
while IFS='|' read -r profile path digest revision; do
    [[ -z "$profile" || "$profile" == \#* ]] && continue
    [[ "$profile" == stock ]] || continue
    [[ "$path" =~ ^vendor/[A-Za-z0-9._/-]+$ && "$path" != *..* ]] || { echo "invalid path: $path" >&2; exit 1; }
    destination="$root/proprietary/$path"
    mkdir -p "$(dirname "$destination")"
    if [[ "$digest" == link:* ]]; then
        target=${digest#link:}
        [[ "$target" == /system/vendor/* ]] || { echo "invalid symlink target: $target" >&2; exit 1; }
        ln -sfn "$target" "$destination"
    else
        debugfs -R "dump /$path $destination" "$image" >/dev/null 2>&1
        actual=$(sha256sum "$destination" | cut -d' ' -f1)
        [[ "$actual" == "$digest" ]] || { echo "hash mismatch: $path" >&2; exit 1; }
    fi
done < "$root/proprietary-files.txt"
echo "Verified stock files from $image"
