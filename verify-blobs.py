#!/usr/bin/env python3
"""Verify the SHA-1 pins in the proprietary-files manifest."""
import hashlib
from pathlib import Path

root = Path(__file__).resolve().parent
manifest = root.parents[2] / "device/medion/x1030x/proprietary-files.txt"
manifest_count = 0
errors = []

for line_number, raw in enumerate(manifest.read_text(encoding="utf-8").splitlines(), 1):
    line = raw.strip()
    if not line or line.startswith("#"):
        continue
    try:
        spec, expected = line.rsplit("|", 1)
        if spec.startswith("-"):
            spec = spec[1:]
        _, target = spec.split(":", 1) if ":" in spec else (spec, spec)
        relative = Path(target)
        if relative.is_absolute() or ".." in relative.parts:
            raise ValueError(f"invalid target path: {target}")
        actual = hashlib.sha1((root / "proprietary" / relative).read_bytes()).hexdigest()
    except (ValueError, OSError) as exc:
        errors.append(f"{manifest}:{line_number}: {exc}")
        continue
    manifest_count += 1
    if actual != expected.lower():
        errors.append(f"{relative}: expected SHA-1 {expected.lower()}, got {actual}")

if errors:
    raise SystemExit("Blob verification failed:\n" + "\n".join(errors))

print(f"Verified {manifest_count} proprietary SHA-1 pins")
