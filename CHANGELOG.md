# Changelog


## 2026-08-07 - Global Agents + Summarize Skill


### Added


**Summarize Skill** (`/summarize`)
- TLDR-first caveman summaries for emails, docs, messages
- Perspective filters: engineer, security, product, executive, action-items, decisions, risks
- Always follows `agents/style.md` (terse, no fluff)
- Available globally in all Claude Code sessions
- Location: `.claude/skills/summarize/SKILL.md` (committed)


**Global Agents**
- All 6 agents (researcher, architect, implementer, reviewer, tester, docs-writer) now work everywhere
- Copied to `~/.claude/agents/` for global availability
- Project-local `.claude/agents/` still takes precedence
- No need to copy agents to each project manually


**Installation Scripts**
- `scripts/install.sh` - Install agents + skills globally (Linux/macOS)
- `scripts/install.ps1` - Install agents + skills globally (Windows)
- One-command setup for anyone cloning the repo


**Sync Script Updates**
- `scripts/sync-agents.py` now syncs both agents AND skills
- `--skills-only` flag to sync just skills
- Regenerates both local (`.claude/`) and global (`~/.claude/`)


**Documentation**
- `docs/SETUP.md` - Complete usage guide with examples
- Updated `README.md` - Quick start with install steps
- `CHANGELOG.md` - This file


### Changed


**Architecture**
- Agents generated in both `.claude/agents/` (local) and `~/.claude/agents/` (global)
- Skills added to project structure (`.claude/skills/`)
- Sync script handles both agents and skills


**README Updates**
- Added install instructions
- Added global availability section
- Added summarize skill quick start
- Updated layout section
- Fixed encoding issues


**Workflow**
- Clone repo → run install script → agents + skills work everywhere
- Edit `agents/roles/` → run sync script → changes apply globally


### Files Added


```
.claude/skills/summarize/SKILL.md    - Summarize skill definition
docs/SETUP.md                        - Complete setup guide
scripts/install.sh                   - Linux/macOS installer
scripts/install.ps1                  - Windows installer
CHANGELOG.md                         - This file
```


### Files Modified


```
scripts/sync-agents.py               - Added skill syncing
README.md                            - Added install steps, fixed encoding
```


### Migration for Existing Users


If you previously used this repo:


1. **Install globally:**
   ```bash
   # Linux/macOS
   ./scripts/install.sh
   
   # Windows
   .\scripts\install.ps1
   ```


2. **Or manually sync:**
   ```bash
   python scripts/sync-agents.py
   ```


3. **Test summarize skill:**
   ```bash
   /summarize
   [paste some text]
   ```


4. **Test global agents:**
   ```bash
   # Navigate to any other project
   cd ~/some-other-project
   
   # Agents still available
   /agents
   ```


### Breaking Changes


None. Existing workflows unchanged. New features are additive.


### Known Issues


- `sync-agents.py` requires Python 3 (not installed on all Windows systems)
  - Workaround: Use install scripts instead (they just copy files)
- README previously had Unicode BOM encoding issues (fixed)


### Future Improvements


- Add more perspective filters to summarize skill
- Multi-pass summarization for very long documents
- Custom perspective definitions in skill config
- Automatic style guide detection per project
- More skills (code-review-summarize, meeting-notes, etc.)
