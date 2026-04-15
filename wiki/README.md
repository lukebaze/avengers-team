# Team Wiki

LLM Wiki cho đội Product Consumer AI — knowledge base compound qua sessions.

## Structure

| Folder | Purpose |
|---|---|
| [`domain/`](./domain/) | Consumer AI domain knowledge (sản phẩm, market, user insights) |
| [`patterns/`](./patterns/) | Reusable patterns (PRD, research, vibe-code, prototype) |
| [`examples/`](./examples/) | Case studies — "PO X đã build Y trong Z giờ" |
| [`retros/`](./retros/) | Project retros — what worked, what didn't |
| [`drafts/`](./drafts/) | Knowledge đã research nhưng chưa approve (soft review zone) |

## Ingestion pipeline

Master wiki nở theo thời gian qua slash command `/team-learn`:

```
source (web/paper/repo/session) 
  → /team-learn
  → Phase 1: research (researcher agent + research skill)
  → Phase 2: evaluator (code-reviewer trong knowledge-review mode)
  → Phase 3: PO confirm (Y/n/edit)
  → Phase 4: commit vào wiki/{category}/
```

Evaluator check 5 tiêu chí:

1. **Uniqueness** — không duplicate với wiki hiện tại
2. **Quality** — sources credible, insights actionable
3. **Fit** — xác định category đúng
4. **Reusability** — apply được cho ≥2 project
5. **Karpathy** — verifiable criteria, không overcomplication

Verdict: **INGEST** / **REFINE** / **REJECT**.

Chi tiết đầy đủ: `.claude/commands/team-learn.md`.

## Contribution rules

1. Dùng `/team-learn` để ingest — KHÔNG edit wiki/ trực tiếp trừ khi fix typo.
2. PR vào master, cần 1 approval từ maintainer.
3. Mỗi entry phải có Karpathy format: context, insights, sources, when-to-apply, when-NOT-to-apply, verifiable.
4. Pattern reusable → `patterns/`. Domain → `domain/`. Case study → `examples/`. Project learning → `retros/`.
5. KHÔNG dump raw chat — distil insight ngắn.

## Status

MVP — folder structure created 2026-04-14. Ingestion pipeline defined 2026-04-15.
