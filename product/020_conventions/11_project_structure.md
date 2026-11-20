---
owner: kai
name: project_structure
description: Single-tree folder structure for a new AI project — one repo, code and planning together.
---

# Project Structure

One repository, one tree. Code and planning docs live together. This replaces
the old `project/` + `product/` two-layer split: a solo project does not need
two navigable trees, and the split forced a "which layer?" call on every file.

**Navigation test:** someone who has never seen the repo finds any file in two
clicks by guessing from plain-noun folder names. If a name needs explaining,
rename it.

Naming *within* this tree — code, artifacts, records — is
[13_naming_conventions.md](13_naming_conventions.md). This file owns the tree.

## The tree

```
<repo>/
├── README.md          canonical map — structure, routing, agent context. Single source of truth.
├── CLAUDE.md          stub — points at README.md, never copies it
├── dev_tasks_open.md  cross-agent task queue
├── dev_tasks_closed.md
├── .claude/commands/  project-local slash commands
│
├── strategy/          brief, roadmap, decisions, team, customers, funding,
│                      user_experience, market, meetings                (Steve)
├── architecture/      system decisions, ADRs, runbooks, reviews         (Leo)
├── legal/             regulation analysis, our legal texts, contracts   (Saul)
├── brand/             voice, visual guide, positioning, copy source     (Steve)
├── finance/           model, runway, pricing, capital, bills, insurance (Warren)
│
├── apps/              product code — backend, frontend, landing_page
├── pipeline/          shared data-pipeline code (see 13)
└── runs/              pipeline runtime data — gitignored, one folder per run
```

**No `operations/` folder.** Guidance lives beside what it explains: how to run
or deploy → the app's `README.md`; runbooks and reviews → `architecture/`.

**Every top-level folder has a `README.md`** (max 15 lines): what is inside, what
goes here, what does not, how to add a file, owner. The root README holds only
the map.

**Depth:** `domain/topic/item/file` (3 folders) is the ceiling for human-written
docs. Exceptions: `apps/`, gitignored data, `archive/`.

**`records/`** — any domain folder may hold a `records/` subfolder
(`legal/records/`, `finance/records/`) for what is signed, sent, or filed.
Records are never edited; a correction is a new file; the date goes at the end
of the name (see 13). Everything else in the domain stays living.

## Start small

Create a folder only when it holds real files. A new project starts with about:

```
README.md  CLAUDE.md  dev_tasks_open.md  strategy.md  architecture/  apps/
```

- **No numeric prefixes** on folders. They are browse-ordering for a large doc
  set a team scans; solo they buy nothing and every reorder becomes a rename
  sweep. Reading order comes from the README table, not filenames. Numbers that
  are identity or sequence (ADRs, workflow steps) stay.
- A domain is a single root `.md` (`finance.md`, `brand.md`) until it crosses
  about three files. Then promote it to a folder (`finance/`).
- `legal/`, `records/`, `pipeline/`, `runs/` appear the day work lands in
  them — not before. No commented-out placeholder folders.

## Routing — where does X go?

Place by what the thing *is*:

| Thing | Home |
|---|---|
| Pricing rationale, runway model | `finance/` |
| Funding plan, grant receipts (cash in from funders) | `finance/capital/` |
| Sales income | `finance/revenue_register.csv` |
| A sent invoice, a received bill, a tax filing | `finance/records/` |
| Regulation analysis, DPIA, draft legal language | `legal/` |
| A signed contract | `legal/records/` |
| A grant or accelerator application, pitch deck | `strategy/funding/<programme>/` |
| Brand voice guide, positioning | `brand/` |
| Landing-page copy source of truth | `brand/` — rendered in `apps/landing-page/` |
| System or ADR decision | `architecture/` |
| Product scope, roadmap, closed decisions | `strategy.md` |
| Who does what, founder trial | `strategy/team.md` |
| Interviews, pilot, outreach, customer onboarding | `strategy/customers/` |
| User journeys, UI copy, artifact formats, tester feedback | `strategy/user_experience/` |
| How to run, deploy, or debug an app | that app's `README.md` |
| Runbook, incident template, review instructions | `architecture/` |
| Pipeline code with more than one caller | `pipeline/` (sibling of `apps/`) |
| Pipeline code called by one app only | inside it (`apps/backend/pipeline/`) |
| A run's input + generated artifacts | `runs/<id>/` (gitignored) |

