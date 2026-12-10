param(
  [ValidateSet("web", "expo")]
  [string]$Platform = "web",
  [string]$ProjectPath = ".",
  [string]$SkillsRepo = $PSScriptRoot
)

$ErrorActionPreference = "Stop"

# Resolve target project directory
$TargetDir = (Resolve-Path $ProjectPath).Path

# If -SkillsRepo wasn't passed and $PSScriptRoot doesn't contain skills/, fall back to remote GitHub URL
$LocalSkillsPath = Join-Path $SkillsRepo "skills"
$UseLocal = Test-Path $LocalSkillsPath

if (-not $UseLocal) {
  $RepoUrl = "https://github.com/Qhojoblink-7/craft-skills.git"
  $TmpDir = Join-Path $env:TEMP ("craft-skills-init-" + [guid]::NewGuid().ToString("N"))
  git clone --depth 1 $RepoUrl $TmpDir | Out-Null
  $SourceRoot = $TmpDir
} else {
  $SourceRoot = $SkillsRepo
}

try {
  # 1. Install all skills into project-level agent folders
  $AgentTargets = @(
    (Join-Path $TargetDir ".agents\skills"),
    (Join-Path $TargetDir ".claude\skills"),
    (Join-Path $TargetDir ".cursor\skills"),
    (Join-Path $TargetDir ".github\skills")
  )

  $SkillDirs = Get-ChildItem -Path (Join-Path $SourceRoot "skills") -Directory
  foreach ($base in $AgentTargets) {
    New-Item -ItemType Directory -Force -Path $base | Out-Null
    foreach ($skill in $SkillDirs) {
      $dest = Join-Path $base $skill.Name
      if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
      Copy-Item -Recurse -Force $skill.FullName $dest
    }
  }

  # 2. Copy the dedicated styling file based on platform
  $AssetsDir = Join-Path $SourceRoot "skills\ui-visual-craft\assets"

  if ($Platform -eq "web") {
    $StylesDest = Join-Path $TargetDir "src\styles"
    New-Item -ItemType Directory -Force -Path $StylesDest | Out-Null
    Copy-Item -Force (Join-Path $AssetsDir "craft-theme.css") (Join-Path $StylesDest "craft-theme.css")
    Write-Host "Copied craft-theme.css -> src\styles\craft-theme.css" -ForegroundColor Cyan
  } else {
    $ThemeDest = Join-Path $TargetDir "src\theme"
    New-Item -ItemType Directory -Force -Path $ThemeDest | Out-Null
    Copy-Item -Force (Join-Path $AssetsDir "craftTokens.js") (Join-Path $ThemeDest "craftTokens.js")
    Write-Host "Copied craftTokens.js -> src\theme\craftTokens.js" -ForegroundColor Cyan
  }

  Write-Host "Initialized '$TargetDir' ($Platform) with backend-intent-craft, frontend-alive-ia, and ui-visual-craft." -ForegroundColor Green
} finally {
  if ((-not $UseLocal) -and (Test-Path $TmpDir)) {
    Remove-Item -Recurse -Force $TmpDir
  }
}
