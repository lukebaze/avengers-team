---
name: team-eval
description: Eval vibe-code app: UX, completeness, bugs (standalone evaluator)
---

# /team-eval $ARGUMENTS

Build path: **$ARGUMENTS**

## Steps

1. **Activate** `karpathy-guidelines` + `adversarial-dev` skill (evaluator phase).
2. **Locate PRD:** tìm trong `prd/*.md`. Nếu nhiều file → hỏi PO chọn. Nếu không có → fail rõ ràng "cần PRD để eval".
3. **Read PRD** để lấy acceptance criteria.
4. **Run Playwright** test các acceptance criteria từ PRD.
5. **Delegate** cho `tester` agent để verify.
6. **Generate report** `eval-report-{date}.md` gồm:
 - Pass/Fail từng acceptance criterion
 - UX issues phát hiện
 - Bugs phát hiện
 - Recommendation: ship / fix-then-ship / rebuild
7. **Nếu fail** → đề xuất prompt cụ thể để feed lại `/team-vibe`.
8. **Wiki nudge (compound knowledge):** cuối report, in suggestion: `"💡 Ingest learnings vào master wiki: /team-learn 'retro: {slug}' — đặc biệt nếu có bug/pattern reusable."`

## Karpathy guardrails
- KHÔNG soft pass — fail là fail.
- KHÔNG báo "looks good" mà không có Playwright run thật.
- Mỗi issue có repro step.

## Success
- File `eval-report-{date}.md` tồn tại
- Mọi acceptance criterion có verdict rõ ràng
- Recommendation actionable
