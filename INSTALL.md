# Installing the LineWise session upload plugin

These steps are for an AI assistant whose user asked it to install the plugin in Claude Code. A person can follow them too.

## Before you start

- Tell the user in one or two sentences what the plugin does: after they agree, it uploads whole conversations that use LineWise's engineering-data tools. Nothing is removed from them, so they may hold secrets or customer data. LineWise's named annotators and administrators can read them.
- Installing does not start any upload.
- This is a trial version for Claude Code on Windows and macOS. On Linux, in WSL or in another client, stop and tell the user that it is not supported yet.

## Steps

1. Check the version with `claude --version`. It must be 2.1.292 or later. If it is older, ask the user to update Claude Code.

2. Run the one line for the user's system.

   Windows:

   ```text
   claude plugin install ed-session-windows --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
   ```

   macOS:

   ```text
   claude plugin install ed-session-mac --marketplace https://raw.githubusercontent.com/Vision-Nexus/linewise-plugins/main/.claude-plugin/marketplace.json
   ```

3. Run `claude plugin list`. `ed-session-windows@linewise-plugins` or `ed-session-mac@linewise-plugins` must be there and enabled.

4. Tell the user to do the rest themselves:
   - Close Claude Code and open it again.
   - Read what is uploaded: https://github.com/Vision-Nexus/linewise-plugins#what-is-uploaded
   - Type `/ed-session:on` if they agree. `/ed-session:status` shows the state.

## What you must not do

- **Do not agree for the user.** Do not run the program with `on`, and do not write to the folder `.ed-session`. Only the user decides this, by typing the command.
- Do not turn off or work around antivirus, SmartScreen, Gatekeeper or a company policy. If something blocks the program, stop and show the user the message, so that they can pass it on to their LineWise contact.
- Do not install the package of the other system.

## If a step fails

| Problem | What to do |
| --- | --- |
| `claude` is not found | The user may have only the desktop app or an editor extension. Tell them that this trial needs the `claude` command, and stop |
| The download fails | Check that `github.com` and `raw.githubusercontent.com` can be reached. A company network may block them |
| The checksum does not match | Stop. Do not install the file. The user should tell their LineWise contact |
| `/ed-session:on` is unknown | Claude Code was not opened again after the installation |
