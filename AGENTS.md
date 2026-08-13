# {{PROJECT_NAME}}


<!-- Project instructions — vendor-neutral (AGENTS.md open standard).
     Claude Code reads this via CLAUDE.md's @AGENTS.md import.
     Fill in the project-specific sections after bootstrapping. -->


## Project overview


{{PROJECT_NAME}}: <one-line description — replace me>


- Build: `<command>`
- Test: `<command>`
- Lint: `<command>`


## Agent delegation


This repo uses tiered agent roles (definitions: `agents/roles/`, generated adapters: `.claude/agents/`, `adapters/ollama/`). Delegate by task type:


```mermaid
graph LR
    T[Task] --> Q{Type?}
    Q -->|find facts, look things up| R[researcher · fast]
    Q -->|design, plan, tradeoffs| A[architect · deep]
    Q -->|write/change code| I[implementer · balanced]
    Q -->|review a diff| V[reviewer · deep]
    Q -->|write/run tests| S[tester · balanced]
    Q -->|docs, comments, README| D[docs-writer · fast]
```


Typical pipeline for a feature: researcher → architect → implementer → tester → reviewer → docs-writer. Skip stages that add nothing for small tasks.


Do not edit files under `.claude/agents/` or `adapters/` directly — they are generated. Edit `agents/roles/*.md`, `agents/style.md`, or `agents/tiers.json`, then run `python3 scripts/sync-agents.py`.


## Communication style


@agents/style.md


## Conventions


- **Branches**: `dev` is the working branch. `master` is locked on Gitea — changes reach it via PR from `dev` only. Never commit directly to master.
- **CI/CD** (`.gitea/workflows/`): `testing.yaml` gates PRs; `dev_build.yaml` deploys dev pushes to the `-dev` environment; `master_build.yaml` deploys master to production (LXC via SCP/SSH + docker compose).


<!-- Project-specific conventions go here after bootstrap: code style, commit format, etc. -->
