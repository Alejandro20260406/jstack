# Windows 一键同步脚本：将个人通用 Skill 总库与极简全局规则同步至 Antigravity / Claude Code / Codex
# 安全特性：仅管理指向本总库的目录联接（Junction），绝不删除 Codex 内置的 .system 等原生目录。

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsSource = Join-Path $RepoRoot "skills"
$GlobalRulesSource = Join-Path $RepoRoot "global-rules\AGENTS.md"

$Targets = @(
    @{ Name = "Antigravity"; SkillsDir = Join-Path $env:USERPROFILE ".gemini\config\skills"; RulesFile = Join-Path $env:USERPROFILE ".gemini\AGENTS.md" },
    @{ Name = "Claude Code"; SkillsDir = Join-Path $env:USERPROFILE ".claude\skills";        RulesFile = Join-Path $env:USERPROFILE ".claude\CLAUDE.md" },
    @{ Name = "Codex";       SkillsDir = Join-Path $env:USERPROFILE ".codex\skills";         RulesFile = Join-Path $env:USERPROFILE ".codex\AGENTS.md" }
)

$ValidSkills = Get-ChildItem -Path $SkillsSource -Directory | Select-Object -ExpandProperty Name

foreach ($t in $Targets) {
    # 1. Sync Global Rules file
    $rulesParent = Split-Path -Parent $t.RulesFile
    if (!(Test-Path $rulesParent)) { New-Item -ItemType Directory -Force -Path $rulesParent | Out-Null }
    Copy-Item -Path $GlobalRulesSource -Destination $t.RulesFile -Force

    # 2. Ensure target skills dir exists
    if (!(Test-Path $t.SkillsDir)) { New-Item -ItemType Directory -Force -Path $t.SkillsDir | Out-Null }

    # 3. Prune stale junctions that point inside $SkillsSource but were deleted from repo
    Get-ChildItem -Path $t.SkillsDir -Force -ErrorAction SilentlyContinue | ForEach-Object {
        if ($_.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            $linkTarget = ($_.Target | Select-Object -First 1)
            if ($linkTarget -and ($linkTarget -like "$SkillsSource*") -and ($ValidSkills -notcontains $_.Name)) {
                cmd /c rmdir "$($_.FullName)" | Out-Null
                Write-Output "[$($t.Name)] Removed stale skill link: $($_.Name)"
            }
        }
    }

    # 4. Create / verify NTFS Directory Junction for each skill in repo
    foreach ($skillName in $ValidSkills) {
        $srcDir = Join-Path $SkillsSource $skillName
        $dstDir = Join-Path $t.SkillsDir $skillName
        if (Test-Path $dstDir) {
            $item = Get-Item -Path $dstDir -Force
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                cmd /c rmdir "$dstDir" | Out-Null
            } else {
                Write-Warning "[$($t.Name)] Skipped non-junction existing folder: $dstDir"
                continue
            }
        }
        cmd /c mklink /J "$dstDir" "$srcDir" | Out-Null
    }

    Write-Output "[$($t.Name)] Synced rules + $($ValidSkills.Count) skills -> $($t.SkillsDir)"
}
