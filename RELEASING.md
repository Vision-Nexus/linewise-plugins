# Releasing a plugin

This repository holds the text files of each plugin and the list Claude Code installs from. The programs are in the GitHub releases, not in git. Their source code stays in LineWise's own repositories.

Anyone who installs a plugin runs its program, so every change to this repository needs a review.

## Rules

- One folder in `plugins/` for each plugin, and one package that works on every system it supports.
- A plugin that uploads anything stays a plugin of its own. It may depend on others, but no other plugin depends on it.
- Everything here is public. No secrets, internal documents, source code or conversations.
- `.claude-plugin/marketplace.json` names each package by the address of its release file and its SHA-256. Claude Code refuses a file that does not match.
- Never replace the file of a release. Make a new version.

## Steps

1. Change the plugin and raise `version` in its `.claude-plugin/plugin.json`. Users get an update only when it changes.
2. Make the package. For `ed-session`, take the Windows program from the build of a merged commit and build the macOS program for Apple silicon and Intel from the same commit. Their names must be `ed-session.exe` and `ed-session-mac`.

   ```text
   python3 scripts/package.py engineering-data
   python3 scripts/package.py ed-session path/to/ed-session.exe path/to/ed-session-mac
   ```

   This also puts the address and the SHA-256 in `marketplace.json`.
3. Push a branch, and create the release `<plugin>-v<version>` with the zip from `dist/`.
4. Open a pull request. The workflow `install.yml` installs the plugins from the public address on clean Windows computers, with and without Git, and on macOS. Merge only when it passes: experts get what `main` says.

## Codex

Codex installs plugins only from a Git repository or a folder, so its package is a folder with both plugins: the text files in `codex/marketplace/` and the programs. `codex/install.ps1` and `codex/install.sh` download it and call Codex.

1. Raise `version` in the `.codex-plugin/plugin.json` of the plugin that changed.
2. Run `python3 scripts/package-codex.py codex-v<version> path/to/ed-session.exe path/to/ed-session-mac`. It also puts the address and the SHA-256 in both scripts.
3. Create the release `codex-v<version>` with `dist/linewise-codex.zip`, and go on with step 4 above.

The workflow runs the installed hook commands itself. Codex runs them only after a person has trusted them, so try `/hooks` and a real conversation by hand before a release for experts.

## How `ed-session` picks its program

Hooks start `bin/ed-session` without a shell. Windows adds `.exe` to the name and gets the Windows program. macOS runs the small script of that name, which starts `ed-session-mac`. In Git Bash the script starts the Windows program. The commands call `ed-session` by name, because Claude Code puts `bin/` on the `PATH`; they run in PowerShell on Windows without Git Bash, so each one allows both shells. Codex has a command for each system in `hooks.json`.
