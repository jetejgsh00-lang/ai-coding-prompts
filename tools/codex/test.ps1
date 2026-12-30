# Exercise setup with isolated, synthetic instructions only.
$ErrorActionPreference = 'Stop'
$setup = Join-Path $PSScriptRoot 'setup.ps1'
$root = Join-Path ([IO.Path]::GetTempPath()) ("codex-test-" + [guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($root)
$file = Join-Path $root 'AGENTS.md'
$override = Join-Path $root 'AGENTS.override.md'
try {
    & $setup Preview $root | Out-Null
    if (Test-Path $file) { throw 'Preview wrote a file' }
    & $setup Install $root | Out-Null
    if (!(& $setup Status $root).Current) { throw 'Fresh install failed' }
    $hash = (Get-FileHash $file).Hash
    & $setup Install $root | Out-Null
    if ((Get-FileHash $file).Hash -ne $hash) { throw 'Duplicate install' }
    & $setup Remove $root | Out-Null
    if ((Get-Item $file).Length) { throw 'Remove failed' }
    foreach ($target in $file,$override) {
        [IO.File]::WriteAllText($target,"Existing text`r`n",[Text.Encoding]::UTF8)
        $before = (Get-FileHash $target).Hash
        & $setup Install $root | Out-Null
        if ((Get-FileHash $target).Hash -eq $before) { throw 'Wrong target' }
        & $setup Remove $root | Out-Null
        if ((Get-FileHash $target).Hash -ne $before) { throw 'Original content changed' }
    }
    [IO.File]::WriteAllText($override,'<!-- ai-coding-prompts:start -->')
    $caught=$false
    try { & $setup Install $root | Out-Null } catch { $caught=$_.Exception.Message -like 'Malformed*' }
    if (!$caught) { throw 'Malformed marker accepted' }
    Write-Output 'PASS: preview, install, reinstall, remove, existing file, override, malformed markers'
} finally {
    foreach ($item in (Get-ChildItem -LiteralPath $root -File)) {
        if ($item.Name -match '^AGENTS(\.override)?\.md(\.\d+\.bak)?$') { [IO.File]::Delete($item.FullName) }
    }
    [IO.Directory]::Delete($root,$false)
}
