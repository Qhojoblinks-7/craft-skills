param(
  [string]$SkillsRoot = "skills"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $SkillsRoot)) {
  Write-Error "Skills directory '$SkillsRoot' not found. Run this script from the repository root."
  exit 1
}

$SkillDirs = Get-ChildItem -Path $SkillsRoot -Directory
if ($SkillDirs.Count -eq 0) {
  Write-Error "No skill directories found inside '$SkillsRoot'."
  exit 1
}

$Errors = @()

foreach ($dir in $SkillDirs) {
  $skillFile = Join-Path $dir.FullName "SKILL.md"
  $dirName = $dir.Name

  if (-not (Test-Path $skillFile)) {
    $Errors += "[$dirName] Missing SKILL.md"
    continue
  }

  $raw = Get-Content -Path $skillFile -Raw -Encoding UTF8

  # 1. Verify YAML frontmatter block at top of file
  if ($raw -notmatch "(?s)\A---\r?\n(.*?)\r?\n---") {
    $Errors += "[$dirName] Missing or malformed YAML frontmatter (--- ... ---) at top of SKILL.md"
    continue
  }

  $frontmatter = $Matches[1]

  # 2. Extract and validate 'name'
  if ($frontmatter -match "(?m)^name:\s*(.+)$") {
    $yamlName = $Matches[1].Trim().Trim('"').Trim("'")
    if ([string]::IsNullOrWhiteSpace($yamlName)) {
      $Errors += "[$dirName] Frontmatter 'name' is empty"
    } elseif ($yamlName -ne $dirName) {
      $Errors += "[$dirName] Frontmatter name '$yamlName' does not match folder name '$dirName'"
    }
  } else {
    $Errors += "[$dirName] Missing required frontmatter key: 'name'"
  }

  # 3. Extract and validate 'description'
  if ($frontmatter -match "(?m)^description:\s*(.+)$") {
    $yamlDesc = $Matches[1].Trim().Trim('"').Trim("'")
    if ($yamlDesc.Length -lt 20) {
      $Errors += "[$dirName] Frontmatter 'description' is too short (minimum 20 characters)"
    }
  } else {
    $Errors += "[$dirName] Missing required frontmatter key: 'description'"
  }

  # 4. Verify required Markdown headings in body
  $body = $raw -replace "(?s)\A---\r?\n.*?\r?\n---\r?\n?", ""

  if ($body -notmatch "(?m)^#\s+.+") {
    $Errors += "[$dirName] Missing top-level '# Title' heading"
  }

  if ($body -notmatch "(?m)^##\s+Core\s+(Philosophy|Styling Philosophy)") {
    $Errors += "[$dirName] Missing '## Core Philosophy' (or '## Core Styling Philosophy') section"
  }

  if ($body -notmatch "(?m)^##\s+.*Checklist") {
    $Errors += "[$dirName] Missing a '## ... Checklist' review section"
  }
}

if ($Errors.Count -gt 0) {
  Write-Host "`nValidation failed with $($Errors.Count) error(s):" -ForegroundColor Red
  foreach ($err in $Errors) {
    Write-Host "  - $err" -ForegroundColor Red
  }
  exit 1
}

Write-Host "All $($SkillDirs.Count) skills passed validation successfully!" -ForegroundColor Green
exit 0