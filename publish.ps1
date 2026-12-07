# Commits the current web build and pushes it; GitHub Pages redeploys in about a minute.
# Build first in Unity: Mazelo > Build > Web Demo.
param([string]$Message = "")

Set-Location $PSScriptRoot
if (-not (Test-Path "index.html")) { Write-Error "No index.html - run Mazelo > Build > Web Demo in Unity first."; exit 1 }
if (-not (git remote)) {
    Write-Error "No remote yet. Create an empty public repo on github.com (e.g. mazelo-demo), then:`n  git remote add origin https://github.com/<you>/mazelo-demo.git"
    exit 1
}
if ($Message -eq "") {
    $version = if (Test-Path "version.txt") { (Get-Content "version.txt" -TotalCount 1) } else { (Get-Date -Format "yyyy-MM-dd HH:mm") }
    $Message = "Demo build $version"
}
git add -A
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) { Write-Host "Nothing changed since the last publish."; exit 0 }
git commit -m $Message
if ($?) { git push -u origin main }
