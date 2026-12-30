# LineWise plugins

Plugins for experts who work with LineWise's engineering-data tools in Claude Code or Codex.

| Plugin | What it does |
| --- | --- |
| `engineering-data` | Connects Claude Code or Codex to LineWise's engineering-data tools |
| `ed-session` | Session upload: uploads the conversations that use these tools, after you agree. It brings `engineering-data` with it |

They work in Claude Code and Codex, on Windows and macOS. You do not need Git.

> **Trial version.** Install this only if LineWise asked you to try it.

## Install

Say this to Claude Code or Codex:

> Please install the LineWise plugins. Follow the instructions at https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/INSTALL.md

Then do the steps for your program yourself.

**Claude Code**

1. Close Claude Code and open it again.
2. Type `/mcp`, choose `linewise`, and sign in with your LineWise account. Skip this if you already use the tools.
3. Read [what is uploaded](#what-is-uploaded). If you agree, type `/ed-session:on`.

**Codex**

1. Run `codex mcp login linewise` in a terminal and sign in with your LineWise account. Skip this if you already use the tools.
2. Close Codex and open it again. Type `/hooks` and trust the hooks of `ed-session`; the Codex app shows "Review hooks" instead. Without this nothing is uploaded, and Codex asks again after every update.
3. Read [what is uploaded](#what-is-uploaded). If you agree, type `$ed-session on`.

<details>
<summary>Install by hand instead</summary>

**Codex.** Run one line in a terminal. It installs both plugins. On Windows, in PowerShell:

```text
irm https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/codex/install.ps1 | iex
```

On macOS:

```text
curl -fsSL https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/codex/install.sh | sh
```

**Claude Code.** You need Claude Code 2.1.292 or later (`claude --version`). Run this line in a terminal, on Windows and macOS alike. It installs both plugins:

```text
claude plugin install ed-session --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
```

For the tools alone, without session upload:

```text
claude plugin install engineering-data --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
```

</details>

## What is uploaded

**Nothing is uploaded until you type `/ed-session:on` in Claude Code or `$ed-session on` in Codex.** You do this once for each computer, and it counts for both.

- **Which conversations:** only those that use LineWise's engineering-data tools. Each is uploaded whole, from its start, again after every turn.
- **What is in them:** your messages, the answers, and what the AI read from your files and commands. **Nothing is removed, so a conversation may hold secrets or customer data.**
- **Who can read them:** LineWise's named annotators and administrators.
- **Why:** to see where an AI first goes wrong on an engineering task.

## Commands

Type these in Claude Code. In Codex write `$ed-session on` in place of `/ed-session:on`, and so on.

| Command | What it does |
| --- | --- |
| `/ed-session:on` | You agree to uploads |
| `/ed-session:status` | Shows what is uploaded, what is left, and why the last attempt failed |
| `/ed-session:pause` | Stops uploads in every conversation. What is written until you resume is skipped |
| `/ed-session:resume` | Uploads again |
| `/ed-session:withdraw` | Uploads no more of this conversation and asks LineWise to delete what was uploaded |

**Pausing is not a guarantee for one conversation.** The program may repeat earlier text later, for example in a summary. To keep something private for sure, pause, say it, end that conversation, and resume in a new one.

An upload that fails never stops your work. It is tried again after the next turn.

## Update

**Codex:** run the line for installing again, then trust the hooks again.

**Claude Code:**

```text
claude plugin marketplace update linewise-plugins
claude plugin update engineering-data@linewise-plugins
claude plugin update ed-session@linewise-plugins
```

Then open Claude Code again.

## Uninstall

**Codex:** remove session upload with the first line, and the tools as well with the second.

```text
codex plugin remove ed-session@linewise-plugins
codex plugin remove engineering-data@linewise-plugins
```

**Claude Code:**

To remove session upload and keep the tools:

```text
claude plugin uninstall ed-session@linewise-plugins
```

To remove the tools as well, run this next:

```text
claude plugin uninstall engineering-data@linewise-plugins
```

To remove the settings of session upload too, delete the folder `.ed-session` in your home folder. This does not delete what was uploaded; withdraw the conversation for that first.

## If the program is blocked

The program is not signed yet, so Windows, macOS or your company's security software may block it. Do not turn off any protection. Tell your LineWise contact what the message says.

## Rights

Copyright LineWise. All rights reserved. The open-source packages in the program keep their own licenses, listed in [THIRD-PARTY-NOTICES.txt](plugins/ed-session/THIRD-PARTY-NOTICES.txt).
