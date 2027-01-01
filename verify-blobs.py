#!/usr/bin/env python3
"""Verify selected proprietary files against the recorded donor SHA-256 hashes."""
import hashlib
import json
from pathlib import Path
root = Path(__file__).resolve().parent
provenance = json.loads((root / "blob-provenance.json").read_text())
for path, digest in provenance["files"].items():
    relative = Path(path)
    if relative.is_absolute() or ".." in relative.parts:
        raise SystemExit(f"Invalid blob path: {path}")
    actual = hashlib.sha256((root / "proprietary" / relative).read_bytes()).hexdigest()
    if actual != digest:
        raise SystemExit(f"Hash mismatch: {path}: {actual} != {digest}")
print(f"Verified {len(provenance['files'])} blobs from {provenance['revision']}")
