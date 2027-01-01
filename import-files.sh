#!/usr/bin/env bash
set -euo pipefail
if [[ $# != 2 || ! -d $2 ]]; then echo "usage: $0 lenovo-k5fpr-o81 /path/to/vendor-repo-root" >&2; exit 2; fi
profile=$1
[[ "$profile" == lenovo-k5fpr-o81 ]] || { echo "unsupported donor profile: $profile" >&2; exit 1; }
expected_revision=e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e
actual_revision=$(git -C "$2" rev-parse HEAD)
[[ "$actual_revision" == "$expected_revision" ]] || { echo "donor must be checked out at $expected_revision" >&2; exit 1; }
source_root=$(realpath "$2")
root=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
while IFS='|' read -r entry path digest revision; do
    [[ "$entry" == "$profile" ]] || continue
    [[ "$path" =~ ^vendor/[A-Za-z0-9._/-]+$ && "$path" != *..* ]] || { echo "invalid path: $path" >&2; exit 1; }
    source="$source_root/$path"
    destination="$root/proprietary/lenovo-k5fpr/$path"
    [[ -f "$source" ]] || { echo "missing donor file: $source" >&2; exit 1; }
    actual=$(sha256sum "$source" | cut -d' ' -f1)
    [[ "$actual" == "$digest" ]] || { echo "hash mismatch for pinned $revision file: $path" >&2; exit 1; }
    mkdir -p "$(dirname "$destination")"
    cp -a "$source" "$destination"
done < "$root/proprietary-files.txt"
python3 "$root/verify-blobs.py"
echo "Imported and verified $profile from $source_root"
