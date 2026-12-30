---
description: Show what is uploaded and what is left
disable-model-invocation: true
allowed-tools: Bash("${CLAUDE_PLUGIN_ROOT}/bin/ed-session.exe" status)
---

!`"${CLAUDE_PLUGIN_ROOT}/bin/ed-session.exe" status`

Show the user the text above unchanged, and do nothing else.
