#!/usr/bin/env python3
"""Verify the pinned factory vendor archive without touching active donor blobs."""

from __future__ import annotations

import hashlib
from pathlib import Path
import sys


ROOT = Path(__file__).resolve().parents[3]
MANIFEST = ROOT / "device/medion/x1030x/proprietary-files-stock.txt"
PROPRIETARY = ROOT / "vendor/medion/x1030x/proprietary"


def main() -> int:
    checked = 0
    errors: list[str] = []
    for line_number, raw in enumerate(MANIFEST.read_text(encoding="utf-8").splitlines(), 1):
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        try:
            mapping, expected = line.rsplit("|", 1)
            _, destination = mapping.split(":", 1)
            path = PROPRIETARY / destination
            actual = hashlib.sha1(path.read_bytes()).hexdigest()
        except (ValueError, OSError) as exc:
            errors.append(f"{MANIFEST}:{line_number}: {exc}")
            continue
        checked += 1
        if actual != expected.lower():
            errors.append(f"{path}: expected {expected.lower()}, got {actual}")

    if errors:
        print("Stock vendor verification failed:")
        print("\n".join(errors))
        return 1
    print(f"Verified {checked} pinned MEDION stock vendor files.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
