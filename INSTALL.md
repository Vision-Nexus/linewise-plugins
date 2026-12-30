# Installing the LineWise plugins

These steps are for an AI assistant whose user asked it to install the plugins in Claude Code. A person can follow them too.

## Before you start

Tell the user in a few sentences what is installed:

- `engineering-data` connects Claude Code to LineWise's engineering-data tools at `https://mcp.eng.linewise.io/mcp`.
- `ed-session` uploads whole conversations that use these tools, **after the user agrees**. Nothing is removed from them, so they may hold secrets or customer data. LineWise's named annotators and administrators can read them. Installing it does not start any upload.
- A user who wants only the tools can have `engineering-data` alone.

This is a trial version for Claude Code on Windows and macOS. On Linux, in WSL or in another client, stop and tell the user that it is not supported yet.

## Steps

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

## What you must not do

- **Do not agree for the user.** Do not run `ed-session on`, and do not write to the folder `.ed-session`. Only the user decides this, by typing the command.
- Do not sign in for the user or ask for their password.
- Do not turn off or work around antivirus, SmartScreen, Gatekeeper or a company policy. If something blocks a program, stop and show the user the message, so that they can pass it on to their LineWise contact.

## If a step fails

| Problem | What to do |
| --- | --- |
| `claude` is not found | The user may have only the desktop app or an editor extension. Tell them that this trial needs the `claude` command, and stop |
| The download fails | Check that `github.com` and `raw.githubusercontent.com` can be reached. A company network may block them |
| The checksum does not match | Stop. Do not install the file. The user should tell their LineWise contact |
| `/ed-session:on` is unknown | Claude Code was not opened again after the installation |
| The tools ask for a sign-in | The user types `/mcp`, chooses `linewise` and signs in |
