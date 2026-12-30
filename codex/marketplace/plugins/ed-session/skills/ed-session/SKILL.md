---
name: ed-session
description: Runs on, pause, resume, status or withdraw for the upload of conversations to LineWise. Use only when the user writes $ed-session followed by one of these words, never on your own.
---

The user wrote `$ed-session` and one word:

| Word | What it does |
| --- | --- |
| `on` | Agree that conversations which use the engineering-data tools are uploaded to LineWise |
| `pause` | Stop uploading conversations; what is written until resume is skipped |
| `resume` | Upload conversations again after a pause |
| `status` | Show what is uploaded and what is left |
| `withdraw` | Withdraw this conversation: upload no more of it and have LineWise delete what was uploaded |

1. If the word is missing or not in the table, show the table and stop. Never choose a word for the user: `on` is their consent.
2. Run the program of this plugin with that word as its only argument: `bin/ed-session`, or `bin/ed-session.exe` on Windows, two directories above this file's. In PowerShell put `&` before the quoted path. It writes to `~/.ed-session` and `withdraw` uses the network, so ask to run it outside the sandbox.
3. Show the user its output unchanged, and do nothing else.
