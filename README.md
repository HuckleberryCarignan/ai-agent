# AI Agent Base


## Architecture


```mermaid
graph TD
    subgraph source["Source of truth"]
        R[agents/roles/*.md<br/>role + tier + capabilities]
        T[agents/tiers.json<br/>tier→model per vendor]
        S[agents/style.md<br/>communication rules]
    end
    SYNC[scripts/sync-agents.py]
    R --> SYNC
    T --> SYNC
    S --> SYNC
    SYNC --> C[.claude/agents/*.md<br/>local agents]
    SYNC --> G[~/.claude/agents/*.md<br/>global agents]
    SYNC --> SK[~/.claude/skills/*<br/>global skills]
```


## Roles and tiers


| Role | Tier | Claude | Ollama | Job |
|------|------|--------|--------|-----|
| researcher | fast | haiku | llama3.2:3b | find facts, cite sources, read-only |
| docs-writer | fast | haiku | llama3.2:3b | docs/comments only |
| implementer | balanced | sonnet | qwen2.5-coder:14b | write code, keep tests green |
| tester | balanced | sonnet | qwen2.5-coder:14b | write/run tests only |
| architect | deep | opus | qwen2.5-coder:32b | plans + tradeoffs, read-only |
| reviewer | deep | opus | qwen2.5-coder:32b | severity-ranked findings, read-only |


Tune ollama models for your hardware in `agents/tiers.json`, resync.


## Quick Start


### Install Globally


**Linux/macOS:**
```bash
./scripts/install.sh
```


**Windows PowerShell:**
```powershell
.\scripts\install.ps1
```


Makes agents + skills available in all Claude Code sessions.


### Use Summarize Skill


```bash
/summarize engineer
[paste technical email]


/summarize action-items
[paste meeting notes]
```


Perspectives: engineer, security, product, executive, action-items, decisions, risks


### Update Agents


```bash
# Edit source
code agents/roles/researcher.md
code agents/style.md


# Regenerate local + global
python scripts/sync-agents.py
```


## Usage


**Claude Code**: open folder, subagents auto-load from `.claude/agents/`. `/agents` lists them. CLAUDE.md imports AGENTS.md → one instructions file.


**Global availability**: Agents + skills work everywhere (copied to `~/.claude/`). See [docs/SETUP.md](docs/SETUP.md) for full guide.


**New skill**: `/summarize [perspective]` - TLDR-first caveman summaries (emails, docs, messages).


## Layout


```
agents/roles/           role definitions (edit these)
agents/tiers.json       tier→model map (edit this)
agents/style.md         communication rules (edit this)
.claude/
├── agents/             generated local agents (committed)
└── skills/             project skills (committed)
    └── summarize/      TLDR-first caveman summaries
~/.claude/              (not committed, user-local)
├── agents/             global agents (via install/sync)
└── skills/             global skills (via install/sync)
scripts/
├── sync-agents.py      regenerate agents + sync skills
├── install.sh          install globally (Linux/macOS)
└── install.ps1         install globally (Windows)
docs/                   SETUP.md (usage guide + examples)
AGENTS.md               project instructions (vendor-neutral)
CLAUDE.md               @AGENTS.md import
```


## Documentation


- [docs/SETUP.md](docs/SETUP.md) - Installation, usage, troubleshooting, examples
- [AGENTS.md](AGENTS.md) - Agent delegation patterns
- [agents/style.md](agents/style.md) - Communication style guide


## Sharing


When others clone this repo:
1. Run install script (above)
2. Agents + skills work in all their projects
3. Changes to `agents/roles/` require running `sync-agents.py`


See [docs/SETUP.md](docs/SETUP.md) for details.