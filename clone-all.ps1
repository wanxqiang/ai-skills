param(
    [string]$Target = "D:\GitHub十大开源AI神器",
    [string[]]$Only = @(),
    [switch]$Direct
)

$ErrorActionPreference = "Stop"

# Keep this file ASCII-only: Windows PowerShell 5.1 reads UTF-8 without BOM as ANSI.

$repos = @(
    @{ Id = "01";  Name = "OpenClaw";      Url = "https://github.com/openclaw/openclaw" },
    @{ Id = "02";  Name = "REA";           Url = "https://github.com/morluto/rea" },
    @{ Id = "03";  Name = "PhotoCraft";    Url = "https://github.com/storytold/photocraft" },
    @{ Id = "04";  Name = "UI-UX-Pro-Max"; Url = "https://github.com/nextlevelbuilder/ui-ux-pro-max-skill" },
    @{ Id = "05";  Name = "ACE-Step-1.5";  Url = "https://github.com/ACE-Music/ACE-Step-1.5" },
    @{ Id = "06";  Name = "Z-Image";       Url = "https://github.com/Tongyi-MAI/Z-Image" },
    @{ Id = "07";  Name = "HyperFrames";   Url = "https://github.com/heygen-com/hyperframes" },
    @{ Id = "08";  Name = "MiniMax-H3";    Url = "https://github.com/MiniMax-AI/MiniMax-H3" },
    @{ Id = "08b"; Name = "WanGP";         Url = "https://github.com/deepbeepmeep/WanGP" },
    @{ Id = "09";  Name = "VoiceStudio";   Url = "https://github.com/debpalash/VoiceStudio" },
    @{ Id = "10";  Name = "PPT-Master";    Url = "https://github.com/hugohe3/ppt-master" }
)

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "[error] git not found. Install Git first: https://git-scm.com/download/win"
    exit 1
}

if (-not (Test-Path -LiteralPath $Target)) {
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
}

$failed = @()
foreach ($r in $repos) {
    if ($Only.Count -gt 0 -and ($Only -notcontains $r.Id)) { continue }

    $dest = Join-Path $Target ("{0}-{1}" -f $r.Id, $r.Name)
    if (Test-Path -LiteralPath (Join-Path $dest ".git")) {
        Write-Host "[skip] $($r.Name) already exists: $dest"
        continue
    }

    $urls = if ($Direct) {
        @($r.Url + ".git")
    } else {
        @("https://gh-proxy.com/" + $r.Url + ".git", $r.Url + ".git")
    }

    $ok = $false
    foreach ($u in $urls) {
        Write-Host "[clone] $($r.Name) <- $u"
        & git -c core.longpaths=true clone --depth 1 --quiet $u $dest
        if ($LASTEXITCODE -eq 0) { $ok = $true; break }
        Write-Host "[retry] $($r.Name) failed, trying next URL..."
        if (Test-Path -LiteralPath $dest) { Remove-Item -LiteralPath $dest -Recurse -Force }
    }

    if ($ok) {
        Write-Host "[ok]    $($r.Name)"
    } else {
        $failed += $r.Name
        Write-Host "[fail]  $($r.Name)"
    }
}

if ($failed.Count -gt 0) {
    Write-Host ""
    Write-Host "[done] Finished with failures: $($failed -join ', ')"
    exit 1
}
Write-Host ""
Write-Host "[done] All selected repositories downloaded to: $Target"
