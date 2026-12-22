<#
.SYNOPSIS
  一键运行 Ikaleio/dubias (lmfpd) 进行本地 Codex 订阅模型或第三方 API 指纹验真。
  纯只读探测，绝不修改 config.toml，也不关闭正在运行中的 Codex 桌面版。
#>
param(
    [ValidateSet("codex", "api")]
    [string]$Mode = "codex",
    [string]$Model = "",
    [string]$Effort = "low",
    [int]$Rounds = 1,
    [switch]$Tokenizer,
    [string]$BaseUrl = "",
    [string]$ApiKey = "",
    [string]$Api = "responses",
    [string]$CodexPath = "",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

function Find-NativeCodexExe {
    param([string]$ExplicitPath)
    if ($ExplicitPath -and (Test-Path $ExplicitPath)) { return $ExplicitPath }

    $candidates = @()

    # 1. Codex Desktop managed bin (pick newest modified native binary)
    $binRoot = Join-Path $env:LOCALAPPDATA "OpenAI\Codex\bin"
    if (Test-Path $binRoot) {
        $candidates += Get-ChildItem -Path $binRoot -Filter "codex.exe" -Recurse -Depth 3 -ErrorAction SilentlyContinue
    }

    # 2. WindowsApps Codex package resources
    $pkg = Get-AppxPackage -Name "*Codex*" -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($pkg -and $pkg.InstallLocation) {
        $resExe = Join-Path $pkg.InstallLocation "app\resources\codex.exe"
        if (Test-Path $resExe) { $candidates += Get-Item $resExe }
    }

    # 3. Sandbox fallback
    $sbExe = Join-Path $env:USERPROFILE ".codex\.sandbox-bin\codex.exe"
    if (Test-Path $sbExe) { $candidates += Get-Item $sbExe }

    $best = $candidates | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($best) { return $best.FullName }
    return $null
}

function Get-DefaultCodexModel {
    $cfgPath = Join-Path $env:USERPROFILE ".codex\config.toml"
    if (Test-Path $cfgPath) {
        $line = Get-Content $cfgPath -ErrorAction SilentlyContinue | Select-String -Pattern '^\s*model\s*=\s*"([^"]+)"' | Select-Object -First 1
        if ($line -and $line.Matches.Count -gt 0) {
            return $line.Matches[0].Groups[1].Value
        }
    }
    return ""
}

$argsList = @("--yes", "lmfpd@latest")

if ($Mode -eq "codex") {
    $exe = Find-NativeCodexExe -ExplicitPath $CodexPath
    if (-not $exe) {
        Write-Error "未在本机找到原生 codex.exe（Windows 下不支持 npm 的 .cmd 封装）。请传入 -CodexPath 指定路径。"
        exit 1
    }
    if (-not $Model) {
        $Model = Get-DefaultCodexModel
    }
    if (-not $Model) {
        Write-Error "未指定 -Model，且未能从 ~/.codex/config.toml 读取默认模型名。"
        exit 1
    }
    $argsList += @("--codex-cli-path", $exe, "-m", $Model)
    if ($Effort) { $argsList += @("-e", $Effort) }
} else {
    if (-not $BaseUrl -or -not $ApiKey -or -not $Model) {
        Write-Error "API 模式必须提供 -BaseUrl、-ApiKey 和 -Model。"
        exit 1
    }
    $argsList += @("-b", $BaseUrl, "-k", $ApiKey, "-m", $Model, "-a", $Api)
    if ($Effort) { $argsList += @("-e", $Effort) }
}

if ($Rounds -gt 1) { $argsList += @("-n", "$Rounds") }
if ($Tokenizer) { $argsList += "--tokenizer" }
$argsList += "--json"

if ($DryRun) {
    $safeArgs = @()
    $maskNext = $false
    foreach ($a in $argsList) {
        if ($maskNext) { $safeArgs += "***REDACTED***"; $maskNext = $false }
        elseif ($a -eq "-k") { $safeArgs += $a; $maskNext = $true }
        else { $safeArgs += $a }
    }
    Write-Output "DRY_RUN_OK"
    Write-Output "MODE=$Mode"
    Write-Output "MODEL=$Model"
    if ($Mode -eq "codex") { Write-Output "CODEX_EXE=$exe" }
    Write-Output ("CMD=npx.cmd " + ($safeArgs -join " "))
    exit 0
}

& npx.cmd @argsList
exit $LASTEXITCODE
