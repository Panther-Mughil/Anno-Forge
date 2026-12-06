#!/usr/bin/env python3
"""Build the release zip for Land of Harvests.

    python3 -I package_mod.py --version 0.1.0-beta.1

The zip layout is one folder named after the mod, with modinfo.json at its
root and every component folder beside it. The release version is written into
the root modinfo.json inside the zip only. The source tree keeps its own
version so the gates and the live mod are untouched.

The banner is copied in as `Land of Harvests/banner.png`.
"""

from __future__ import annotations

import argparse
import json
import sys
import zipfile
from pathlib import Path

PROJECT = Path(__file__).resolve().parent
DIST = PROJECT / "dist"
PACKAGE_NAME = "Land of Harvests"
MOD_ID = "land_of_harvests"
BANNER = PROJECT / "banner.png"
SKIP = {"dist", ".git", ".vscode", "__pycache__"}


def build(version: str | None, banner: Path) -> Path:
    DIST.mkdir(parents=True, exist_ok=True)
    out = DIST / f"{MOD_ID}-{version or 'current'}.zip"
    out.unlink(missing_ok=True)

    manifest = json.loads((PROJECT / "modinfo.json").read_text(encoding="utf-8"))
    if version:
        manifest["Version"] = version
    manifest_text = json.dumps(manifest, indent=2, ensure_ascii=False) + "\n"

    folders = sorted(
        p for p in PROJECT.iterdir() if p.is_dir() and p.name not in SKIP
    )
    with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED, compresslevel=9) as zf:
        zf.writestr(f"{PACKAGE_NAME}/modinfo.json", manifest_text)
        for folder in folders:
            for f in sorted(folder.rglob("*")):
                if f.is_file() and "__pycache__" not in f.parts:
                    zf.write(f, f"{PACKAGE_NAME}/{f.relative_to(PROJECT).as_posix()}")
        if banner.is_file():
            zf.write(banner, f"{PACKAGE_NAME}/banner.png")
        else:
            print(f"warning: no banner at {banner}", file=sys.stderr)
    return out


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--version", default="0.1.0-beta.1")
    p.add_argument("--banner", default=str(BANNER))
    args = p.parse_args(argv)
    out = build(args.version, Path(args.banner))
    print(out)
    print(f"{out.stat().st_size} bytes")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
