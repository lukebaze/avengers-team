---
type: brainstorm-report
date: 2026-04-15
slug: fix-vibe-adversarial-wiki-integration
status: approved
---

# Brainstorm: Fix /team-vibe ↔ adversarial-dev + Wiki Compound

## Problem Statement

PO nghi ngờ flow `/team-*` gãy. Trước brainstorm, PO dự đoán 4 pain: handoff loss, vibe loop struggle, command discovery, wiki not compound. **Chưa dogfood end-to-end lần nào** — dự đoán thuần prediction.

Brainstorm session này static-trace toàn bộ command + skill → confirm 3/4 dự đoán sai root cause, tìm được 3 critical bug thật ở boundary `/team-vibe` ↔ `adversarial-dev`, cộng 1 wiki dead-path bug.

## Evidence-based Pain Report

### 🔴 Critical #1 — Stack mismatch

- `CLAUDE.md §5` + `templates/prd.md` + `/team-vibe` step 3: Next.js + Cloudflare Workers + shadcn.
- `adversarial-dev/SKILL.md:77,134-137`: default React + Vite + FastAPI + SQLite + Tailwind.
- `/team-vibe` activate web-frameworks/devops/shadcn-ui-design rồi delegate thẳng cho fullstack-developer chạy adversarial-dev — hai nơi conflict stack.
- **Hệ quả:** vibe loop có thể generate Vite+FastAPI app vào `build/`, hoặc fullstack-developer confused.

### 🔴 Critical #2 — `{plan_dir}` không được set

- adversarial-dev spec artifacts ở `{plan_dir}/spec.md`, `contracts/`, `feedback/`, `progress.json`.
- adversarial-dev skip Phase 0 Planner nếu detect plan — nhưng `/team-new-prd` ghi vào `prd/`, không phải `plans/`.
- `/team-vibe` không set plan_dir, không convert PRD → sprint contracts.
- **Hệ quả:** adversarial-dev tự chạy Phase 0 Planner → re-plan lại từ đầu → bỏ qua PRD → duplicate công PO. Đây là root cause thật của "vibe loop struggle".

### 🔴 Critical #3 — PRD acceptance criteria KHÔNG match evaluator rubric

- PRD template: acceptance "testable bằng Playwright" (Functionality only).
- adversarial-dev Phase 3: score 4 tiêu chí — Design Quality, Originality, Craft, Functionality. Pass threshold ≥7 trên CẢ 4.
- PRD không spec 3/4 tiêu chí → evaluator score tuỳ taste → khó pass.
- **Hệ quả:** loop never converge ở PRD minimalist, max 3 retries rồi stop. PO nghĩ loop gãy, thật ra rubric mismatch.

### 🟡 Confirmed #4 — Wiki 2 hệ thống tách biệt, write-only

- `wiki` skill (`.claude/skills/wiki/SKILL.md:54-55`): storage `.omc/wiki/`, categories `architecture|decision|pattern|debugging|environment|session-log`.
- `wiki/` folder ở repo root: categories `domain|patterns|examples|retros|drafts`.
- `/team-learn` ghi `wiki/<category>/` (folder), không gọi `wiki_ingest` skill.
- Không command/agent nào trong `/team-research|brainstorm|new-prd` read từ `wiki/`.
- **Hệ quả:** Wiki write-only, knowledge KHÔNG BAO GIỜ compound. Dead path kiến trúc.

### 🟡 Confirmed #5 — Handoff state thuần file-path

- Không `.claude/settings.json`, không hook, không state file.
- Commands take path arg; trong 1 session Claude nhớ từ context; cross-session mất.
- **Severity:** thấp vì Claude Code session-memory che được phần lớn.

### 🟢 Wrong prediction #6 — Vibe loop convergence tự nó OK

- adversarial-dev có bounded retries, pass threshold, stop conditions rõ.
- Pain thật là 3 mismatch ở trên làm loop không chạy đúng, không phải loop mechanics.

### 🟢 Weak prediction #7 — Command discovery

- CLAUDE.md §3 routing table đủ cho PO. Không phải pain thật.

## Reframe

