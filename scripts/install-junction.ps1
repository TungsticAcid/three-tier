# 把 DSH 运行时技能目录改成指向本仓库的 junction（需先关闭 DSH）
# 关闭 DSH 后运行：pwsh -File scripts\install-junction.ps1
param(
    [string]$Repo = "D:\xjl\program\dsh-superagent\three-tier",
    [string]$Live = "$env:USERPROFILE\.dsh\skills\three-tier"
)

$ErrorActionPreference = "Stop"
$item = Get-Item $Live -ErrorAction SilentlyContinue
if ($item -and $item.LinkType) { Write-Host "already a junction: $Live -> $($item.Target)"; exit 0 }

# 1) 先把运行时真实配置带回仓库（仓库里这份是 gitignore 的）
if (Test-Path "$Live\references\deploy-models.md") {
    Copy-Item "$Live\references\deploy-models.md" "$Repo\references\deploy-models.md" -Force
}

# 2) 备份并替换为 junction
$bak = "$Live.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
if (Test-Path $Live) { Rename-Item $Live $bak }
cmd /c mklink /J "$Live" "$Repo" | Out-Null

# 3) 验证
$after = Get-Item $Live
if (-not $after.LinkType) { throw "junction 创建失败：$Live" }
if (-not (Test-Path "$Live\SKILL.md")) { throw "junction 生效但读不到 SKILL.md" }
Write-Host "OK: $Live -> $($after.Target)"
Write-Host "备份: $bak（确认无误后可删除）"
