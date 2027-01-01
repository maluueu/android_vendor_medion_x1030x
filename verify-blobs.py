#!/usr/bin/env python3
"""Verify the complete selected Lenovo graphics profile without modifying blobs."""
import hashlib
from pathlib import Path

ROOT = Path(__file__).resolve().parent
PROFILE = "lenovo-k5fpr-o81"
REVISION = "e499d187cb2a5c15f99c16551b5f8f2bc6ad9c1e"
entries = []
for line in (ROOT / "proprietary-files.txt").read_text().splitlines():
    if not line or line.startswith("#"):
        continue
    profile, path, digest, revision = line.split("|")
    if profile != PROFILE:
        continue
    relative = Path(path)
    if relative.is_absolute() or ".." in relative.parts or relative.parts[0] != "vendor":
        raise SystemExit(f"Invalid donor path: {path}")
    if revision != REVISION:
        raise SystemExit(f"Unexpected donor revision: {revision}")
    blob = ROOT / "proprietary" / "lenovo-k5fpr" / relative
    actual = hashlib.sha256(blob.read_bytes()).hexdigest()
    if actual != digest:
        raise SystemExit(f"Hash mismatch: {path}: {actual} != {digest}")
    entries.append(path)
if len(entries) != 40 or len(set(entries)) != 40:
    raise SystemExit(f"Expected 40 unique pinned donor files, found {len(entries)}")
print(f"Verified {len(entries)} {PROFILE} files at {REVISION}")
