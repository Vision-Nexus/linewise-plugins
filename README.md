# LineWise plugins

Plugins for experts who work with LineWise's engineering-data tools in Claude Code.

| Plugin | What it does | Works on |
| --- | --- | --- |
| Session upload (`ed-session`) | Uploads the conversations that use LineWise's tools, after you agree | Claude Code on Windows and macOS |

> **Trial version.** LineWise's production service does not take uploads yet. Install this only if LineWise asked you to try it.

## Install

Say this to Claude Code:

> Please install the LineWise session upload plugin. Follow the instructions at https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/INSTALL.md

Then do these two steps yourself:

1. Close Claude Code and open it again.
2. Read [what is uploaded](#what-is-uploaded). If you agree, type `/ed-session:on`.

<details>
<summary>Install it by hand instead</summary>

You need Claude Code 2.1.292 or later (`claude --version`). Run one line in a terminal.

Windows:

```text
claude plugin install ed-session-windows --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
```

macOS:

```text
claude plugin install ed-session-mac --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
```

</details>

## What is uploaded

**Nothing is uploaded until you type `/ed-session:on`.** You do this once for each computer.

- **Which conversations:** only those that use LineWise's engineering-data tools. Each is uploaded whole, from its start, again after every turn.
- **What is in them:** your messages, the answers, and what the AI read from your files and commands. **Nothing is removed, so a conversation may hold secrets or customer data.**
- **Who can read them:** LineWise's named annotators and administrators.
- **Why:** to see where an AI first goes wrong on an engineering task.

## Commands

Type these in Claude Code.

| Command | What it does |
| --- | --- |
| `/ed-session:on` | You agree to uploads |
| `/ed-session:status` | Shows what is uploaded, what is left, and why the last attempt failed |
| `/ed-session:pause` | Stops uploads in every conversation. What is written until you resume is skipped |
| `/ed-session:resume` | Uploads again |
| `/ed-session:withdraw` | Uploads no more of this conversation and asks LineWise to delete what was uploaded |

**Pausing is not a guarantee for one conversation.** Claude Code may repeat earlier text later, for example in a summary. To keep something private for sure, pause, say it, end that conversation, and resume in a new one.

An upload that fails never stops your work. It is tried again after the next turn.

## Update

Windows:

```text
claude plugin marketplace update linewise-plugins
claude plugin update ed-session-windows@linewise-plugins
```

macOS:

```text
claude plugin marketplace update linewise-plugins
claude plugin update ed-session-mac@linewise-plugins
```

Then open Claude Code again.

## Uninstall

Use `ed-session-mac` on macOS:

```text
claude plugin uninstall ed-session-windows@linewise-plugins
```

To remove its settings too, delete the folder `.ed-session` in your home folder. This does not delete what was uploaded; use `/ed-session:withdraw` for that first.

## If the program is blocked

The program is not signed yet, so Windows, macOS or your company's security software may block it. Do not turn off any protection. Tell your LineWise contact what the message says.

## Rights

Copyright LineWise. All rights reserved. The open-source packages in the program keep their own licenses, listed in [THIRD-PARTY-NOTICES.txt](plugins/ed-session/THIRD-PARTY-NOTICES.txt).
