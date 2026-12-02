#!/usr/bin/env python3
from pathlib import Path
import shutil
import sys

source = Path(sys.argv[1]).expanduser() if len(sys.argv) > 1 else Path.home() / "Downloads/photo-export"
destination = Path(sys.argv[2]).expanduser() if len(sys.argv) > 2 else Path.home() / "Downloads/images"

extensions = {
    ".jpg", ".jpeg", ".png", ".webp", ".bmp",
    ".tif", ".tiff", ".avif", ".heic", ".svg",
}

if not source.is_dir():
    sys.exit(f"Source folder not found: {source}")

destination.mkdir(parents=True, exist_ok=True)
copied = 0

for file in source.rglob("*"):
    if not file.is_file() or file.suffix.lower() not in extensions:
        continue

    target = destination / file.name
    number = 1
    while target.exists():
        target = destination / f"{file.stem}-{number}{file.suffix}"
        number += 1

    shutil.move(file, target)
    copied += 1

print(f"Moved {copied} image(s) to {destination}")
