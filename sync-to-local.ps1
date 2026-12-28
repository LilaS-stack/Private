$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetRoot = Join-Path $env:USERPROFILE ".gemini\config\skills"
$Skills = @("video-shooting-craft", "video-editing-craft")

# Detect active Windows system proxy (handles dynamic proxy ports cleanly)
$gitProxyArgs = @()
try {
    $inet = Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction SilentlyContinue
    if ($inet -and $inet.ProxyEnable -eq 1 -and $inet.ProxyServer) {
        $proxy = $inet.ProxyServer
        if ($proxy -notmatch '^[a-zA-Z]+://') {
            $proxy = "http://$proxy"
        }
        $gitProxyArgs = @("-c", "http.proxy=$proxy", "-c", "https.proxy=$proxy")
    } else {
        $gitProxyArgs = @("-c", "http.proxy=", "-c", "https.proxy=")
    }
} catch {
    # Fallback to git's configured proxy settings
}

Write-Host "[1/2] Pulling latest updates from GitHub..."
Push-Location $RepoDir
try {
    & git @gitProxyArgs pull --ff-only
    if ($LASTEXITCODE -ne 0) {
        throw "git pull failed with exit code $LASTEXITCODE"
    }
} finally {
    Pop-Location
}

Write-Host "[2/2] Syncing skills to $TargetRoot..."
foreach ($skill in $Skills) {
    $src = Join-Path $RepoDir "skills\$skill"
    $dst = Join-Path $TargetRoot $skill
    if (-not (Test-Path $src)) {
        throw "Source skill directory not found: $src"
    }
    New-Item -ItemType Directory -Force -Path $dst | Out-Null
    & robocopy $src $dst /MIR /NFL /NDL /NJH /NJS /NC /NS | Out-Null
    if ($LASTEXITCODE -ge 8) {
        throw "robocopy failed for $skill with exit code $LASTEXITCODE"
    }
    Write-Host "  Synced $skill"
}

Write-Host "Done! Local skills are up to date."
