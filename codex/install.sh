#!/bin/sh
# Installs or updates the LineWise plugins for Codex on macOS. It needs Codex, not Git.
# Codex installs plugins only from a Git repository or a folder, so this puts the folder in place.
set -eu

url=https://github.com/Vision-Nexus/linewise-plugins/releases/download/codex-v0.1.1-rc.1/linewise-codex.zip
sha256=17faa9ba53679ed3ed77a141f28c23f4b4b03c74de8b3f5ef627231328384f60
mcp=https://mcp.eng.linewise.io/mcp
folder=$HOME/.linewise/codex-plugins

stop() { echo "$1" >&2; exit 1; }
[ "$(uname -s)" = Darwin ] || stop "This script is for macOS. On Windows use install.ps1. Other systems are not supported yet."
codex=$(command -v codex) || codex=/Applications/Codex.app/Contents/Resources/codex-cli/bin/codex  # the desktop app's own
[ -x "$codex" ] || stop "Codex was not found. Install the Codex CLI or the Codex app first."

new=$(mktemp -d)
trap 'rm -rf "$new"' EXIT
curl -fsSL -o "$new/plugins.zip" "$url"
echo "$sha256  $new/plugins.zip" | shasum -a 256 -c - >/dev/null 2>&1 || stop "The download does not match its checksum. Nothing was installed."
mkdir "$new/plugins"
unzip -q "$new/plugins.zip" -d "$new/plugins"

mkdir -p "$(dirname "$folder")"
rm -rf "$folder"
mv "$new/plugins" "$folder"
"$codex" plugin marketplace add "$folder"
if "$codex" mcp list | grep -qF "$mcp" && ! "$codex" plugin list | grep -q '^engineering-data@linewise-plugins .*installed'; then
    echo "Codex already has LineWise's tools from your own setting, which stays in use."
else
    "$codex" plugin add engineering-data@linewise-plugins
fi
"$codex" plugin add ed-session@linewise-plugins

echo
echo "Installed. Now do these steps yourself:"
echo "1. Run: \"$codex\" mcp login linewise   (skip this if you already use the tools)"
echo "2. Open Codex again, type /hooks, and trust the hooks of ed-session. Do this after every update too."
echo "3. Read https://github.com/Vision-Nexus/linewise-plugins#what-is-uploaded and, if you agree, type: \$ed-session on"