Unsure? It is one of these. Do not add a top-level folder without updating
`README.md` first.

## Where does it land? Three questions, in order

1. Is it product code (runs in production, config, CI)? → `apps/`. Scripts that
   serve one domain (a renderer, a regulation checker) stay in that domain.
2. Is it signed, sent, or filed, and never edited again? → `records/` of its domain.
3. Otherwise place it by the domain whose owner would edit it.

`strategy/` is internal and mostly living: what we build and why (scope,
roadmap, decisions, team, market, go-to-market, customers), plus
`funding/<programme>/`, one folder per funder holding application, deck,
feedback and a link to the signed contract. Numbers in a funding document link
to `finance/`.

## Keep thinking domains separate

`strategy`, `architecture`, `legal`, `brand`, `finance` stay separate folders
even when small. Different readers, different lifecycles, different agent
owners. Merging them (for example "business + engineering rationale in one
folder") saves one folder and costs every reader a wade through another domain's
content; un-merging later is the painful direction.

## Agent context

`README.md` is the canonical context file for humans and agents. It carries the
agent domain-path table:

```markdown
| Agent  | Domain |
|--------|--------|
| Steve  | strategy.md, brand/ |
| Leo    | architecture/ |
| Saul   | legal/ |
| Warren | finance/ |
```

A domain folder adds its own `README_AI.md` only when it has context beyond the
root file. Keep the load chain to two hops or fewer.

Note: the brigade invocation contract (`~/.claude/CLAUDE.md`,
`~/.claude/product/README.md`) still loads a project-root `README_AI.md` by
name. Until that is harmonized, a brigade project keeps `README_AI.md` as the
canonical file, or makes it a one-line stub pointing to `README.md`.

## Worked example — maindi

| Today | Lands in |
|---|---|
| `project/010_strategy/` (product_spec, decision_log, meetings) | `strategy/` |
| `010_strategy/` workflows, playground, artifact formats | `strategy/user_experience/` |
| `020_business/` roles.md + collaboration.md, canvas, go_to_market, market/, funding/ | `strategy/` (`team.md`, `market/`, `funding/<programme>/`) |
| `020_business/pilot/`, `product/040_customer_runs/` | `strategy/customers/` |
| `020_business/brand/`, content_workflow; `product/030_content`, `020_experience`; landing-page copy source | `brand/` |
| `020_business/finance/` (model, registers, hours log), `070_insurance/` | `finance/`, `finance/insurance/`, `finance/capital/` |
| Bills (`bills_contracts/`) | `finance/records/` |
| `040_compliance/` (regulations, legal_docs, meetings, subprocessors) | `legal/` |
| Signed vendor, funding and programme contracts, `government/business_details.md` | `legal/records/` |
| `030_architecture/`, runbooks, `080_reviews/instructions` | `architecture/`, `architecture/reviews/` |
| `060_operations/` local_dev, deployment, cheat sheets | the app's `README.md` (`apps/`) |
| `product/060_app/` (backend incl. `app/pipeline/`, frontend, infra, invoice_pipeline), `070_site/landing_page/` | `apps/`, `apps/landing-page/` |
| `README.md`, `README_AI.md` (stub), `CLAUDE.md` (stub), `dev_tasks_*.md`, `stack.md`, `Makefile` | repo root |

Names inside keep ADR, workflow-step, `00_` catalog and document-ID numbers;
domain folders lose theirs. Dates go at the end of a name (13).
