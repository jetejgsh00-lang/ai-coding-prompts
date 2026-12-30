# Windows PowerShell 5.1 or PowerShell 7. No administrator rights required.
[CmdletBinding()]
param(
    [ValidateSet('Install','Status','Remove','Preview')]
    [string]$Action = 'Install',
    [string]$CodexHome = $(if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' })
)
$ErrorActionPreference = 'Stop'
$dir = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($CodexHome)
$repo = (Get-Item -LiteralPath $PSScriptRoot).Parent.Parent.FullName
$utf8 = [Text.UTF8Encoding]::new($false,$true)
$start = '<!-- ai-coding-prompts:start -->'
$end = '<!-- ai-coding-prompts:end -->'
$override = Join-Path $dir 'AGENTS.override.md'
$file = Join-Path $dir 'AGENTS.md'
if ((Test-Path -LiteralPath $override) -and [IO.File]::ReadAllText($override,$utf8).Trim()) { $file = $override }
$exists = Test-Path -LiteralPath $file
$old = ''
if ($exists) {
    if ((Get-Item -LiteralPath $file).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Check linked file manually: $file" }
    # Preserve the original UTF-8 BOM and all text outside the managed section.
    $old = $utf8.GetString([IO.File]::ReadAllBytes($file))
}
$first = $old.IndexOf($start,[StringComparison]::Ordinal)
$last = $old.IndexOf($end,[StringComparison]::Ordinal)
if (($first -lt 0) -ne ($last -lt 0) -or $last -lt $first -or
    $first -ne $old.LastIndexOf($start,[StringComparison]::Ordinal) -or
    $last -ne $old.LastIndexOf($end,[StringComparison]::Ordinal)) { throw 'Malformed or duplicate markers. No changes made.' }
$body = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'defaults.md'),$utf8).Trim().Replace('{{GUIDES}}',$repo)
$block = "$start`n$body`n$end"
$present = $first -ge 0
if ($Action -eq 'Status') {
    [pscustomobject]@{ File=$file; Installed=$present; Current=$old.Contains($block); Guides=$repo }
    return
}
if ($Action -eq 'Remove') { $block = '' }
if ($present) {
    $suffix = $old.Substring($last + $end.Length)
    $prefix = $old.Substring(0,$first)
    if (!$block -and $prefix.EndsWith("`n`n")) { $prefix=$prefix.Substring(0,$prefix.Length-2) }
    $new = $prefix + $block + $suffix
} elseif ($block) {
    $new = if ($old.Length) { "$old`n`n$block" } else { $block }
} else { $new = $old }
if ($Action -eq 'Preview') { Write-Output $file; Write-Output $block; return }
if ($new -ceq $old) { Write-Output "No changes: $file"; return }
if ($block) {
    foreach ($guide in 'architecture','workflow','coding-style','debugging','testing','security','optimization','git','code-review','refactoring','ui-design') {
        if (!(Test-Path -LiteralPath (Join-Path $repo "$guide.md") -PathType Leaf)) { throw "Missing guide: $guide" }
    }
    if ($utf8.GetByteCount($new) -gt 32768) { throw 'Combined instructions exceed 32 KiB. Shorten them before installing.' }
}
[void][IO.Directory]::CreateDirectory($dir)
if ($exists) {
    $backup = "$file.$(Get-Date -Format yyyyMMddHHmmssfff).bak"
    [IO.File]::Copy($file,$backup,$false)
    Write-Output "Backup: $backup"
}
[IO.File]::WriteAllText($file,$new,$utf8)
Write-Output "Updated: $file. Start a new Codex session."
