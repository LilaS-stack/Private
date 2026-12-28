$ErrorActionPreference = "Stop"

$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$LogFile = Join-Path $RepoDir "sync.log"
$TargetRoot = Join-Path $env:USERPROFILE ".gemini\config\skills"
$Skills = @("video-shooting-craft", "video-editing-craft", "video-color-craft")

function Write-Log([string]$Message) {
    $line = "[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $Message
    Write-Host $line
    Add-Content -Path $LogFile -Value $line -Encoding UTF8
}

function Get-GitProxyArgs {
    try {
        $inet = Get-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings' -ErrorAction SilentlyContinue
        if ($inet -and $inet.ProxyEnable -eq 1 -and $inet.ProxyServer) {
            $proxy = $inet.ProxyServer
            if ($proxy -notmatch '^[a-zA-Z]+://') {
                $proxy = "http://$proxy"
            }
            return @("-c", "http.proxy=$proxy", "-c", "https.proxy=$proxy")
        }
        return @("-c", "http.proxy=", "-c", "https.proxy=")
    } catch {
        return @()
    }
}

Write-Log "Starting sync for video-craft-skills..."
Push-Location $RepoDir
try {
    $pulled = $false
    for ($attempt = 1; $attempt -le 3; $attempt++) {
        $gitProxyArgs = Get-GitProxyArgs
        $output = & git @gitProxyArgs pull --ff-only 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Log ("git pull succeeded (attempt {0}): {1}" -f $attempt, ($output -join " | "))
            $pulled = $true
            break
        }
        Write-Log ("git pull attempt {0} failed: {1}" -f $attempt, ($output -join " | "))
        if ($attempt -lt 3) {
            Start-Sleep -Seconds 15
        }
    }
    if (-not $pulled) {
        throw "git pull failed after 3 attempts"
    }
} finally {
    Pop-Location
}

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
    Write-Log "Synced $skill -> $dst"
}

Write-Log "Sync complete."
