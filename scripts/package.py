#!/usr/bin/env python3
"""Makes the zip of a plugin in dist/ and points .claude-plugin/marketplace.json at its release.

Usage: package.py <plugin> [--tag <release tag>] [<file to add in bin/> ...]
The files added are programs, which are not in git.
"""

import argparse
import hashlib
import json
import pathlib
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
RELEASES = "https://github.com/Vision-Nexus/linewise-plugins/releases/download"

parser = argparse.ArgumentParser()
parser.add_argument("plugin")
parser.add_argument("programs", nargs="*", type=pathlib.Path)
parser.add_argument("--tag")
args = parser.parse_args()

folder = ROOT / "plugins" / args.plugin
version = json.loads((folder / ".claude-plugin/plugin.json").read_text())["version"]
files = {f.relative_to(folder).as_posix(): f for f in folder.rglob("*") if f.is_file() and f.name != ".DS_Store"}
files |= {f"bin/{f.name}": f for f in args.programs}

target = ROOT / "dist" / f"{args.plugin}.zip"
target.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as archive:
    for name, file in sorted(files.items()):
        info = zipfile.ZipInfo(name)  # a fixed date, so that the same files give the same zip
        info.create_system = 3  # Unix, so that the mode below is kept
        info.external_attr = (0o100755 if name.startswith("bin/") else 0o100644) << 16
        info.compress_type = zipfile.ZIP_DEFLATED
        archive.writestr(info, file.read_bytes())

catalog = ROOT / ".claude-plugin/marketplace.json"
marketplace = json.loads(catalog.read_text())
entry = next(p for p in marketplace["plugins"] if p["name"] == args.plugin)
entry["source"] = {
    "source": "archive",
    "url": f"{RELEASES}/{args.tag or f'{args.plugin}-v{version}'}/{target.name}",
    "sha256": hashlib.sha256(target.read_bytes()).hexdigest(),
}
catalog.write_text(json.dumps(marketplace, indent=2) + "\n")
print(target.relative_to(ROOT), entry["source"]["sha256"])
