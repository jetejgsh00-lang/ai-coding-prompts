param([switch]$Preview)
$ErrorActionPreference = 'Stop'
$env:Path = "$HOME\scoop\shims;$env:Path"
$dir = Join-Path $env:LOCALAPPDATA 'GitAutoSave'
[void][IO.Directory]::CreateDirectory($dir)
$log = Join-Path $dir 'last-run.log'
"$(Get-Date -Format s) Preview=$Preview" | Set-Content -LiteralPath $log -Encoding UTF8
Start-Transcript -Path $log -Append | Out-Null
try {
    & "$PSScriptRoot\git-save.ps1" -All -Preview:$Preview | Out-Host
    Write-Host 'SUCCESS'
} catch {
    Write-Host "FAILED: $($_.Exception.Message)"
    exit 1
} finally { Stop-Transcript | Out-Null }
