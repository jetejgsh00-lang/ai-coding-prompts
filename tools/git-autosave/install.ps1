# Run using Windows PowerShell 5.1 under the account that will use Git.
[CmdletBinding()]
param(
    [string]$Root = (Join-Path $env:SystemDrive 'git'),
    [switch]$NoSchedule
)
$ErrorActionPreference = 'Stop'
$names = @('SpringMemberProject','SpringProductProject','ai-notes-fullstack')
$files = @('git-save.ps1','git-scheduled.ps1')
$user = [Security.Principal.WindowsIdentity]::GetCurrent().Name
$taskName = "GitAutoSave-$env:USERNAME"
$exe = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
$Root = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Root)
if ($Root -eq [IO.Path]::GetPathRoot($Root) -or (Test-Path -LiteralPath "$Root\.git")) {
    throw 'Choose a non-repository parent folder, not the drive root.'
}
function Invoke-GitCheck {
    $out = & git @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed. Check git $($args[0]) and authentication." }
    $out
}
Get-Command git.exe -ErrorAction Stop | Out-Null
foreach ($key in 'user.name','user.email') {
    if (!(git config --global --get $key)) { throw "Configure git config --global $key first." }
}
if (!$NoSchedule -and (Get-ScheduledTask | Where-Object {
    $_.TaskName -eq $taskName -or ($_.Actions.Arguments -match 'git-scheduled\.ps1' -and $_.Principal.UserId -eq $user)
})) { throw 'An auto-save task already exists. Check Task Scheduler first.' }
foreach ($file in $files) {
    $target = Join-Path $Root $file
    if ((Test-Path -LiteralPath $target) -and
        (Get-FileHash -LiteralPath $target).Hash -ne (Get-FileHash -LiteralPath "$PSScriptRoot\$file").Hash) {
        throw "Existing script differs: $target"
    }
}
# Validate existing folders first. Do not reset, switch or pull an existing checkout.
foreach ($name in $names) {
    $path = Join-Path $Root $name
    $url = "https://github.com/jetejgsh00-lang/$name.git"
    if (!(Test-Path -LiteralPath $path)) { continue }
    if (!(Test-Path -LiteralPath "$path\.git" -PathType Container) -or
        (Invoke-GitCheck -C $path remote get-url origin) -cne $url -or
        (Invoke-GitCheck -C $path branch --show-current) -cne 'dev' -or
        (Invoke-GitCheck -C $path status --porcelain)) {
        throw "Expected a clean dev checkout of $name. Check $path or choose another -Root."
    }
}
[void][IO.Directory]::CreateDirectory($Root)
foreach ($name in $names) {
    $path = Join-Path $Root $name
    $url = "https://github.com/jetejgsh00-lang/$name.git"
    if (!(Test-Path -LiteralPath $path)) {
        Invoke-GitCheck clone --branch dev -- $url $path
        Invoke-GitCheck -C $path branch --track main origin/main
    }
    $ref = Invoke-GitCheck -C $path ls-remote --exit-code --heads origin refs/heads/dev
    if (($ref -split '\s+')[0] -ne (Invoke-GitCheck -C $path rev-parse HEAD)) {
        throw "Local dev differs from GitHub. Review $path first."
    }
}
foreach ($file in $files) {
    if (!(Test-Path -LiteralPath "$Root\$file")) {
        Copy-Item -LiteralPath "$PSScriptRoot\$file" -Destination $Root
    }
}
$runner = Join-Path $Root 'git-scheduled.ps1'
& $exe -NoProfile -NonInteractive -File $runner -Preview
if ($LASTEXITCODE -ne 0) { throw "Preview failed. See $env:LOCALAPPDATA\GitAutoSave\last-run.log" }
if ($NoSchedule) { Write-Host 'Preview passed. No task registered.'; return }
$argsText = '-NoProfile -NonInteractive -WindowStyle Hidden -File "' + $runner + '"'
$action = New-ScheduledTaskAction -Execute $exe -WorkingDirectory $Root -Argument $argsText
$triggers = @(
    New-ScheduledTaskTrigger -AtLogOn -User $user
    New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(30) -RepetitionInterval (New-TimeSpan -Minutes 30)
)
$principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 10) -StartWhenAvailable
Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $triggers -Principal $principal -Settings $settings -Description "Git auto-save at sign-in and every 30 minutes for $Root" | Out-Null
Get-ScheduledTaskInfo -TaskName $taskName | Select-Object TaskName,NextRunTime
