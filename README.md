Here is a complete, well-structured `README.md` that explains the philosophy behind `craft-skills`, how each skill works, what files are included, and how anyone can install or initialize a project with it.

Replace `Qhojoblink-7` with your GitHub username before pasting it into `README.md`.

```markdown
# Craft Skills

[![Validate Craft Skills](https://github.com/Qhojoblink-7/craft-skills/actions/workflows/validate.yml/badge.svg)](https://github.com/Qhojoblink-7/craft-skills/actions/workflows/validate.yml)

**Craft Skills** is an installable library of AI agent skills built around intentional software engineering: **research before code, low cognitive load, clean architectural boundaries, Information Architecture (IA), Human-Computer Interaction (HCI), alive UI feedback, and crisp light/dark surface depth.**

Instead of letting AI assistants generate bloated files, mystery abstractions, TypeScript boilerplate, or flat gray screens, these skills act as an architectural contract across your editor and CLI agents.

---

## Core Philosophy

Every skill in this repository is anchored in five engineering principles:

1. **Research Before Implementation ("Why Before How"):** Features, endpoints, and abstractions must earn their complexity by solving a concrete user or system problem—with clear trade-offs stated upfront.
2. **Low Cognitive Load:** Both the codebase and the user interface stay uncluttered. Functions do one clear job, screens reveal complexity progressively, and non-obvious logic documents *why* it exists.
3. **Strict Architectural Boundaries:** Reads are separated from writes on the backend; server state is separated from client UI state on the frontend; styling tokens live in dedicated theme files rather than inline magic values.
4. **Information Architecture (IA) & HCI:** Interfaces follow human mental models and task flows, giving immediate, tactile feedback (loading skeletons, pending states, clear recovery paths) and snappy, purposeful motion.
5. **Crispness & Physical Depth:** UIs use razor-sharp `1px` borders, 4-tier surface elevation, top-edge light highlights, and a strict **60-30-10** color hierarchy across both **Crisp Light** and **Crisp Dark** modes.

---

## Included Skills

| Skill | Focus Area | Key Standards Enforced |
| :--- | :--- | :--- |
| **`backend-intent-craft`** | Backend Architecture & APIs | Research-backed feature rationale, low cognitive load, fail-fast validation, atomic transactions, and strict Django/DRF module separation (`models.py`, `selectors.py`, `services.py`, `serializers.py`, `views.py`, `urls.py`) or BaaS service isolation. |
| **`frontend-alive-ia`** | Frontend IA, HCI & State | Information Architecture, progressive disclosure, immediate HCI feedback loops, purposeful motion (`120ms–200ms`), pure ES6+ `.js`/`.jsx` (zero TypeScript), and strict TanStack Query vs. Zustand state boundaries. |
| **`ui-visual-craft`** | Visual System & Depth | Dedicated token files (`craft-theme.css` & `craftTokens.js`), Crisp Light & Crisp Dark parity, 4 elevation tiers (`base`, `raised`, `overlay`, `sunken`), 60-30-10 color hierarchy, and intentional multi-stop gradients. |

---

## Repository Structure

```text
craft-skills/
├── README.md
├── install.ps1                                      # Windows PowerShell installer (global or project)
├── install.sh                                       # macOS / Linux Bash installer (global or project)
├── init-project.ps1                                 # Bootstrap a new web or Expo app + copy theme tokens
├── .github/
│   └── workflows/
│       └── validate.yml                             # CI workflow validating all SKILL.md files on push
├── scripts/
│   └── validate-skills.ps1                          # Frontmatter, folder-parity, and section validator
└── skills/
    ├── backend-intent-craft/
    │   ├── SKILL.md
    │   └── references/
    │       └── research-and-architecture.md
    ├── frontend-alive-ia/
    │   ├── SKILL.md
    │   └── references/
    │       └── ia-hci-playbook.md
    └── ui-visual-craft/
        ├── SKILL.md
        └── assets/
            ├── craft-theme.css                      # Web CSS depth tokens & tactile surface classes
            └── craftTokens.js                       # React Native / Expo light & dark JS tokens

```

---

## Quick Installation

Install all three skills globally (across every project on your machine) or locally inside a single repository. Compatible with **Kilocode**, **Claude Code**, **Cursor**, **GitHub Copilot**, and any agent supporting `.agents/skills/`.

### Option 1: Via `skills` CLI

```bash
npx skills add Qhojoblink-7/craft-skills

```

### Option 2: Windows (PowerShell)

```powershell
# Install globally for all projects
irm [https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.ps1](https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.ps1) | iex

# Install into the current project only
& ([scriptblock]::Create((irm [https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.ps1](https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.ps1)))) -Scope project

```

### Option 3: macOS / Linux (Bash)

```bash
# Install globally for all projects
bash <(curl -fsSL [https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.sh](https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.sh))

# Install into the current project only
bash <(curl -fsSL [https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.sh](https://raw.githubusercontent.com/Qhojoblink-7/craft-skills/main/install.sh)) project

```

---

## Starting a New Web or Expo Project

Use `init-project.ps1` to install the skills into a new project *and* automatically copy the dedicated styling token file into `src/`:

### Web (React / Vite / Tailwind)

```powershell
.\init-project.ps1 -Platform web -ProjectPath "C:\path\to\your-web-app"

```

This copies `craft-theme.css` into `src/styles/craft-theme.css`. Import it in your entry file (`src/main.jsx` or `src/index.css`) to unlock `.craft-canvas`, `.craft-card`, `.craft-well`, `.craft-overlay`, and all light/dark CSS variables.

### Mobile (React Native / Expo)

```powershell
.\init-project.ps1 -Platform expo -ProjectPath "C:\path\to\your-expo-app"

```

This copies `craftTokens.js` into `src/theme/craftTokens.js` with matching `light` and `dark` surface elevation, border, and gradient tokens.

---

## Validating & Contributing

If you add a new skill or edit an existing `SKILL.md`, run the validation script before committing to verify YAML frontmatter, directory name matching, and required sections:

```powershell
.\scripts\validate-skills.ps1

```

GitHub Actions automatically runs this check on every push and pull request via `.github/workflows/validate.yml`.

---

## License

MIT—fork it, adapt the rules to your stack, and build software with clarity and intent.

```
