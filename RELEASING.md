# Releasing a plugin

This repository holds the text files of each plugin and the list Claude Code installs from. The programs are in the GitHub releases, not in git. Source code stays in LineWise's own repositories.

Anyone who installs a plugin runs its program, so every change to this repository needs a review.

## Rules

- One folder in `plugins/` for each plugin. A plugin that uploads anything is always its own plugin, never part of another.
- Everything here is public. No secrets, internal documents, source code or conversations.
- `.claude-plugin/marketplace.json` names each package by the address of its release file and its SHA-256. Claude Code refuses a file that does not match.
- Never replace the file of a release. Make a new version.

## Steps for `ed-session`

1. Take the Windows program from the build of a merged commit, and build the macOS program for Apple silicon and Intel from the same commit.
2. Raise `version` in `plugins/ed-session/.claude-plugin/plugin.json`. Users get an update only when it changes.
3. Make one zip for each system: the files of `plugins/ed-session/` and the program as `bin/ed-session.exe`. On macOS it must stay executable.
4. Create the release `ed-session-v<version>` with `ed-session-windows.zip` and `ed-session-mac.zip`.
5. Put the new addresses and SHA-256 values in `marketplace.json`, and run `claude plugin validate --strict .`.
6. Install from the public address on each system before telling anyone.
