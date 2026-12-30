# Installs ed-session as an expert does, from the address given, and checks that its parts start.
# It needs no sign-in: Claude Code runs hooks and commands before it asks a model.
# It changes the Claude Code settings and ~/.ed-session of the computer it runs on: use it in CI only.
param([Parameter(Mandatory)][string]$Marketplace)

$failed = @()
function Check([string]$name, [bool]$good) {
    Write-Host ("{0}  {1}" -f $(if ($good) { "ok  " } else { "FAIL" }), $name)
    if (-not $good) { $script:failed += $name }
}
function Events([string]$prompt) {
    $lines = '' | claude -p $prompt --output-format stream-json --verbose 2>&1 | ForEach-Object { "$_" }
    $lines | Where-Object { $_.StartsWith('{') } | ForEach-Object { $_ | ConvertFrom-Json }
}

claude --version
claude plugin install ed-session --marketplace $Marketplace
Check "the installation ends well" ($LASTEXITCODE -eq 0)
$listed = claude plugin list | Out-String
Write-Host $listed
Check "ed-session is there" ($listed -match 'ed-session@linewise-plugins')
Check "engineering-data came with it" ($listed -match 'engineering-data@linewise-plugins')

$settings = Join-Path $HOME '.ed-session/settings.json'
Check "nothing is agreed by installing" (-not (Test-Path $settings) -or -not (Get-Content $settings -Raw | ConvertFrom-Json).agreed)

$events = Events '/ed-session:on'
$hooks = @($events | Where-Object { $_.subtype -eq 'hook_response' })
$hooks | ForEach-Object { Write-Host "hook $($_.hook_name): $($_.outcome) $($_.exit_code) $($_.stderr)" }
Check "the SessionStart hook starts" ($hooks.Count -gt 0 -and -not ($hooks | Where-Object { $_.outcome -ne 'success' }))
$start = $events | Where-Object { $_.subtype -eq 'init' } | Select-Object -First 1
$start.mcp_servers | ForEach-Object { Write-Host "mcp $($_.name): $($_.status)" }
Check "the MCP server is known" (@($start.mcp_servers.name) -contains 'plugin:engineering-data:linewise')
Check "the commands are known" (@($start.slash_commands) -contains 'ed-session:on')
function Setting([string]$name) { (Test-Path $settings) -and (Get-Content $settings -Raw | ConvertFrom-Json).$name }
Check "/ed-session:on reaches the program" (Setting 'agreed')
if (-not (Setting 'agreed')) { $events | Select-Object -Last 3 | ConvertTo-Json -Depth 8 | Write-Host }
Events '/ed-session:pause' | Out-Null
Check "/ed-session:pause reaches the program" (Setting 'paused')
Events '/ed-session:resume' | Out-Null
Check "/ed-session:resume reaches the program" (-not (Setting 'paused'))

if ($failed) { Write-Host "failed: $($failed -join '; ')"; exit 1 }
exit 0
