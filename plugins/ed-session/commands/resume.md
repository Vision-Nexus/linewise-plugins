---
description: Upload conversations again after a pause
disable-model-invocation: true
allowed-tools: Bash("${CLAUDE_PLUGIN_ROOT}/bin/ed-session.exe" resume)
---

!`"${CLAUDE_PLUGIN_ROOT}/bin/ed-session.exe" resume`

Show the user the text above unchanged, and do nothing else.
