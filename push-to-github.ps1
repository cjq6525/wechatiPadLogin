param(
    [string]$Token,
    [string]$UserName = 'cjq6525',
    [string]$UserEmail
)

# 用法：.\push-to-github.ps1            （交互式粘贴 token，不回显、不进命令历史）
#       .\push-to-github.ps1 -Token xxx  （直接带 token，注意会留在历史里）

$ErrorActionPreference = 'Stop'
$git = 'D:\Tools\MinGit\cmd\git.exe'
$repo = Split-Path -Parent $MyInvocation.MyCommand.Path
$user = 'cjq6525'

if (-not (Test-Path $git)) { throw "找不到 git：$git，请先安装 MinGit 或 Git for Windows" }

if ([string]::IsNullOrWhiteSpace($Token)) {
    $sec = Read-Host -AsSecureString '粘贴 GitHub Personal Access Token（输入不回显）'
    $bstr = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec))
    $Token = $bstr.Trim()
}
if ($Token -like '*github_pat_*' -or $Token.Length -lt 20) { } # 仅做长度/格式提示，不校验

# 1. 凭据写入 ~/.git-credentials（credential.helper=store 会读它）
$credFile = Join-Path $env:USERPROFILE '.git-credentials'
$line = "https://${user}:${Token}@github.com"
$lines = @()
if (Test-Path $credFile) { $lines = Get-Content $credFile | Where-Object { $_ -notmatch '@github\.com$' } }
$lines += $line
$lines | Set-Content -Path $credFile -Encoding utf8 -NoNewline:$false
Write-Host "已写入凭据：$credFile" -ForegroundColor Green

# 2. 身份（避免提交作者显示 user@example.com）
& $git config --global user.name $UserName
if (-not [string]::IsNullOrWhiteSpace($UserEmail)) { & $git config --global user.email $UserEmail } else {
    Write-Host "未指定 -UserEmail，保留原提交邮箱；如需修正提交作者请先设置再 amend" -ForegroundColor Yellow
}

# 3. 代理（本机直连 GitHub 会被重置，走 v2rayN 的 HTTP 入站）
& $git config --global http.proxy 'http://127.0.0.1:10809'
& $git config --global credential.helper 'store'

# 4. 推送
Set-Location $repo
Write-Host "仓库：$repo" -ForegroundColor Cyan
& $git remote set-url origin 'https://github.com/cjq6525/wechatiPadLogin.git'
& $git push -u origin master
$code = $LASTEXITCODE
if ($code -ne 0) {
    Write-Host "推送失败（exit=$code）。常见原因：token 权限不足（需 repo 权限）、token 过期、仓库名不对" -ForegroundColor Red
    exit $code
}
Write-Host '推送成功' -ForegroundColor Green
