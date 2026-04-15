# Team Product Avengers-Repo

Source of truth cho workflow đội **Product Consumer AI** .

> **Audience:** PO, Designer, Dev của đội Product Consumer AI.
> **Cho agent:** đọc `CLAUDE.md` (Claude Code auto-load).

## What

Repo chứa agents, skills, slash commands, templates và wiki để PO ship được:
1. **Vibe-code product** (Next.js + Cloudflare Workers)
2. **PRD + Prototype** (cho Designer/Dev pickup)
3. **Vertical AI Agent** với domain knowledge (phase 2)

## Quick start

### 1. Clone avengers-repo
```bash
git clone https://github.com/cxzharry/avengers-team.git ~/avengers-team
```

### 2. Init project mới
```bash
~/avengers-team/scripts/team-init.sh my-product
cd my-product
```

`team-init` sẽ copy `.claude/`, `templates/`, `CLAUDE.md` vào project mới và `git init`. Sau đó mở trong Claude Code, mọi agents/skills/commands đã sẵn sàng.

### 3. Workflow PO

```bash
/team-research <topic> # research thị trường
/team-brainstorm <problem> # ideation
/team-new-prd <product> # PRD 1 trang
/team-vibe <prd-path> # vibe-code app (adversarial-dev loop)
/team-eval <build-path> # eval app
/team-prototype <prd-path> # prototype spec cho Dev
/team-learn <topic-or-source> # ingest knowledge vào master wiki
```

### 4. Sync update từ master
```bash
~/avengers-team/scripts/team-sync.sh
```
Diff-only report, không tự overwrite. PO chọn file nào pull thủ công.

## Folder structure

```
.claude/agents/ 8 curated agents
.claude/skills/ 12 curated skills (karpathy, adversarial-dev, ...)
.claude/commands/ 6 slash commands
templates/ PRD, research, vibe-app starter
wiki/ LLM wiki: domain, patterns, examples, retros
scripts/ team-init, team-sync
```

## Principles

- **Karpathy guidelines MANDATORY** — surgical, no overcomplication, verifiable success.
- **YAGNI / KISS / DRY** — 1-page PRD, simple stack, no copy-paste.
- **Slash command first** — không freestyle prompt.
- **Deliverable-driven** — mọi session ra được 1 trong 3 thứ ở trên.

Chi tiết đầy đủ → đọc `CLAUDE.md`.

## Stack default

- Next.js (App Router)
- Cloudflare Workers / Pages / D1 / R2
- shadcn/ui + Tailwind

## Maintainer

- @cxzharry (phase 1)
- Contribution: PR vào master, cần 1 approval.

## Status

MVP — built 2026-04-14. Phase 2 (vertical AI agent skills) đang lên kế hoạch.