| PO dự đoán | Thực tế |
|---|---|
| Handoff loss | Stack + plan_dir + rubric mismatch `/team-vibe` ↔ `adversarial-dev` |
| Vibe loop struggle | Hệ quả của 3 mismatch, KHÔNG phải loop mechanics |
| Command discovery | Không phải pain — false alarm |
| Wiki not compound | Đúng, tệ hơn — 2 hệ thống disconnect |

4 pain → 2 root cause thật: (1) `/team-vibe` ↔ `adversarial-dev` integration, (2) wiki retrieval dead path.

## Approaches Evaluated

### Approach A — Align `/team-vibe` với adversarial-dev (surgical)

1. **Stack override:** `/team-vibe` prompt explicit "stack = Next.js + CF Workers + shadcn, override adversarial-dev default".
2. **PRD → plan bridge:** step mới — planner agent đọc PRD ghi `plans/{date}-{slug}/spec.md` theo adversarial-dev format + breakdown sprints từ PRD scope. Set plan_dir, pass cho adversarial-dev → skip Phase 0.
3. **Rubric bridge:** force adversarial-dev eval chỉ score Functionality (PRD-spec-able). Design/Originality/Craft = fixed 7 hoặc N/A. PO muốn "Playwright pass", không muốn "design taste" block vibe.

- ✅ Fix #1, #2, #3 (tất cả critical).
- ❌ Không fix wiki.
- Cost: sửa 1 file (`.claude/commands/team-vibe.md`), ~30 dòng. 0.5 ngày.
- Risk: override có thể break khi upstream adversarial-dev update → document rõ trong comment.

### Approach B — Wiki retrieval (kill dead path)

1. **Normalize storage:** `/team-learn` giữ ghi `wiki/<category>/`. **Xoá** `wiki` skill khỏi `.claude/skills/` vì dùng `.omc/wiki/` path khác gây confusion.
2. **Inject wiki index:** thêm bash step đầu mỗi `/team-research|brainstorm|new-prd`:
   `grep -l -i '<keywords từ $ARGUMENTS>' wiki/**/*.md | head -3`
   → agent read top 3 trước khi làm.
3. **Retro nudge:** `/team-eval` done print "Chạy `/team-learn 'retro: <slug>'` để ingest learnings?"

- ✅ Fix #4 (wiki compound).
- ❌ Không fix vibe.
- Cost: sửa 4 command file, xoá 1 skill. ~1 ngày.
- Risk: grep naive có thể miss/inject rác — chấp nhận cho MVP.

### Approach C — Session state + `/team-status` (REJECTED)

Approach từ brainstorm trước, giờ rõ là YAGNI violation. #5 severity thấp, Claude Code session-memory che được. **Skip.**

### Approach D — Live dogfood before fix (REJECTED)

User đã chọn static trace first. Static trace confirm đủ bug, live dogfood không đổi kết luận, skip.

## Recommended Solution

**A + B.** Skip C, D.

Tổng: ~1.5 ngày, sửa 5 file, xoá 1 skill. Không redesign kiến trúc, không đụng 7-command structure, giữ core (3-role, meta-repo scaffold, karpathy+adversarial-dev mandate, slash-first).

### Rationale

- A fix 3 critical bug với cost thấp nhất.
- B fix dead path với cost trung bình, không blocking A.
- Không có A thì B vô nghĩa (vibe chưa chạy được).
- Không có B thì A đủ ship MVP, wiki compound là phase 2.
- Core preserved 100% — tất cả sửa ở bên trong command prompt, không thay command surface.

## Implementation Considerations

### Files to modify

| File | Approach | Change |
|---|---|---|
| `.claude/commands/team-vibe.md` | A1, A2, A3 | +~30 dòng: stack override, PRD→plan bridge step, rubric override |
| `.claude/commands/team-research.md` | B2 | +5 dòng: grep wiki/ step đầu |
| `.claude/commands/team-brainstorm.md` | B2 | +5 dòng: grep wiki/ step đầu |
| `.claude/commands/team-new-prd.md` | B2 | +5 dòng: grep wiki/ step đầu |
| `.claude/commands/team-eval.md` | B3 | +3 dòng: nudge /team-learn cuối report |
| `.claude/skills/wiki/` | B1 | Xoá (conflict với /team-learn path) |
| `templates/prd.md` | A3 support | Thêm note "acceptance criteria sẽ dùng làm Functionality rubric cho adversarial-dev" |

