# Clone/sync this repo into the local work path, keeping GitHub as origin.
# Work here day-to-day; use finish-and-push.ps1 when done.
$ErrorActionPreference = "Stop"

$LocalWorkPath = "G:\새 폴더\project\test"
$GitHubUrl = "https://github.com/loel0827/Test01.git"

Write-Host ""
Write-Host "  Local work path : $LocalWorkPath"
Write-Host "  GitHub remote   : $GitHubUrl"
Write-Host ""

$parent = Split-Path -Parent $LocalWorkPath
if (-not (Test-Path -LiteralPath $parent)) {
  New-Item -ItemType Directory -Path $parent -Force | Out-Null
  Write-Host "  Created parent folder: $parent"
}

if (Test-Path -LiteralPath (Join-Path $LocalWorkPath ".git")) {
  Set-Location -LiteralPath $LocalWorkPath
  Write-Host "  Existing git repo found. Fetching & pulling..."
  git remote set-url origin $GitHubUrl
  git fetch origin
  $branch = (git rev-parse --abbrev-ref HEAD).Trim()
  if ($branch -eq "HEAD" -or [string]::IsNullOrWhiteSpace($branch)) {
    $branch = "main"
    git checkout main 2>$null
    if ($LASTEXITCODE -ne 0) { git checkout -b main origin/main }
  }
  git pull --ff-only origin $branch
  if ($LASTEXITCODE -ne 0) {
    Write-Host "  [!] Fast-forward pull failed. Resolve conflicts, then retry." -ForegroundColor Yellow
    exit 1
  }
} elseif (Test-Path -LiteralPath $LocalWorkPath) {
  Write-Host "  Folder exists but is not a git repo." -ForegroundColor Yellow
  Write-Host "  Initializing and linking to GitHub..."
  Set-Location -LiteralPath $LocalWorkPath
  git init
  git remote add origin $GitHubUrl
  git fetch origin
  git checkout -B main origin/main
} else {
  Write-Host "  Cloning into local work path..."
  git clone $GitHubUrl $LocalWorkPath
  Set-Location -LiteralPath $LocalWorkPath
}

Write-Host ""
Write-Host "  Ready. Open this folder in Cursor and work here:" -ForegroundColor Green
Write-Host "    $LocalWorkPath"
Write-Host "  When finished, run:"
Write-Host "    .\scripts\finish-and-push.ps1"
Write-Host "  or double-click 깃허브에올리기.bat"
Write-Host ""
