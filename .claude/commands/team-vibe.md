---
name: team-vibe
description: Vibe-code app từ PRD qua adversarial-dev loop (MANDATORY)
---

# /team-vibe $ARGUMENTS

PRD path: **$ARGUMENTS**

## Steps (bắt buộc, KHÔNG skip)

1. **Activate** `karpathy-guidelines` + `adversarial-dev` skill (MANDATORY).

2. **Read PRD** từ $ARGUMENTS. Extract:
   - Product name → slug
   - Scope features (≤7)
   - Acceptance criteria (dùng làm **Functionality rubric** cho adversarial-dev)
   - Stack (default Next.js + Cloudflare Workers + shadcn, đổi chỉ khi PRD ghi rõ lý do)

3. **Bridge PRD → adversarial-dev plan (THAY Phase 0 Planner):**

   Thay vì để adversarial-dev tự chạy Phase 0 Planner (sẽ re-plan từ đầu và BỎ QUA PRD), tự tạo `spec.md` format từ PRD:

   a. Tạo `plans/{YYMMDD-HHMM}-{slug}/` với `{slug}` từ PRD filename.
   b. Ghi `plans/{...}/spec.md` theo adversarial-dev format, chứa:
      - `## Product: {name}` (từ PRD heading)
      - `## Vision` (từ PRD Problem + Users)
      - `## Design Language` — "shadcn/ui default, Tailwind, minimal-polished. KHÔNG custom animation trừ khi PRD yêu cầu"
      - `## Tech Stack` — Next.js App Router + Cloudflare Workers/Pages + shadcn/ui + Tailwind (override mọi default adversarial-dev)
      - `## Features` — copy nguyên Scope từ PRD
      - `## Sprint Breakdown` — 1 sprint per feature, mỗi sprint có:
        - `Features:` 1 feature từ PRD
        - `Testable behaviors:` acceptance criteria liên quan
        - `Acceptance criteria:` copy nguyên từ PRD (Playwright-testable)
   c. Ghi `plans/{...}/plan.md` pointer file chứa 1 dòng: `See spec.md for adversarial-dev input`.
   d. Set `plan_dir = plans/{YYMMDD-HHMM}-{slug}` — pass làm context cho adversarial-dev.

4. **Activate** skills theo stack:
   - `web-frameworks` (Next.js)
   - `devops` (Cloudflare)
   - `shadcn-ui-design` (UI)

5. **Delegate** cho `fullstack-developer` agent để build vào `app/`.

   **CRITICAL — avoid nested git:** project đã có `.git` từ `team-init.sh`. Khi scaffold Next.js/framework vào `app/`, agent **phải** skip nested git init — dùng `--disable-git` (create-next-app) hoặc equivalent flag, hoặc `rm -rf app/.git` sau scaffold. KHÔNG để `app/.git` tồn tại.

   **Friction note:** tên dir `build/` bị scout-block hook (global optimization) cấm read/write. Dùng `app/` thay thế (team-init.sh đã dùng `app/` mặc định).

6. **Run adversarial-dev loop** với `plan_dir` từ step 3:
   - Adversarial-dev detect plan có sẵn → **SKIP Phase 0 Planner**.
   - Convert `spec.md` sprint breakdown thành contracts.
   - Generator sprint → build feature vào `app/`.
   - Evaluator → Playwright test theo acceptance criteria.
   - **Rubric override (CRITICAL):** chỉ score **Functionality** từ PRD acceptance criteria. Design Quality / Originality / Craft → fixed = 7 (pass). PRD không spec design thì evaluator KHÔNG được gate vibe loop bằng taste. PO chạy `/team-eval` riêng nếu cần UX audit.
   - Loop đến khi Functionality pass hết acceptance criteria HOẶC max 3 retries.

7. **Inline final eval:** chạy evaluator phase của `adversarial-dev` lần cuối với toàn bộ acceptance criteria, KHÔNG invoke command khác. Save eval report vào `{plan_dir}/reports/vibe-eval-{date}.md`.

## Karpathy guardrails

- KHÔNG single-shot codegen. Phải qua loop.
- KHÔNG skip evaluator phase.
- KHÔNG generate features ngoài scope PRD.
- KHÔNG đổi stack mà không cập nhật PRD.
- KHÔNG score Design/Originality/Craft — rubric override = fixed 7. PRD là source of truth, không để evaluator taste gate vibe.
- KHÔNG để adversarial-dev re-run Phase 0 Planner — spec.md đã được bridge từ PRD ở step 3.

## Success

- `plans/{date}-{slug}/spec.md` tồn tại, chứa sprint breakdown từ PRD
- Tất cả acceptance criteria từ PRD pass Playwright test
- App chạy được local (`pnpm dev` hoặc `next dev`)
- `app/` có README hướng dẫn deploy Cloudflare
- `app/.git` KHÔNG tồn tại (no nested git)
- Eval report saved `{plan_dir}/reports/vibe-eval-{date}.md`
- `app/package.json` có Next.js (không phải Vite)
