---
description: Stop uploading conversations; what is written until resume is skipped
disable-model-invocation: true
allowed-tools: Bash("${CLAUDE_PLUGIN_ROOT}/bin/ed-session.exe" pause)
---

!`"${CLAUDE_PLUGIN_ROOT}/bin/ed-session.exe" pause`

Show the user the text above unchanged, and do nothing else.
