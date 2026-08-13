---
name: summarize
description: Summarize long content (emails, documents, messages, articles) with TLDR-first caveman-style output. Use when user asks to "summarize this", "TLDR", "what's the gist", pastes long text for summary, or mentions filtering for specific perspective (engineer, PM, security, action-items).
user-invocable: true
argument-hint: [perspective] - then paste content or provide file path
version: 1.0.0
---


# Content Summarization Skill


Low-friction summarization with TLDR-first caveman output and optional perspective filters.


## Usage


```
/summarize [perspective]
[paste content or provide file path]
```


**Perspectives:** engineer, security, product, executive, action-items, decisions, risks


**Examples:**
- `/summarize engineer` - Extract technical details
- `/summarize action-items` - Find todos and assignments
- `/summarize` - General summary


## How This Works


Arguments passed: `$ARGUMENTS`


### Step 1: Parse Perspective


Check `$ARGUMENTS` for perspective keyword:


| Keyword | Focus |
|---------|-------|
| engineer, technical | Implementation, architecture, tech stack, APIs, code |
| security | Auth, data handling, risks, compliance, attack vectors |
| product, pm | Features, UX, roadmap, user impact, metrics |
| executive, business | ROI, strategy, metrics, costs, timeline |
| action-items | Todos, deadlines, assignments, blockers |
| decisions | Choices made, open questions, alternatives |
| risks | Concerns, blockers, unknowns, technical debt |


If no perspective given: general summary mode.


### Step 2: Get Content


Content sources (in order of precedence):
1. File path in arguments or conversation: use Read tool
2. Pasted text in conversation after invocation
3. Ask user to paste content if none found


### Step 3: Apply Caveman Style (ALWAYS)


**Caveman Mode Rules:**


Respond terse like smart caveman. All technical substance stay. Only fluff die.


- Drop: articles (a/an/the), filler (just/really/basically), pleasantries, hedging
- Fragments OK. Short synonyms. Technical terms exact.
- Pattern: [thing] [action] [reason]. [next step].
- TLDR first: 1-3 sentences, conclusion not journey
- Not: "Sure! I'd be happy to help you with that."
- Yes: "Bug in auth middleware. Fix:"


**TLDR-First Pattern:**
- Lead with Technical TLDR (1-3 sentences/bullets)
- Assume reader knows context, cut background
- Conclusion first, details after
- Format: `**Technical TLDR:** [gist]`


### Step 4: Generate Summary


**Output Structure:**


```markdown
**Technical TLDR:** [1-3 sentence gist, caveman mode]


## Key Points
- [Most important point]
- [Second most important]
- [Third most important]


[If perspective filter active:]
## [Perspective-Specific Section]
[Relevant details for chosen lens]
```


**Perspective-Specific Sections:**


- **Engineer:** "## Technical Details"
- **Security:** "## Security Analysis"
- **Product:** "## Product Impact"
- **Executive:** "## Business Impact"
- **Action-Items:** "## Action Items" (use checklist format)
- **Decisions:** "## Decisions" (decided vs pending)
- **Risks:** "## Risks" (with impact assessment)


### Step 5: Perspective Filtering


When perspective given, extract content through that lens:


**Engineer/Technical:**
- Architecture decisions
- Tech stack choices
- API designs
- Implementation approaches
- Code structure
- Performance considerations
- Technical debt
- Build/deploy concerns


**Security:**
- Auth/authz mechanisms
- Data handling (PII, encryption)
- Attack vectors
- Compliance requirements
- Security risks
- Access controls
- Vulnerabilities


**Product/PM:**
- User-facing features
- User value/impact
- Roadmap items
- Metrics/KPIs
- UX considerations
- Feature decisions
- Competitive analysis


**Executive/Business:**
- Strategic alignment
- Budget/cost implications
- Timeline/schedule
- Team impact
- ROI/business value
- Risk to business goals
- Market positioning


**Action-Items:**
- Explicit todos
- Implicit action items
- Owners/assignees
- Deadlines
- Dependencies
- Blockers
- Format as checklist with owners


**Decisions:**
- Explicit decisions made
- Rationale for choices
- Alternatives considered
- Open questions
- Pending decisions
- Decision owners


**Risks:**
- Technical risks
- Business risks
- Security concerns
- Unknowns
- Dependencies
- Blockers
- Technical debt
- Impact severity


### Step 6: Quality Checks


Before returning summary:


1. **TLDR first?** Must lead with 1-3 sentence gist
2. **Caveman mode?** Check for articles, filler, hedging - remove them
3. **Key points ranked?** Most important first
4. **Perspective applied?** If filter given, relevant content extracted
5. **Actionable?** If action-items perspective, todos clear with owners
6. **Concise?** No fluff, no restating obvious background


