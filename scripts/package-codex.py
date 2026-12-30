#!/usr/bin/env python3
"""Makes dist/linewise-codex.zip, the folder Codex installs from, and points the install scripts at its release.

Usage: package-codex.py <release tag> <path/to/ed-session.exe> <path/to/ed-session-mac>
"""

import hashlib
import pathlib
import re
import sys
import zipfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
RELEASES = "https://github.com/Vision-Nexus/linewise-plugins/releases/download"
BIN = "plugins/ed-session/bin/"

tag, *programs = sys.argv[1:]
if sorted(pathlib.Path(p).name for p in programs) != ["ed-session-mac", "ed-session.exe"]:
    sys.exit(__doc__)
folder = ROOT / "codex/marketplace"
files = {f.relative_to(folder).as_posix(): f for f in folder.rglob("*") if f.is_file() and f.name != ".DS_Store"}
files |= {BIN + pathlib.Path(p).name: pathlib.Path(p) for p in programs}
files["plugins/ed-session/THIRD-PARTY-NOTICES.txt"] = ROOT / "plugins/ed-session/THIRD-PARTY-NOTICES.txt"

target = ROOT / "dist/linewise-codex.zip"
target.parent.mkdir(exist_ok=True)
with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as archive:
    for name, file in sorted(files.items()):
        info = zipfile.ZipInfo(name)  # a fixed date, so that the same files give the same zip
        info.create_system = 3  # Unix, so that the mode below is kept
        info.external_attr = (0o100755 if name.startswith(BIN) else 0o100644) << 16
        info.compress_type = zipfile.ZIP_DEFLATED
        archive.writestr(info, file.read_bytes())

digest = hashlib.sha256(target.read_bytes()).hexdigest()
for script in (ROOT / "codex/install.sh", ROOT / "codex/install.ps1"):
    text = script.read_text()
    text, urls = re.subn(r"https://\S+/linewise-codex\.zip", f"{RELEASES}/{tag}/{target.name}", text)
    text, sums = re.subn(r"\b[0-9a-f]{64}\b", digest, text)
    assert (urls, sums) == (1, 1), script
    script.write_text(text)
print(target.relative_to(ROOT), digest)
