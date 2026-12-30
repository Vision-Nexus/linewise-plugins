# Installing the LineWise plugins

These steps are for an AI assistant whose user asked it to install the plugins in Claude Code or Codex. A person can follow them too.

## Before you start

Tell the user in a few sentences what is installed:

- `engineering-data` connects Claude Code or Codex to LineWise's engineering-data tools at `https://mcp.eng.linewise.io/mcp`.
- `ed-session` uploads whole conversations that use these tools, **after the user agrees**. Nothing is removed from them, so they may hold secrets or customer data. LineWise's named annotators and administrators can read them. Installing it does not start any upload.
- A user who wants only the tools can have `engineering-data` alone.

This is a trial version for Claude Code and Codex, on Windows and macOS. Install it for the program you run in, unless the user names the other. On Linux, in WSL or in another program, stop and tell the user that it is not supported yet.

## Steps for Claude Code

1. Check the version with `claude --version`. It must be 2.1.292 or later. If it is older, ask the user to update Claude Code.

2. Run this line. It is the same on Windows and macOS, and it installs both plugins:

   ```text
   claude plugin install ed-session --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
   ```

   For the tools alone, put `engineering-data` in place of `ed-session`.

3. Run `claude plugin list`. `ed-session@linewise-plugins` and `engineering-data@linewise-plugins` must be there and enabled.

4. Tell the user to do the rest themselves:
   - Close Claude Code and open it again.
   - Type `/mcp`, choose `linewise` and sign in with their LineWise account. If they already use the tools through their own setting for the same address, that one stays in use and they need not sign in again.
   - Read what is uploaded: https://github.com/Vision-Nexus/linewise-plugins#what-is-uploaded
   - Type `/ed-session:on` if they agree. `/ed-session:status` shows the state.

## Steps for Codex

1. Run the line for the user's system. It downloads the package, checks its SHA-256, puts it in the folder `.linewise` of the user's home and installs both plugins with `codex plugin add`. It needs the network and writes outside the project, so ask to run it outside the sandbox. You can read the script first at the same address.

   Windows, in PowerShell:

   ```text
   irm https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/codex/install.ps1 | iex
   ```

   macOS:

   ```text
   curl -fsSL https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/codex/install.sh | sh
   ```

2. Run `codex plugin list`. `ed-session@linewise-plugins` must be installed and enabled. `engineering-data@linewise-plugins` too, unless the script said that the user's own setting stays in use.

3. Tell the user to do the rest themselves:
   - Run `codex mcp login linewise` in a terminal and sign in with their LineWise account, unless they already use the tools.
   - Close Codex and open it again. Type `/hooks` and trust the hooks of `ed-session`; the Codex app shows "Review hooks" instead. Without this nothing is uploaded, and it is needed again after every update.
   - Read what is uploaded: https://github.com/Vision-Nexus/linewise-plugins#what-is-uploaded
   - Type `$ed-session on` if they agree. `$ed-session status` shows the state.

## What you must not do

- **Do not agree for the user.** Do not run `ed-session on`, and do not write to the folder `.ed-session`. Only the user decides this, by typing the command.
- **Do not trust the hooks for the user**, and do not use an option that skips this step.
- Do not sign in for the user or ask for their password.
- Do not turn off or work around antivirus, SmartScreen, Gatekeeper or a company policy. If something blocks a program, stop and show the user the message, so that they can pass it on to their LineWise contact.

## If a step fails

| Problem | What to do |
| --- | --- |
| `claude` is not found | The user may have only the desktop app or an editor extension. Tell them that this trial needs the `claude` command, and stop |
| The download fails | Check that `github.com` and `raw.githubusercontent.com` can be reached. A company network may block them |
| The checksum does not match | Stop. Do not install the file. The user should tell their LineWise contact |
| `codex` is not found | On macOS the script also finds the one in the Codex app. On Windows the user needs the `codex` command; stop and tell them |
| Codex uploads nothing | The hooks are not trusted yet: `/hooks` |
| `/ed-session:on` is unknown | Claude Code was not opened again after the installation |
| The tools ask for a sign-in | The user types `/mcp`, chooses `linewise` and signs in |
