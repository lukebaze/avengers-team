---
name: team-vibe
description: Vibe-code app từ PRD qua adversarial-dev loop (MANDATORY)
---

# /team-vibe $ARGUMENTS

PRD path: **$ARGUMENTS**

## Steps (bắt buộc, KHÔNG skip)

1. **Activate** `karpathy-guidelines` + `adversarial-dev` skill (MANDATORY).
2. **Read PRD** từ $ARGUMENTS. Extract:
 - Scope features
 - Acceptance criteria (test cases cho Playwright)
 - Stack (default Next.js + Cloudflare Workers)
3. **Activate** skills theo stack:
 - `web-frameworks` (Next.js)
 - `devops` (Cloudflare)
 - `shadcn-ui-design` (UI)
4. **Delegate** cho `fullstack-developer` agent để build vào `build/`.
5. **Run adversarial-dev loop:**
 - Generator sprint → build feature
 - Evaluator → Playwright test theo acceptance criteria
 - Loop đến khi pass HẾT acceptance criteria
6. **Inline final eval:** chạy evaluator phase của `adversarial-dev` lần cuối với toàn bộ acceptance criteria, KHÔNG invoke command khác. Save eval report vào `eval-report-{date}.md`.

## Karpathy guardrails
- KHÔNG single-shot codegen. Phải qua loop.
- KHÔNG skip evaluator phase.
- KHÔNG generate features ngoài scope PRD.
- KHÔNG đổi stack mà không cập nhật PRD.

## Success
- Tất cả acceptance criteria từ PRD pass Playwright test
- App chạy được local (`pnpm dev`)
- `build/` có README hướng dẫn deploy Cloudflare
- Eval report saved
