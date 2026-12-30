# Windows PowerShell 5.1 / PowerShell 7. Run from the repository or use -All.
[CmdletBinding()]
param([switch]$All, [switch]$Preview, [string]$Message)
$ErrorActionPreference = 'Stop'
$repos = @('SpringMemberProject','SpringProductProject','ai-notes-fullstack')
$owner = 'jetejgsh00-lang'

function Invoke-CheckedGit {
    $result = & git @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed: $($args[0]) ($LASTEXITCODE)" }
    $result
}

function Save-Project([string]$name) {
    $root = Join-Path $PSScriptRoot $name
    if (!(Test-Path -LiteralPath "$root\.git" -PathType Container)) { throw "Missing repository: $root" }
    Push-Location -LiteralPath $root
    try {
        $branch = Invoke-CheckedGit symbolic-ref --quiet --short HEAD
        if ($branch -cnotin @('main','dev')) { throw "Unexpected branch: $branch" }
        $head = Invoke-CheckedGit rev-parse HEAD
        $upstream = Invoke-CheckedGit rev-parse --abbrev-ref '@{upstream}'
        $expected = "https://github.com/$owner/$name.git"
        $urls = @(Invoke-CheckedGit remote get-url --push --all origin)
        if ($urls.Count -ne 1 -or $urls[0] -cne $expected -or $upstream -cne "origin/$branch") {
            throw 'Check origin and branch tracking before saving.'
        }
        foreach ($marker in 'MERGE_HEAD','CHERRY_PICK_HEAD','REVERT_HEAD','rebase-apply','rebase-merge','sequencer','BISECT_START','index.lock') {
            if (Test-Path -LiteralPath ".git\$marker") { throw "Git operation in progress: $marker" }
        }
        # Respect manually staged changes and never push pre-existing local commits.
        if (Invoke-CheckedGit diff --cached --name-only HEAD) { throw 'Already staged. Review and commit manually.' }
        if ((Invoke-CheckedGit rev-parse $upstream) -ne $head) { throw 'Branch differs from upstream. Check git status and sync manually.' }
        if (!(Invoke-CheckedGit status --porcelain --untracked-files=normal)) {
            Write-Host "[$name/$branch] Clean. Skipped."
            return
        }

        # Build a candidate snapshot without modifying the real index.
        $index = Join-Path $env:TEMP ("git-save-" + [guid]::NewGuid().ToString('N'))
        try {
            $env:GIT_INDEX_FILE = $index
            Invoke-CheckedGit read-tree HEAD
            Invoke-CheckedGit add -A -- .
            $paths = @(Invoke-CheckedGit -c core.quotePath=false diff --cached --name-only --no-renames)
            if (!$paths.Count) { Write-Host "[$name/$branch] No changes to commit."; return }
            Write-Host "[$name/$branch] $($paths.Count) changed paths"
            Invoke-CheckedGit -c core.quotePath=false diff --cached --name-status
            $blocked = $paths | Where-Object {
                $_ -match '(^|/)(\.env($|\.)|\.data/|node_modules/|\.ssh/|\.npmrc$|id_(rsa|ed25519)|ai-notes-local\.properties$|application([-.].*)?\.(properties|ya?ml)$|credentials?\.|secrets?\.)|\.(pem|p12|pfx|jks|key|keystore|kdbx|sqlite3?|db|bak)$'
            }
            if ($blocked) { throw 'Sensitive or local configuration path. Review manually.' }
            # Inspect added lines only. Do not print potential credentials.
            $pattern = '(?i)-----BEGIN [A-Z ]*PRIVATE KEY-----|github_pat_|gh[pousr]_[a-z0-9]{20,}|AKIA[A-Z0-9]{16}|AIza[a-z0-9_-]{30}|sk-[a-z0-9_-]{20,}|(password|passwd|api[_-]?key|token|secret|authorization)["'']?\s*[:=]\s*["'']?[^\s"''$]{4,}'
            # Match only the full Java lookup statement. Literals and trailing assignments still require review.
            $keyLookup = 'String apiKey = useGroq ? aiKeyService.requireGroqKey(userId) : aiKeyService.requireGeminiKey(userId);'
            $hits = @(Invoke-CheckedGit diff --cached --no-ext-diff --no-textconv --unified=0 | Where-Object {
                $_ -match '^\+(?!\+\+)' -and $_.Substring(1).Trim() -cne $keyLookup -and
                    ($_ -creplace '\bpassword:\s*string(?=\s*[;,)])', '') -match $pattern
            })
            if ($hits.Count) { throw 'Possible credential. Review changes manually.' }
            $tree = Invoke-CheckedGit write-tree
        } finally {
            Remove-Item Env:GIT_INDEX_FILE -ErrorAction SilentlyContinue
            if (Test-Path -LiteralPath $index) { Remove-Item -LiteralPath $index }
        }
        $remote = Invoke-CheckedGit ls-remote --exit-code --heads origin "refs/heads/$branch"
        if (($remote -split '\s+')[0] -ne $head) { throw 'Remote changed. Fetch and review before saving.' }
        $title = if ([string]::IsNullOrWhiteSpace($Message)) {
            "Auto save $name [$branch] $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz')"
        } else { $Message }
        if ($Preview) { Write-Host "Preview only: $title"; return }
        if ((Invoke-CheckedGit rev-parse HEAD) -ne $head -or (Invoke-CheckedGit symbolic-ref --short HEAD) -cne $branch -or (Invoke-CheckedGit diff --cached --name-only HEAD)) {
            throw 'Branch or staging changed. Review git status.'
        }
        Invoke-CheckedGit add -A -- .
        if ((Invoke-CheckedGit write-tree) -ne $tree) { throw 'Files changed during save. Check staged changes manually.' }
        Invoke-CheckedGit commit -m $title
        $commit = Invoke-CheckedGit rev-parse HEAD
        if ((Invoke-CheckedGit rev-parse 'HEAD^{tree}') -ne $tree) { throw 'Commit changed. Review before pushing.' }
        Invoke-CheckedGit push --no-follow-tags origin "${commit}:refs/heads/$branch"
        Write-Host "[$name/$branch] Pushed $($commit.Substring(0,7))"
    } finally { Pop-Location }
}

if ($env:GIT_INDEX_FILE -or $env:GIT_DIR -or $env:GIT_WORK_TREE) { throw 'Custom Git environment detected.' }
$targets = $repos
if (!$All) {
    $current = (Get-Location).Path
    $targets = @($repos | Where-Object { $current -eq (Join-Path $PSScriptRoot $_) })
    if (!$targets.Count) { throw 'Run from a project root or specify -All.' }
}
$oldPrompt = $env:GIT_TERMINAL_PROMPT
$oldGcm = $env:GCM_INTERACTIVE
$failed = $false
try {
    $env:GIT_TERMINAL_PROMPT = '0'
    $env:GCM_INTERACTIVE = 'Never'
    foreach ($repo in $targets) {
        try { Save-Project $repo }
        catch { $failed = $true; Write-Warning "[$repo] $($_.Exception.Message)" }
    }
} finally {
    $env:GIT_TERMINAL_PROMPT = $oldPrompt
    $env:GCM_INTERACTIVE = $oldGcm
}
if ($failed) { throw 'Some projects need manual review. Run git status in the affected project.' }
