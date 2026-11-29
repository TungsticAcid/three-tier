# Replace the DSH runtime skill directory with a junction to this repo.
# Close DSH first, then run: powershell -ExecutionPolicy Bypass -File scripts\install-junction.ps1
param(
    [string]$Repo = "D:\xjl\program\dsh-superagent\three-tier",
    [string]$Live = "$env:USERPROFILE\.dsh\skills\three-tier"
)

$ErrorActionPreference = "Stop"
$item = Get-Item $Live -ErrorAction SilentlyContinue
if ($item -and $item.LinkType) { Write-Host "already a junction: $Live -> $($item.Target)"; exit 0 }

# Keep the live deploy-models.md (real local config) in the repo working tree first.
if (Test-Path "$Live\references\deploy-models.md") {
    Copy-Item "$Live\references\deploy-models.md" "$Repo\references\deploy-models.md" -Force
}

$bak = "$Live.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
if (Test-Path $Live) { Rename-Item $Live $bak }
cmd /c mklink /J "$Live" "$Repo" | Out-Null

$after = Get-Item $Live
if (-not $after.LinkType) { throw "junction creation failed: $Live" }
if (-not (Test-Path "$Live\SKILL.md")) { throw "junction exists but SKILL.md is unreadable" }
Write-Host "OK: $Live -> $($after.Target)"
Write-Host "backup: $bak (delete after verification)"
