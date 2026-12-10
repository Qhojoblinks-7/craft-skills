param(
  [ValidateSet("web", "expo")]
  [string]$Platform = "web",
  [string]$ProjectPath = ".",
  [string]$SkillsRepo = $PSScriptRoot
)

$ErrorActionPreference = "Stop"

$TargetDir = (Resolve-Path $ProjectPath).Path
$LocalSkillsPath = Join-Path $SkillsRepo "skills"
$UseLocal = Test-Path $LocalSkillsPath

if (-not $UseLocal) {
  $RepoUrl = "https://github.com/Qhojoblinks-7/craft-skills.git"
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

  # 3. Scaffold starter specification contracts (PRD.md & API_CONTRACT.md)
  $PrdPath = Join-Path $TargetDir "PRD.md"
  if (-not (Test-Path $PrdPath)) {
    @'
# Product Requirements Document (PRD)

## 1. Problem & Research Rationale
- **Core Problem:** What user or operational bottleneck does this solve?
- **Why This Solution:** Why is this simpler and more reliable than alternatives?
- **Non-Goals:** What are we intentionally leaving out of v1 to keep cognitive load low?

## 2. Information Architecture (IA) & User Flows
- **Primary User Goal:** What must be clear within 2 seconds of opening the app?
- **Core Screens & Hierarchy:** List primary views, grouped tasks, and progressive disclosure boundaries.

## 3. Functional Requirements
- [ ] Feature 1 (acceptance criteria + edge cases)
- [ ] Feature 2 (acceptance criteria + edge cases)
'@ | Set-Content -Encoding UTF8 $PrdPath
    Write-Host "Created starter PRD.md" -ForegroundColor Cyan
  }

  $ApiContractPath = Join-Path $TargetDir "API_CONTRACT.md"
  if (-not (Test-Path $ApiContractPath)) {
    @'
# API Contract

## Base Conventions
- **Base URL:** `/api/v1`
- **Auth:** Bearer token / session header
- **Error Envelope:** `{"detail": "Human-readable message", "code": "machine_error_code"}`

## Endpoints

### `GET /api/v1/resource/`
- **Intent:** What read query (`selectors.py`) backs this endpoint?
- **Response (`200 OK`):**
```json
{
  "results": []
}

POST /api/v1/resource/
Intent: What atomic service (services.py) handles this write?

Request Body:

JSON
{}
Response (201 Created):

JSON
{}
'@ | Set-Content -Encoding UTF8 $ApiContractPath
Write-Host "Created starter API_CONTRACT.md" -ForegroundColor Cyan
}

Write-Host "Initialized '$TargetDir' ($Platform) with craft-skills, styling tokens, and specification contracts." -ForegroundColor Green
} finally {
if ((-not $UseLocal) -and (Test-Path $TmpDir)) {
Remove-Item -Recurse -Force $TmpDir
}
}


---

### 4. Paste into `init-project.sh` (macOS / Linux Companion Script)

Replace `Qhojoblink-7` with your GitHub username.

```bash
#!/usr/bin/env bash
set -euo pipefail

PLATFORM="${1:-web}"
PROJECT_PATH="${2:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_URL="${CRAFT_SKILLS_REPO:-https://github.com/Qhojoblink-7/craft-skills.git}"

if [[ "$PLATFORM" != "web" && "$PLATFORM" != "expo" ]]; then
  echo "Usage: $0 [web|expo] [project_path]" >&2
  exit 1
fi

mkdir -p "$PROJECT_PATH"
TARGET_DIR="$(cd "$PROJECT_PATH" && pwd)"
TMP_DIR=""

cleanup() {
  if [[ -n "$TMP_DIR" && -d "$TMP_DIR" ]]; then
    rm -rf "$TMP_DIR"
  fi
}
trap cleanup EXIT

if [[ -d "$SCRIPT_DIR/skills" ]]; then
  SOURCE_ROOT="$SCRIPT_DIR"
else
  TMP_DIR="$(mktemp -d)"
  git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo" >/dev/null 2>&1
  SOURCE_ROOT="$TMP_DIR/repo"
fi

# 1. Install skills into project-level agent folders
TARGETS=(
  "$TARGET_DIR/.agents/skills"
  "$TARGET_DIR/.claude/skills"
  "$TARGET_DIR/.cursor/skills"
  "$TARGET_DIR/.github/skills"
)

for base in "${TARGETS[@]}"; do
  mkdir -p "$base"
  for skill_dir in "$SOURCE_ROOT/skills/"*; do
    skill_name="$(basename "$skill_dir")"
    rm -rf "$base/$skill_name"
    cp -R "$skill_dir" "$base/$skill_name"
  done
done

# 2. Copy dedicated styling file
ASSETS_DIR="$SOURCE_ROOT/skills/ui-visual-craft/assets"
if [[ "$PLATFORM" == "web" ]]; then
  mkdir -p "$TARGET_DIR/src/styles"
  cp "$ASSETS_DIR/craft-theme.css" "$TARGET_DIR/src/styles/craft-theme.css"
  echo "Copied craft-theme.css -> src/styles/craft-theme.css"
else
  mkdir -p "$TARGET_DIR/src/theme"
  cp "$ASSETS_DIR/craftTokens.js" "$TARGET_DIR/src/theme/craftTokens.js"
  echo "Copied craftTokens.js -> src/theme/craftTokens.js"
fi

# 3. Scaffold PRD.md and API_CONTRACT.md if missing
if [[ ! -f "$TARGET_DIR/PRD.md" ]]; then
  cat << 'EOF' > "$TARGET_DIR/PRD.md"
# Product Requirements Document (PRD)

## 1. Problem & Research Rationale
- **Core Problem:** What user or operational bottleneck does this solve?
- **Why This Solution:** Why is this simpler and more reliable than alternatives?
- **Non-Goals:** What are we intentionally leaving out of v1 to keep cognitive load low?

## 2. Information Architecture (IA) & User Flows
- **Primary User Goal:** What must be clear within 2 seconds of opening the app?
- **Core Screens & Hierarchy:** List primary views, grouped tasks, and progressive disclosure boundaries.

## 3. Functional Requirements
- [ ] Feature 1 (acceptance criteria + edge cases)
- [ ] Feature 2 (acceptance criteria + edge cases)
EOF
  echo "Created starter PRD.md"
fi

if [[ ! -f "$TARGET_DIR/API_CONTRACT.md" ]]; then
  cat << 'EOF' > "$TARGET_DIR/API_CONTRACT.md"
# API Contract

## Base Conventions
- **Base URL:** `/api/v1`
- **Auth:** Bearer token / session header
- **Error Envelope:** `{"detail": "Human-readable message", "code": "machine_error_code"}`

## Endpoints

### `GET /api/v1/resource/`
- **Intent:** What read query (`selectors.py`) backs this endpoint?
- **Response (`200 OK`):**
```json
{
  "results": []
}
POST /api/v1/resource/
Intent: What atomic service (services.py) handles this write?

Request Body:

JSON
{}
Response (201 Created):

JSON
{}
EOF
echo "Created starter API_CONTRACT.md"
fi

echo "Initialized '$TARGET_DIR' ($PLATFORM) with craft-skills, styling tokens, and specification contracts."


---

### 5. Validate, Commit & Push Everything

Run your validator and commit all the new files to Git:

```powershell
.\scripts\validate-skills.ps1
git add .
git commit -m "feat: add MIT license, cross-platform init scripts, and spec contract temp
