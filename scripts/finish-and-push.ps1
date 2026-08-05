# Commit local changes in the work path and push to the existing GitHub remote.
$ErrorActionPreference = "Stop"

$LocalWorkPath = "G:\새 폴더\project\test"
$GitHubUrl = "https://github.com/loel0827/Test01.git"

# Prefer the script's repo root if we're already inside a clone; otherwise use configured path.
$repoRoot = if ($PSScriptRoot) {
  (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
} else {
  $LocalWorkPath
}

if (Test-Path -LiteralPath $LocalWorkPath) {
  $repoRoot = $LocalWorkPath
}

if (-not (Test-Path -LiteralPath (Join-Path $repoRoot ".git"))) {
  Write-Host "[!] Not a git repo: $repoRoot" -ForegroundColor Red
  Write-Host "    Run scripts\setup-local-work.ps1 first."
  exit 1
}

Set-Location -LiteralPath $repoRoot
git remote set-url origin $GitHubUrl

$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
  Write-Host "  Nothing to commit. Pushing current branch..."
} else {
  Write-Host "  Changes:"
  git status -sb
  Write-Host ""
  $msg = Read-Host "  Commit message (Enter = 'Update from local work path')"
  if ([string]::IsNullOrWhiteSpace($msg)) {
    $msg = "Update from local work path"
  }
  git add -A
  git commit -m $msg
  if ($LASTEXITCODE -ne 0) {
    Write-Host "[!] Commit failed." -ForegroundColor Red
    exit 1
  }
}

$branch = (git rev-parse --abbrev-ref HEAD).Trim()
Write-Host "  Pushing '$branch' -> origin ($GitHubUrl) ..."
git push -u origin $branch
if ($LASTEXITCODE -ne 0) {
  Write-Host "[!] Push failed. Check login / remote permissions." -ForegroundColor Red
  exit 1
}

Write-Host ""
Write-Host "  Done. Synced to GitHub: $GitHubUrl" -ForegroundColor Green
Write-Host "  Branch: $branch"
Write-Host ""