## Examples


### Example 1: Engineer Perspective


**Input:** `/summarize engineer` + long technical email about API redesign


**Output:**
```markdown
**Technical TLDR:** API moves to GraphQL. Replaces REST endpoints. Apollo Server + Prisma client. Breaking change, needs client updates.


## Key Points
- REST → GraphQL migration
- Apollo Server + Prisma ORM
- Breaking: all clients need update
- Timeline: 2 sprints, staging first


## Technical Details
- Server: apollo-server-express v4
- Schema: schema-first, files in src/graphql/
- Resolvers: colocated with schema
- Auth: JWT middleware unchanged
- Database: Prisma handles queries, no raw SQL
- Breaking: REST endpoints deprecated, no compatibility layer


## Migration
- Stage 1: New endpoints alongside REST (both work)
- Stage 2: Migrate clients, monitor
- Stage 3: Deprecate REST (3-month notice)
```


### Example 2: Action Items


**Input:** `/summarize action-items` + meeting notes


**Output:**
```markdown
**Technical TLDR:** Three action items from security review. Auth fixes, logging, pen test.


## Action Items
- [ ] Fix JWT refresh token rotation - @alice - Friday
- [ ] Add audit logging to admin endpoints - @bob - Next sprint
- [ ] Schedule pen test with external team - @carol - By month end


## Context
Security review found gaps. JWT tokens never expire (rotation broken). Admin endpoints don't log access. Need external pen test before launch.
```


### Example 3: General Summary


**Input:** `/summarize` + long article


**Output:**
```markdown
**Technical TLDR:** Article covers monorepo tooling. Compares Nx, Turborepo, Lerna. Turborepo wins on speed, Nx on features.


## Key Points
- Monorepo tooling comparison (Nx vs Turborepo vs Lerna)
- Turborepo fastest for builds (Rust caching layer)
- Nx more features (generators, affected commands)
- Lerna mostly deprecated, maintenance mode


## Recommendations
- New projects: start with Turborepo (simple, fast)
- Complex needs: Nx (more tooling, steeper learning curve)
- Skip Lerna (community moved on)
```


### Example 4: Security Perspective


**Input:** `/summarize security` + incident report


**Output:**
```markdown
**Technical TLDR:** SQL injection in search endpoint. User input not sanitized. Exposed prod DB credentials. Fixed, no data exfil detected.


## Security Analysis
- Vulnerability: SQL injection in /api/search
- Root cause: raw string concat, no param binding
- Exposure: prod DB creds in logs (rotate immediately)
- Impact: read access to all tables, write not attempted
- Detection: automated scan caught it, no exploit evidence


## Action Items
- [x] Patch deployed (parameterized queries)
- [ ] Rotate DB creds - @security - today
- [ ] Audit all endpoints for similar pattern - @eng - this week
- [ ] Add sqlmap to CI pipeline - @devops - next sprint
```


### Example 5: Executive Summary


**Input:** `/summarize executive` + quarterly roadmap doc


**Output:**
```markdown
**Technical TLDR:** Q3 roadmap focuses on enterprise features. SSO, RBAC, audit logs. 3-engineer team, 12-week timeline. Goal: close 5 enterprise deals.


## Business Impact
- Target: 5 enterprise deals (avg $50k ARR each)
- Investment: 3 engineers × 12 weeks
- Revenue impact: $250k ARR if successful
- Risk: delays push deals to Q4


## Key Initiatives
- SSO integration (SAML, OAuth) - 4 weeks
- Role-based access control - 4 weeks
- Audit logging + compliance reports - 3 weeks
- Security review + pen test - 1 week


## Dependencies
- Legal review of compliance claims (in progress)
- Sales needs demo environment (DevOps, 2 weeks)
- Customer advisory board feedback (Product, ongoing)
```


## Edge Cases


**Very Long Content:**
- If content >10k words: chunk and summarize in passes
- Note in output: "Summary based on [section], full analysis on request"


**Multiple Topics:**
- Break into sections by topic
- TLDR covers all topics at high level
- Key points span topics


**No Clear Structure:**
- Extract main themes
- Organize into logical sections
- Note if content was unclear/disorganized


**Conflicting Information:**
- Flag conflicts explicitly
- Note: "Source contains conflict: [detail]"


**File vs Pasted Content:**
- If file path given: Read it
- If both file path AND pasted content: ask which to use
- If neither: prompt user to paste


## Tips


- Paste content right after invoking `/summarize [perspective]`
- For files: `/summarize engineer path/to/file.txt`
- Chain perspectives: summarize once, then ask for different lens on same content
- No perspective needed for general summaries - just `/summarize`