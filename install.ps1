# One-line installer for Terminal Mahjong (https://github.com/tui-game/mahjong)
# Downloads the prebuilt native Windows executable from GitHub Releases (no Python required).
#
# Usage:
#   irm https://raw.githubusercontent.com/tui-game/mahjong/main/install.ps1 | iex
$ErrorActionPreference = "Stop"

$Repo = "tui-game/mahjong"
$Asset = "mj-windows-x64.zip"
$Version = if ($env:MJ_VERSION) { $env:MJ_VERSION } else { "latest" }
$InstallDir = if ($env:MJ_INSTALL_DIR) { $env:MJ_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA "mj" }

if ($Version -eq "latest") {
    $Url = "https://github.com/$Repo/releases/latest/download/$Asset"
} else {
    $Url = "https://github.com/$Repo/releases/download/$Version/$Asset"
}

if ($env:MJ_MIRROR) {
    $Url = "$($env:MJ_MIRROR.TrimEnd('/'))/$Url"
}

$TmpDir = Join-Path ([System.IO.Path]::GetTempPath()) ("mj_install_" + [System.Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force -Path $TmpDir | Out-Null

try {
    $ZipPath = Join-Path $TmpDir $Asset
    Write-Host "==> 正在下载 $Asset..." -ForegroundColor Cyan
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath -UseBasicParsing

    Expand-Archive -Path $ZipPath -DestinationPath $TmpDir -Force
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null

    $TargetExe = Join-Path $InstallDir "mj.exe"
    Move-Item -Path (Join-Path $TmpDir "mj.exe") -Destination $TargetExe -Force

    $UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $PathParts = @()
    if ($UserPath) {
        $PathParts = $UserPath -split ";" | Where-Object { $_ -ne "" }
    }
    if ($PathParts -notcontains $InstallDir) {
        $NewUserPath = ($PathParts + $InstallDir) -join ";"
        [Environment]::SetEnvironmentVariable("Path", $NewUserPath, "User")
    }
    if (($env:Path -split ";") -notcontains $InstallDir) {
        $env:Path = "$InstallDir;$env:Path"
    }

    Write-Host ""
    Write-Host "安装成功: $TargetExe" -ForegroundColor Green
    Write-Host "推荐使用 Windows Terminal 运行：" -ForegroundColor Cyan
    Write-Host "  mj                         # 单机 4人推倒胡（1人+3AI）"
    Write-Host "  mj --online --name 你的昵称 # 公网 6 位房码约局（支持 AI 补位）"
    Write-Host "  mj --host --name 你的昵称   # 开设局域网麻将房"
    Write-Host "  mj --lan  --name 你的昵称   # 自动加入同局域网麻将房"
} finally {
    Remove-Item -Path $TmpDir -Recurse -Force -ErrorAction SilentlyContinue
}
