<#
GitHub Push Helper
Usage: run this in the project root (PowerShell) and follow prompts.
This script creates a repo under your GitHub user account and pushes the current folder.
It asks for a Personal Access Token (PAT) securely and does not store it.
#>

param()

function Read-SecureStringAsPlainText($prompt) {
    $secure = Read-Host -AsSecureString -Prompt $prompt
    $bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    try { [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr) }
    finally { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
}

Write-Host "GitHub Repo Push Helper" -ForegroundColor Cyan

$repoName = Read-Host -Prompt "Repo name (default: smart_irrigation)"
if ([string]::IsNullOrWhiteSpace($repoName)) { $repoName = 'smart_irrigation' }

$visibility = Read-Host -Prompt "Visibility (public/private) [public]"
if ($visibility -ne 'private') { $isPrivate = $false } else { $isPrivate = $true }

$pat = Read-SecureStringAsPlainText "Enter your GitHub Personal Access Token (scopes: repo)"

# Validate PAT & get authenticated user
try {
    $headers = @{ Authorization = "token $pat"; 'User-Agent' = 'github_push_script' }
    $user = Invoke-RestMethod -Uri 'https://api.github.com/user' -Headers $headers -Method Get -ErrorAction Stop
    $authLogin = $user.login
    Write-Host "Authenticated as: $authLogin" -ForegroundColor Green
} catch {
    Write-Error "Failed to authenticate with GitHub. Check your PAT and network. $_"
    exit 1
}

# Create repo under the authenticated user
$body = @{ name = $repoName; private = $isPrivate }
try {
    $resp = Invoke-RestMethod -Uri 'https://api.github.com/user/repos' -Headers $headers -Method Post -Body ($body | ConvertTo-Json) -ErrorAction Stop
    Write-Host "Repository created: $($resp.full_name)" -ForegroundColor Green
} catch {
    if ($_.Exception.Response -ne $null) {
        $text = $_.Exception.Response.GetResponseStream() | %{ New-Object System.IO.StreamReader($_) } | %{ $_.ReadToEnd() }
        Write-Error "GitHub API error creating repo: $text"
    } else {
        Write-Error "Error creating repo: $_"
    }
    exit 1
}

# Ensure git is available
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "git is not installed or not in PATH. Please install Git for Windows and re-run this script."
    exit 1
}

# Initialize local git if needed
if (-not (Test-Path .git)) {
    git init
    Write-Host "Initialized local git repository." -ForegroundColor Yellow
}

# Create initial commit if none
$hasCommit = $false
try { git rev-parse --quiet --verify HEAD > $null; if ($LASTEXITCODE -eq 0) { $hasCommit = $true } } catch { $hasCommit = $false }
if (-not $hasCommit) {
    git add .
    git commit -m "Initial project import"
    Write-Host "Created initial commit." -ForegroundColor Yellow
}

# Add remote with embedded credentials for automated push (temporary)
$remoteUrlWithCreds = "https://$($authLogin):$($pat)@github.com/$($resp.full_name).git"
$remoteUrl = "https://github.com/$($resp.full_name).git"

# Remove existing origin if exists
try { git remote remove origin } catch {}

git remote add origin $remoteUrlWithCreds
Write-Host "Remote 'origin' set (temporary authenticated URL)." -ForegroundColor Yellow

# Push main branch (create main if needed)
try {
    git branch -M main
} catch {}

Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
$push = git push -u origin main
if ($LASTEXITCODE -ne 0) {
    Write-Error "Push failed. You may need to provide credentials interactively. Attempting one more push without embedded token..."
    # switch to non-credential URL and try interactive push
    git remote set-url origin $remoteUrl
    git push -u origin main
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Push still failed. Please run the following commands manually:\n git remote set-url origin $remoteUrl\n git push -u origin main"
        exit 1
    }
}

# Clean remote to remove embedded token
git remote set-url origin $remoteUrl
Write-Host "Push successful. Remote updated to non-authenticated URL." -ForegroundColor Green

Write-Host "Done. Repository is available at: $remoteUrl" -ForegroundColor Green
Write-Host "IMPORTANT: Revoke the PAT if it was intended for one-time use." -ForegroundColor Yellow

exit 0
