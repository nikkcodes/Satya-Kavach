# push_to_github.ps1
# Simple helper to initialize, commit, and push this repo to a GitHub remote.
# Run from the repository root in PowerShell. Requires Git installed and configured.

param()

try {
    $remote = Read-Host "Enter GitHub repo URL (e.g. https://github.com/username/repo.git)"
    if ([string]::IsNullOrWhiteSpace($remote)) { throw "No remote URL provided." }

    $branch = Read-Host "Branch to push (default: main)"
    if ([string]::IsNullOrWhiteSpace($branch)) { $branch = 'main' }

    Write-Host "Using remote: $remote`nBranch: $branch" -ForegroundColor Cyan

    if (-not (Test-Path -Path ".git")) {
        Write-Host "No git repo found — initializing..." -ForegroundColor Yellow
        git init
    }

    Write-Host "Adding files and committing..." -ForegroundColor Yellow
    git add -A

    # Avoid failing if no changes to commit
    $status = git status --porcelain
    if (-not [string]::IsNullOrWhiteSpace($status)) {
        git commit -m "chore: initial commit from local workspace" -q
        Write-Host "Committed changes." -ForegroundColor Green
    } else {
        Write-Host "No changes to commit." -ForegroundColor Yellow
    }

    # Set or replace origin remote
    $existing = git remote
    if ($existing -match 'origin') {
        Write-Host "Remote 'origin' exists — replacing." -ForegroundColor Yellow
        git remote remove origin
    }
    git remote add origin $remote

    Write-Host "Pushing to remote... (you may be prompted for credentials)" -ForegroundColor Yellow
    git push -u origin $branch

    Write-Host "Push completed." -ForegroundColor Green
} catch {
    Write-Error "Error: $_"
    exit 1
}