### Karpathy guardrails (must comply)

- **Surgical:** mỗi file change < 30 dòng, không refactor side effects.
- **Surface assumptions:** A1 override assume Next.js/CF/shadcn là hard default — ghi rõ trong prompt.
- **No overcomplication:** B2 dùng `grep` CLI, KHÔNG build hook/wiki-skill/embedding.
- **Verifiable:** mỗi approach có success criteria cụ thể dưới đây.

## Success Metrics & Validation

### A — Vibe integration (verify bằng live dogfood sau fix)

- [ ] `/team-vibe prd/habit-tracker.md` chạy không confuse stack → `build/package.json` có Next.js, không có Vite.
- [ ] Sau step 2, tồn tại `plans/{date}-habit-tracker/spec.md` từ PRD, không phải từ Planner re-plan.
- [ ] adversarial-dev eval report chỉ có Functionality score, không có Originality/Craft scoring Playwright failures.
- [ ] Loop convert (pass hết acceptance criteria) trong ≤3 retries với PRD hợp lệ.

### B — Wiki compound (verify bằng 2-project test)

- [ ] `/team-research` có bash grep output hiển thị `wiki/` files liên quan hoặc "no match".
- [ ] Agent cite ít nhất 1 wiki reference nếu match có.
- [ ] `wiki/` skill không còn trong `.claude/skills/`.
- [ ] `/team-eval` cuối report in prompt suggest `/team-learn`.

## Risks & Mitigations

| Risk | Mitigation |
|---|---|
| A1 stack override drift khỏi upstream adversarial-dev | Comment rõ "override Next.js/CF/shadcn, intentional conflict with upstream React+Vite default" |
| A2 planner agent re-run Planner vì không đọc PRD đúng cách | Pass PRD path + spec.md path explicit trong prompt, verify spec.md tồn tại trước khi gọi adversarial-dev |
| A3 fixed Design=7 làm mất tín hiệu "app xấu" | Chấp nhận — PRD không spec design thì eval không nên gate. PO chạy `/team-eval` sau để catch |
| B1 xoá wiki skill breaking session nào đó dùng nó | Grep toàn repo `wiki_ingest\|wiki_query\|wiki_add` — confirm 0 matches trước khi xoá |
| B2 grep naive match false positive | Chấp nhận MVP, có thể upgrade sang keyword-extract sau nếu pain xuất hiện |

## Next Steps & Dependencies

1. **Verify tiền đề:** grep repo `wiki_ingest|wiki_query|wiki_add` — confirm không có usage trước khi xoá wiki skill.
2. **Plan creation:** chuyển brainstorm này thành implementation plan (3 phase: A, B, verification).
3. **Implement A:** 0.5 ngày — 1 file change.
4. **Implement B:** 1 ngày — 4 file change + 1 delete.
5. **Live dogfood:** chạy thử với 1 topic siêu nhỏ (e.g., "habit tracker 1 screen"). Nếu A/B fail → new iteration.
6. **Retro:** ghi `retro.md` với what worked/what didn't, optional ingest vào `wiki/retros/`.

## Open Questions

- Stack default — Next.js **App Router** + **CF Workers** chạy được không? CF Workers không support Node runtime đầy đủ, có thể cần CF Pages + edge runtime. Cần verify lúc dogfood, không phải bây giờ.
- `adversarial-dev` là upstream 3rd-party skill hay in-house? Nếu in-house có thể edit trực tiếp skill thay vì override ở `/team-vibe`. Nếu in-house, có approach "A-prime" rẻ hơn — sửa default stack trong adversarial-dev skill thẳng. Cần PO confirm ownership.
- Wiki retrieval: có nên dùng `ck:docs-seeker` thay vì grep? `docs-seeker` skill có sẵn, structured hơn. Nhưng overkill cho MVP — defer.
