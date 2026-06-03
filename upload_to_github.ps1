param(
    [string]$RepoUrl = "https://github.com/jeetchauhan12/Medical_Booking_System.git",
    [string]$Branch = "main"
)

function Has-Command($cmd) {
    try {
        & $cmd --version > $null 2>&1
        return $true
    } catch {
        return $false
    }
}

$cwd = "$(Get-Location)"

Set-Location $cwd

if (Has-Command "git") {
    git init
    git add -A
    git commit -m "Initial commit: add project files" -q 2>$null || Write-Host "No changes to commit or commit failed." -ForegroundColor Yellow
    try {
        git branch -M $Branch
    } catch {
        # ignore
    }
    git remote remove origin 2>$null
    git remote add origin $RepoUrl
    git push -u origin $Branch
    Write-Host "Push finished (if authentication required, complete it in the prompt)." -ForegroundColor Green
} else {
    Write-Host "Git is not installed on this system." -ForegroundColor Yellow
    Write-Host "Please install Git from https://git-scm.com/downloads and re-run this script, or run these commands manually:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "cd '$cwd'"
    Write-Host "git init"
    Write-Host "git add index.html"
    Write-Host "echo node_modules/ > .gitignore"
    Write-Host "echo '# Medical Booking System' > README.md"
    Write-Host "git add .gitignore README.md"
    Write-Host "git commit -m 'Initial commit: add index.html, .gitignore, README'"
    Write-Host "git branch -M $Branch"
    Write-Host "git remote add origin $RepoUrl"
    Write-Host "git push -u origin $Branch"
    Write-Host ""
    Write-Host "Alternatively, provide a GitHub Personal Access Token and I can guide you to upload via API." -ForegroundColor Cyan
}
