# Installs or updates the LineWise plugins for Codex on Windows. It needs the `codex` command, not Git.
# Codex installs plugins only from a Git repository or a folder, so this puts the folder in place.
& {
    $ErrorActionPreference = 'Stop'
    $ProgressPreference = 'SilentlyContinue'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

    $url = 'https://github.com/Vision-Nexus/linewise-plugins/releases/download/codex-v0.1.1-rc.1/linewise-codex.zip'
    $sha256 = '17faa9ba53679ed3ed77a141f28c23f4b4b03c74de8b3f5ef627231328384f60'
    $mcp = 'https://mcp.eng.linewise.io/mcp'
    $folder = Join-Path $HOME '.linewise\codex-plugins'

    function Invoke-Codex {
        codex @args
        if ($LASTEXITCODE -ne 0) { throw "codex $args failed" }
    }
    if (-not (Get-Command codex -ErrorAction SilentlyContinue)) { throw 'The command codex was not found. Install the Codex CLI first.' }

    $new = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid())
    New-Item -ItemType Directory $new | Out-Null
    try {
        Invoke-WebRequest -UseBasicParsing $url -OutFile "$new\plugins.zip"
        if ((Get-FileHash "$new\plugins.zip" -Algorithm SHA256).Hash -ne $sha256) { throw 'The download does not match its checksum. Nothing was installed.' }
        Expand-Archive "$new\plugins.zip" "$new\plugins"
        New-Item -ItemType Directory -Force (Split-Path $folder) | Out-Null
        if (Test-Path $folder) { Remove-Item -Recurse -Force $folder }
        Move-Item "$new\plugins" $folder
    }
    finally { Remove-Item -Recurse -Force $new }

    Invoke-Codex plugin marketplace add $folder
    $tools = Invoke-Codex mcp list | Out-String
    $plugins = Invoke-Codex plugin list | Out-String
    if ($tools.Contains($mcp) -and $plugins -notmatch '(?m)^engineering-data@linewise-plugins .*installed') {
        Write-Host "Codex already has LineWise's tools from your own setting, which stays in use."
    }
    else { Invoke-Codex plugin add engineering-data@linewise-plugins }
    Invoke-Codex plugin add ed-session@linewise-plugins

    Write-Host ''
    Write-Host 'Installed. Now do these steps yourself:'
    Write-Host '1. Run: codex mcp login linewise   (skip this if you already use the tools)'
    Write-Host '2. Open Codex again, type /hooks, and trust the hooks of ed-session. Do this after every update too.'
    Write-Host '3. Read https://github.com/Vision-Nexus/linewise-plugins#what-is-uploaded and, if you agree, type: $ed-session on'
}
