# Setup Guide


## Summarize Skill


**Location:** `~/.claude/skills/summarize/SKILL.md`  
**Status:** ✓ Installed globally  
**Invocation:** `/summarize [perspective]`


### Usage


```bash
# General summary
/summarize
[paste content]


# Engineer perspective
/summarize engineer
[paste technical email or doc]


# Action items extraction
/summarize action-items
[paste meeting notes]


# Other perspectives
/summarize security      # Security analysis
/summarize product       # Product/PM perspective
/summarize executive     # Business impact
/summarize decisions     # Decisions made/pending
/summarize risks         # Risk assessment
```


### Features


- **Always caveman style**: Follows `agents/style.md` rules (terse, TLDR-first, no fluff)
- **Perspective filters**: Extract content through specific lens (engineer, security, etc.)
- **File or paste**: Works with pasted text or file paths
- **Global availability**: Works in any project or standalone


### Examples


**Input:**
```
/summarize engineer
[paste long RFC about database migration]
```


**Output:**
```markdown
**Technical TLDR:** Postgres → MySQL migration. Percona toolkit for zero-downtime. Breaking: JSONB queries need rewrite.


## Key Points
- Postgres → MySQL 8.0 migration
- Percona toolkit (pt-online-schema-change)
- Breaking: JSONB columns → JSON, queries incompatible
- Timeline: 2 weeks staging, 1 week prod


## Technical Details
- Tool: pt-online-schema-change (zero downtime)
- JSONB → JSON: lose operators, need app changes
- Indexes: rebuild all (MySQL uses different strategy)
- Replication: MySQL native (drop Patroni)
```


---


## Global Agents


**Location:** `~/.claude/agents/*.md`  
**Status:** ✓ Installed globally  
**Available agents:** researcher, architect, implementer, reviewer, tester, docs-writer


### What Changed


Agents now work in **all projects**, not just `ai-agent-base`.


**Before:**
- Agents only available when working in `ai-agent-base` repo
- Had to manually copy `.claude/agents/` to each project


**After:**
- Agents available everywhere (global fallback)
- Project-specific `.claude/agents/` still takes precedence if present
- Can override globally by creating local agent with same name


### Agent Tiers


| Agent | Tier | Model | Purpose |
|-------|------|-------|---------|
| researcher | fast | haiku | Find facts, read-only |
| docs-writer | fast | haiku | Docs/comments only |
| implementer | balanced | sonnet | Write code, keep tests green |
| tester | balanced | sonnet | Write/run tests only |
| architect | deep | opus | Plans + tradeoffs, read-only |
| reviewer | deep | opus | Severity-ranked findings, read-only |


### Sync Script


When you edit `agents/roles/`, `agents/tiers.json`, or `agents/style.md`, regenerate agents:


```bash
cd c:/Users/v-pmcMullen/source/repos/ai-agent-base
python scripts/sync-agents.py
```


**Options:**
- `--local-only`: Only update `.claude/agents/` (project)
- `--global-only`: Only update `~/.claude/agents/` (global)
- No flag: Update both


**What it does:**
1. Reads `agents/roles/*.md` (source definitions)
2. Reads `agents/tiers.json` (tier → model mapping)
3. Reads `agents/style.md` (communication rules)
4. Generates `.claude/agents/*.md` (project-local)
5. Generates `~/.claude/agents/*.md` (global)


---


## How It Works Together


```mermaid
graph TD
    A[User: /summarize engineer] --> B[Summarize Skill]
    B --> C{Content source?}
    C -->|File path| D[Read file]
    C -->|Pasted| E[Extract from conversation]
    D --> F[Apply caveman style + TLDR-first]
    E --> F
    F --> G[Filter for engineer perspective]
    G --> H[Return summary]
   
    I[User working in any project] --> J{Need subagent?}
    J -->|Research| K[Global researcher agent]
    J -->|Implement| L[Global implementer agent]
    J -->|Review| M[Global reviewer agent]
    K --> N[Agent uses global definition]
    L --> N
    M --> N
    N --> O{Project has local agent?}
    O -->|Yes| P[Use project version]
    O -->|No| Q[Use global version]
```


### Precedence Rules


**Skills:**
1. Project skills (`.claude/skills/`)
2. User skills (`~/.claude/skills/`) ← **summarize is here**
3. Built-in skills


**Agents:**
1. Project agents (`.claude/agents/`)
2. User agents (`~/.claude/agents/`) ← **your 6 agents are here**
3. Built-in agents (Explore, Plan, etc.)


---


## File Locations


### Summarize Skill
```
~/.claude/skills/summarize/
└── SKILL.md              # Skill definition
```


### Global Agents
```
~/.claude/agents/
├── researcher.md         # Fast, read-only research
├── docs-writer.md        # Fast, docs only
├── implementer.md        # Balanced, write code
├── tester.md             # Balanced, tests only
├── architect.md          # Deep, planning
└── reviewer.md           # Deep, code review
```


