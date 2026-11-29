# 把仓库内容同步到 DSH 运行时技能目录
# 用途：不能做 junction 时的替代方案（DSH 运行时目录被占用，无法重命名）
param(
    [string]$Repo = "D:\xjl\program\dsh-superagent\three-tier",
    [string]$Live = "$env:USERPROFILE\.dsh\skills\three-tier"
)

$ErrorActionPreference = "Stop"
if (-not (Test-Path $Live)) { New-Item -ItemType Directory -Force $Live | Out-Null }
New-Item -ItemType Directory -Force "$Live\references" | Out-Null

Copy-Item "$Repo\SKILL.md" "$Live\SKILL.md" -Force
Get-ChildItem "$Repo\references" -Filter *.md |
    Where-Object { $_.Name -notin @('deploy-models.md', 'deploy-models.example.md') } |
    ForEach-Object { Copy-Item $_.FullName "$Live\references\" -Force }

# deploy-models.md 只保留运行时那一份（含本机真实配置），仓库里的模板不覆盖它
Write-Host "synced: $Repo -> $Live"
