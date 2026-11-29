# Sync the repo into the DSH runtime skill directory.
# Fallback for when a junction cannot be created (the live directory is held open by DSH).
param(
    [string]$Repo = "D:\xjl\program\dsh-superagent\three-tier",
    [string]$Live = "$env:USERPROFILE\.dsh\skills\three-tier"
)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $Live)) { New-Item -ItemType Directory -Force $Live | Out-Null }
New-Item -ItemType Directory -Force "$Live\references" | Out-Null

Copy-Item "$Repo\SKILL.md" "$Live\SKILL.md" -Force
Get-ChildItem "$Repo\references" -Filter *.md |
    Where-Object { $_.Name -ne 'deploy-models.md' -and $_.Name -ne 'deploy-models.example.md' } |
    ForEach-Object { Copy-Item $_.FullName "$Live\references\" -Force }

# deploy-models.md stays live-only (real local config); repo copy is gitignored/example.
Write-Host "synced: $Repo -> $Live"