### Agent Source (ai-agent-base repo)
```
agents/
├── roles/
│   ├── researcher.md     # Source definitions
│   ├── architect.md
│   ├── implementer.md
│   ├── reviewer.md
│   ├── tester.md
│   └── docs-writer.md
├── tiers.json            # Tier → model mapping
└── style.md              # Communication rules


scripts/
└── sync-agents.py        # Generator script


.claude/agents/           # Generated (local project)
```


---


## Testing


### Test Summarize Skill


```bash
# In any directory or project
/summarize


# Then paste some long text
```


Expected behavior:
- Outputs TLDR-first summary
- Uses caveman style (no articles, terse)
- If you gave perspective, extracts filtered content


### Test Global Agents


```bash
# Navigate to any project (not ai-agent-base)
cd ~/some-other-project


# List available agents
/agents
```


Expected: You should see researcher, architect, implementer, reviewer, tester, docs-writer.


```bash
# Spawn a researcher agent
[Describe research task]
```


Expected: Agent launches using global definition from `~/.claude/agents/researcher.md`.


---


## Troubleshooting


### Summarize skill not showing up


1. Check file exists:
   ```bash
   ls -la ~/.claude/skills/summarize/SKILL.md
   ```


2. Check frontmatter has `user-invocable: true`


3. Restart Claude Code session


### Agents not available globally


1. Check files exist:
   ```bash
   ls -la ~/.claude/agents/
   ```


2. Should see 6 `.md` files (researcher, architect, etc.)


3. If missing, run sync script:
   ```bash
   cd c:/Users/v-pmcMullen/source/repos/ai-agent-base
   python scripts/sync-agents.py --global-only
   ```


### Sync script fails


**Error:** `Python was not found`


**Fix:** Install Python 3 from python.org or Microsoft Store


**Alternative:** Manually copy agents:
```bash
cp c:/Users/v-pmcMullen/source/repos/ai-agent-base/.claude/agents/*.md ~/.claude/agents/
```


### Agent uses wrong model


Check `agents/tiers.json` in ai-agent-base repo:
```json
{
  "claude": {
    "fast": "haiku",
    "balanced": "sonnet",
    "deep": "opus"
  }
}
```


After editing, run sync script to regenerate.


### Want different style for specific project


Create `.claude/agents/researcher.md` in that project with custom style. Project-local overrides global.


---


## Updating


### Update Summarize Skill


Edit directly:
```bash
code ~/.claude/skills/summarize/SKILL.md
```


Changes apply immediately (may need to start new Claude Code session).


### Update Agents


1. Edit source files in `ai-agent-base/agents/roles/` or `agents/style.md`
2. Run sync script:
   ```bash
   cd c:/Users/v-pmcMullen/source/repos/ai-agent-base
   python scripts/sync-agents.py
   ```
3. Changes apply to both local and global


### Add New Agent


1. Create `agents/roles/new-agent.md`:
   ```markdown
   ---
   name: new-agent
   description: What this agent does
   tier: balanced
   capabilities: read, edit
   ---
   
   [Agent instructions]
   ```


2. Run sync script
3. New agent appears globally


---


## Sharing With Others


When others clone this repo, they can install agents + skills globally:


**Linux/macOS:**
```bash
cd ai-agent-base
./scripts/install.sh
```


**Windows PowerShell:**
```powershell
cd ai-agent-base
.\scripts\install.ps1
```


**What it does:**
- Copies `.claude/agents/*.md` → `~/.claude/agents/`
- Copies `.claude/skills/*` → `~/.claude/skills/`
- Shows what was installed


**After install:** Agents + summarize skill work everywhere.


## Version Control


Project structure:
```
.claude/
├── agents/          # Generated agents (committed to git)
└── skills/          # Skills (committed to git)
    └── summarize/   # Summarize skill


agents/
├── roles/           # Source agent definitions
├── tiers.json       # Model tier mapping
└── style.md         # Communication style


scripts/
├── sync-agents.py   # Regenerate agents + skills
├── install.sh       # Install globally (Linux/macOS)
└── install.ps1      # Install globally (Windows)
```


**What to commit:**
- `agents/roles/*.md` - source definitions
- `agents/tiers.json` - tier config
- `agents/style.md` - style guide
- `.claude/agents/*.md` - generated agents
- `.claude/skills/**/*` - skills
- `scripts/*` - sync + install scripts


**What NOT to commit:**
- `~/.claude/*` - user-local files


## Next Steps


### Customize Summarize Skill


Add custom perspectives:
```markdown
| executive-technical | Technical TLDR for exec audience |
| compliance | Compliance/regulatory concerns |
```


### Tune Agent Tiers


Edit `agents/tiers.json` for different models:
```json
{
  "claude": {
    "fast": "haiku",
    "balanced": "sonnet",
    "deep": "opus-4"
  }
}
```


### Create Project-Specific Overrides


For a specific project that needs different researcher behavior:
```bash
mkdir -p my-project/.claude/agents
cp ~/.claude/agents/researcher.md my-project/.claude/agents/
# Edit my-project/.claude/agents/researcher.md
```


Project version now overrides global for that project only.