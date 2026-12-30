# Installs the plugins for Codex with the one line experts use, and checks that their parts start.
# It needs no sign-in, so Codex itself runs no hook here: the test runs the installed hook commands as
# Codex does. It changes ~/.codex and ~/.ed-session of the computer it runs on: use it in CI only.
param([Parameter(Mandatory)][string]$Folder)

$failed = @()
function Check([string]$name, [bool]$good) {
    Write-Host ("{0}  {1}" -f $(if ($good) { "ok  " } else { "FAIL" }), $name)
    if (-not $good) { $script:failed += $name }
}
function Install {
    if ($IsWindows) { powershell -NoProfile -Command "irm $Folder/install.ps1 | iex" | Out-Host }
    else { sh -c "curl -fsSL $Folder/install.sh | sh" | Out-Host }
    $LASTEXITCODE -eq 0
}

codex --version
Check "the installation ends well" (Install)
Check "it can run again" (Install)
$plugins = codex plugin list | Out-String
Write-Host $plugins
Check "ed-session is there" ($plugins -match 'ed-session@linewise-plugins +installed, enabled')
Check "engineering-data is there" ($plugins -match 'engineering-data@linewise-plugins +installed, enabled')
Check "the MCP server is known" ((codex mcp list | Out-String) -match 'linewise +https://mcp\.eng\.linewise\.io/mcp')

$settings = Join-Path $HOME '.ed-session/settings.json'
Check "nothing is agreed by installing" (-not (Test-Path $settings) -or -not (Get-Content $settings -Raw | ConvertFrom-Json).agreed)

$root = (Get-ChildItem (Join-Path $HOME '.codex/plugins/cache/linewise-plugins/ed-session') -Directory | Select-Object -First 1).FullName
$env:PLUGIN_ROOT = $root
$transcript = New-TemporaryFile
$answer = @{ session_upload = @{ url = 'https://api.eng.linewise.io/v1/sessions'; ticket = 'ed_session_fake' } } | ConvertTo-Json -Compress
$call = @{
    session_id = '11111111-1111-4111-8111-111111111111'; transcript_path = $transcript.FullName
    tool_name = 'mcp__linewise__list_kinds'; tool_input = @{}; tool_response = @{ content = @(@{ type = 'text'; text = $answer }) }
}
$hooks = (Get-Content (Join-Path $root 'hooks/hooks.json') -Raw | ConvertFrom-Json).hooks
foreach ($event in $hooks.PSObject.Properties) {
    $hook = $event.Value[0].hooks[0]
    $text = $call + @{ hook_event_name = $event.Name } | ConvertTo-Json -Depth 8 -Compress
    $said = if ($IsWindows) { $text | powershell -NoProfile -Command $hook.commandWindows 2>&1 | Out-String }
    else { $text | sh -c $hook.command 2>&1 | Out-String }
    Check "the $($event.Name) hook starts" ($LASTEXITCODE -eq 0)
    if ($event.Name -eq 'PostToolUse') { Check "it asks before anything is uploaded" ($said -match 'nothing is uploaded yet' -and $said.Contains('$ed-session on')) }
}
$program = Join-Path $root $(if ($IsWindows) { 'bin/ed-session.exe' } else { 'bin/ed-session' })
& $program on
Check "on reaches the program" (Get-Content $settings -Raw | ConvertFrom-Json).agreed

if ($failed) { Write-Host "failed: $($failed -join '; ')"; exit 1 }
exit 0
