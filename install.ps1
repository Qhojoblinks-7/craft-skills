param(
  [string]$Scope = "global",
  [string]$RepoUrl = "https://github.com/Qhojoblink-7/craft-skills.git"
)

$ErrorActionPreference = "Stop"
$TmpDir = Join-Path $env:TEMP ("craft-skills-" + [guid]::NewGuid().ToString("N"))

try {
  git clone --depth 1 $RepoUrl $TmpDir | Out-Null

  if ($Scope -eq "project") {
    $Targets = @(
      ".agents\skills",
      ".claude\skills",
      ".cursor\skills",
      ".github\skills"
    )
  } else {
    $Targets = @(
      (Join-Path $HOME ".agents\skills"),
      (Join-Path $HOME ".claude\skills"),
      (Join-Path $HOME ".cursor\skills")
    )
  }

  $SkillDirs = Get-ChildItem -Path (Join-Path $TmpDir "skills") -Directory
  foreach ($base in $Targets) {
    New-Item -ItemType Directory -Force -Path $base | Out-Null
    foreach ($skill in $SkillDirs) {
      $dest = Join-Path $base $skill.Name
      if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
      Copy-Item -Recurse -Force $skill.FullName $dest
    }
  }

  Write-Host "Installed backend-intent-craft, frontend-alive-ia, and ui-visual-craft ($Scope scope)."
} finally {
  if (Test-Path $TmpDir) { Remove-Item -Recurse -Force $TmpDir }
}
