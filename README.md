# Craft Skills

Personal AI coding skills built around **research-backed intent**, **low cognitive load**, **software engineering principles**, **Information Architecture (IA)**, **Human-Computer Interaction (HCI)**, **alive UI feedback**, and **crisp light/dark physical surface depth**.

## Quick Install

### Via the `skills` CLI
```bash
npx skills add YOUR_HANDLE/craft-skills
Via PowerShell (Windows)
PowerShell
# Global (all projects)
irm [https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.ps1](https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.ps1) | iex

# Current project only
& ([scriptblock]::Create((irm [https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.ps1](https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.ps1)))) -Scope project
Via Bash (macOS / Linux)
Bash
# Global (all projects)
bash <(curl -fsSL [https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.sh](https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.sh))

# Current project only
bash <(curl -fsSL [https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.sh](https://raw.githubusercontent.com/YOUR_HANDLE/craft-skills/main/install.sh)) project
Included Skills
backend-intent-craft: Research-first feature design, low cognitive load, software engineering principles, and modular separation of reads (selectors.py), writes (services.py), validation (serializers.py), and transport (views.py).

frontend-alive-ia: Information Architecture (IA), Human-Computer Interaction (HCI), low cognitive load, alive UI feedback, and pure .js/.jsx state separation.

ui-visual-craft: Dedicated styling tokens (craft-theme.css & craftTokens.js), crisp light and dark mode parity, 4-tier physical surface depth, 60-30-10 color hierarchy, and intentional multi-stop gradients.