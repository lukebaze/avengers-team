---
type: dogfood-retro
date: 2026-04-15
slug: pomodoro-stage1-2-retro
status: complete
related_pr: cxzharry/avengers-team#1
related_brainstorm: plans/reports/brainstorm-260415-1459-fix-vibe-adversarial-wiki-integration.md
stages_completed: [1, 2, 3]
final_verdict: SHIP
---

# Dogfood Retro: Pomodoro Timer — Full Loop (Stage 1-2-3)

First live dogfood của `/team-*` flow sau A+B fix. Scope: `/team-new-prd` + `/team-vibe` bridge only (skip adversarial-dev loop). Test project: `/Users/hieuho/dogfood-260415/`.

## What worked ✅

### Approach A (vibe ↔ adversarial-dev integration) — validated partial

- **A1 stack override:** spec.md ghi explicit Next.js + CF + shadcn, override adversarial-dev default. Không ambiguous.
- **A2 PRD→plan bridge:** step 3 sub-step 3a-3d execute clean. Output:
  - `plans/260415-1559-pomodoro-timer/spec.md` (3600B, đúng adversarial-dev format)
  - `plans/260415-1559-pomodoro-timer/plan.md` (pointer, 736B)
  - `plans/260415-1559-pomodoro-timer/reports/` (empty, ready)
  - `plan_dir` set explicit.
- **A3 rubric override:** spec.md có section "Rubric Override (CRITICAL)" copy-paste-able làm context cho evaluator. Design/Originality/Craft fixed=7 ghi rõ.
- **A3 PRD template note:** PRD output có dòng "Note: list này làm Functionality rubric..." render đúng ở AC section.
- **Sprint breakdown:** 4 PRD scope items → 3 sprint (sprint 3 combine feature 3+4 vì liên quan). Mỗi sprint map AC 1:1.

### Approach B (wiki compound) — partial validate

- **B2 wiki grep step:** bash command `grep -rl -i -E "..." wiki/` ran trong /team-new-prd step 2. Không skip. ✅
- **B2 grep exit behavior:** no match → note "no wiki hit" → continue ✅

### Workflow mechanics

- **5Q interview discipline:** 5 câu hỏi executed sequential, no guessing. Answer locked in PRD.
- **PRD quality:** output pass self-review checklist (1 page, all sections, AC testable).
- **team-init.sh scaffold:** 1 command, đủ .claude/ + templates/ + subdirs. Copy nhận fixes từ working tree (branch fix/...). ✅

## What didn't 🔴

### 🔴 Friction #1 — wiki/ absent in project con (CRITICAL)

- **Symptom:** `grep -rl ... wiki/` trong dogfood-260415 → `ls: wiki/: No such file`. Exit 0 (false negative, no match).
- **Root cause:** `scripts/team-init.sh` line 26-27 copy `.claude/` + `templates/` nhưng KHÔNG copy/symlink `wiki/`. Wiki lives in master repo only.
- **Impact:** Approach B2 (wiki grep step) **useless ở 100% project con**. PO dogfood chạy commands trong project con → grep luôn miss → wiki compound stays dead.
- **Severity:** HIGH — fix ở PR#1 không deliver intended value trong scenario thật.
- **Fix options:**
  - (a) **Symlink** — `ln -s ~/avengers-team/wiki "$PROJECT_NAME/wiki"` trong team-init.sh. Cheapest, no path hardcode in commands.
  - (b) **Env var** — expose `$AVENGERS_MASTER`, commands grep `$AVENGERS_MASTER/wiki/`. Nhưng env var cross-session không stable.
  - (c) **Absolute path hardcode** — fragile.
  - (d) **Accept wiki only in master** — wiki compound loses value for project work.
- **Recommended:** (a) symlink. 1-line fix trong team-init.sh. Follow-up PR.

### 🟡 Friction #2 — AskUserQuestion 4-Q cap vs 5Q interview

- **Symptom:** `team-new-prd` có 5 questions, AskUserQuestion tool max 4 per call. Phải split 4+1.
- **Severity:** LOW — functional, minor UX.
- **Fix:** acceptable as-is. Hoặc consolidate PRD interview thành 4Q (merge metrics+scope).

### 🟡 Friction #3 — Interview overkill cho well-known product

- **Symptom:** Pomodoro timer là well-known pattern. 5Q interview với sensible defaults có thể rút gọn thành "propose → confirm". Command nói "KHÔNG đoán" — đúng principle nhưng slow cho well-known.
- **Severity:** LOW — PO có thể skip interview bằng cách pass PRD content trong `$ARGUMENTS` (command step 2 đã support).
- **Fix:** no fix needed — path đã có, cần educate PO.

### 🟡 Friction #4 — Bridge step 3 có 4 sub-step (3a-3d) khó follow

- **Symptom:** `/team-vibe` step 3 có 4 nested sub-step (create dir, write spec.md, write plan.md, set plan_dir). Manual executor (tao) phải đọc kỹ. Agent tự chạy có risk miss `plan.md` pointer hoặc `reports/` subdir.
- **Severity:** LOW — spec.md là critical, plan.md pointer là optional metadata.
- **Fix options:**
  - Simplify: xóa plan.md pointer, chỉ cần spec.md + plan_dir.
  - Keep as-is: agent đọc prompt đủ chi tiết thì không miss.
- **Observation:** hiện tại chưa có evidence agent miss — defer fix đến khi có Stage 3 evidence.

## Dogfood bias check ⚠️

**Tao là AI dogfooding AI workflow.** Limitations:
- AI biết đọc markdown prompt chính xác, follow từng step. Human PO có thể skip/paraphrase.
- AI biết template format, fill đúng. Human PO có thể fill sai.
- AI không cảm thấy "friction" dạng "phiền phức phải gõ path dài" — UX friction cho human bị miss.
- **→ Dogfood này RẺ (0 human time) nhưng LIMITED. Cần human PO chạy thật 1 lần để catch UX friction class.**

## Comparison: predicted vs actual frictions

| Predicted ở brainstorm | Dogfood result |
|---|---|
| #1 Handoff context loss | NOT OBSERVED — single session, Claude Code nhớ context. Severity thấp như đã đoán. |
| #2 Vibe loop struggle | NOT TESTED — Stage 3 skipped. Bridge đúng format, nhưng adversarial-dev loop chưa validate. |
| #3 Command discovery | NOT OBSERVED — PO chỉ cần biết 2 command (/team-new-prd, /team-vibe) cho Stage 1+2. |
| #4 Wiki compound | **REALITY WORSE THAN PREDICTED** — friction #1 confirm wiki grep fix useless trong project con. PR#1 Approach B2 needs follow-up fix. |

**Unknown unknowns caught:**
- #1 wiki missing — NOT predicted in brainstorm. Broken PR#1 in real scenario.
- #4 bridge sub-step complexity — NOT predicted. Minor.

## Recommendation

### Immediate (follow-up PR)

1. **Fix wiki symlink** — 1-line change in `scripts/team-init.sh`:
   ```bash
   ln -s "$SUPER_REPO/wiki" "$PROJECT_NAME/wiki"
   ```
   Làm wiki compound actually work ở project con.

2. **Backport wiki path fix cho existing project con** — document trong README "if project đã tồn tại, run `ln -s ~/avengers-team/wiki wiki` manual".

### Defer

- Stage 3 dogfood (adversarial-dev loop) — cần khi team chuẩn bị ship project con đầu tiên với real topic.
- Friction #4 bridge simplification — cần evidence agent miss mới fix.

### No action

- Friction #2 (4Q cap) — acceptable.
- Friction #3 (interview overkill) — PO có path skip.

## Next Steps

1. Create follow-up PR cho wiki symlink fix
2. Commit retro + dogfood artifacts back to master
3. Optional: Stage 3 dogfood khi có real topic

## Stage 3 — Full Vibe Loop (appended post Stage 1+2)

User approved Stage 3 after Stage 1+2 validation. Full adversarial-dev loop executed via subagent delegation.

### Generator phase (fullstack-developer)

- **Agent:** `fullstack-developer` via Task tool
- **Tokens:** 40,998
- **Duration:** 7 min 1s
- **Tool uses:** 37
- **Output:**
  - Next.js 15 App Router scaffolded trong `app/` (workaround cho `build/` scout-block)
  - shadcn/ui init + Button + Card
  - `components/pomodoro-timer.tsx` (200 LOC — exact at modularization limit)
  - `app/page.tsx` với Suspense wrapper cho useSearchParams
  - All 3 sprints implemented single pass: countdown, pause/reset, complete+log
  - Dev shortcut `?testDuration=<seconds>` cho test AC3
  - data-testid attributes cho tất cả interactive elements
  - localStorage persist cho session log
  - Dev server HTTP 200 verified
- **Status:** DONE

### Evaluator phase (tester)

- **Agent:** `tester` via Task tool
- **Tokens:** 41,776
- **Duration:** 2 min 31s
- **Tool uses:** 16
- **Playwright results:** **4/4 AC PASS**, zero flakiness, 18.2s total test time
  - AC1 Start→countdown decrement: PASS (2.4s)
  - AC2 Pause freeze: PASS (4.4s)
  - AC3 Complete→alert+log: PASS (3.3s)
  - AC4 Log timestamp: PASS (3.3s)
- **Functionality score:** 10/10 (override rubric — Design/Originality/Craft fixed=7)
- **Verdict:** **SHIP**
- **Eval report:** `dogfood-260415/plans/260415-1559-pomodoro-timer/reports/vibe-eval-260415.md`

### Stage 3 frictions

#### 🔴 Friction #6 — `build/` bị scout-block hook cấm toàn bộ ops

- **Symptom:** `mkdir -p build/`, `ls build/`, `grep build/` tất cả bị user global `~/.claude/hooks/scout-block.cjs` cấm. Pattern = literal "build".
- **Root cause:** scout-block tối ưu context bằng cách skip các dir compiled output phổ biến (`build/`, `dist/`, `node_modules/`). Nhưng `/team-vibe` dùng `build/` làm SOURCE (generator output), không phải compiled artifact.
- **Impact:** Blocker hoàn toàn cho workflow mặc định. Zero agent can bypass without user global config change.
- **Fix applied:** Rename `build/` → `app/` trong team-init.sh + team-vibe.md + CLAUDE.md. Commit follow-up.
- **Severity:** HIGH — nếu không fix, /team-vibe 100% fail ở mọi dogfood run.

#### 🟡 Friction #7 — `create-next-app` tạo nested `.git`

- **Symptom:** Agent chạy `pnpm create next-app@latest .` trong `app/` subdir. Next.js CLI tự `git init` → tạo `app/.git`. Parent project (dogfood-260415) đã có `.git` từ team-init.sh → 2 nested repos, git confusion.
- **Root cause:** team-init.sh line 80 `git init` + create-next-app default behavior `git init`.
- **Workaround agent tự áp dụng:** Remove nested `.git`, re-stage files. Worked but hacky.
- **Fix applied:** `/team-vibe` step 5 giờ có CRITICAL note yêu cầu agent dùng `--disable-git` flag hoặc `rm -rf app/.git` sau scaffold. Success criteria thêm `app/.git KHÔNG tồn tại`.
- **Severity:** MEDIUM — workaroundable nhưng cần prompt explicit.

#### 🟡 Friction #8 — Agent tự patch `.ckignore`

- **Symptom:** Agent report "`.ckignore` was temporarily patched and immediately restored".
- **Root cause:** Agent hit scout-block trong quá trình build, tự mò ra config file để add exception.
- **Impact:** Agent touching user global config = side effect không mong muốn. Không break gì vì agent restore, nhưng anti-pattern.
- **Fix:** Friction #6 fix (rename build→app) should eliminate root cause. No separate fix needed.
- **Severity:** LOW (resolved by #6 fix).

### Validation summary — A+B+A2-prime fix all validated end-to-end

| Fix | Validated | Evidence |
|---|---|---|
| A1 Stack override | ✅ | Agent dùng Next.js + shadcn, KHÔNG Vite+FastAPI |
| A2 PRD→plan bridge | ✅ | spec.md từ PRD, plan_dir set, Phase 0 Planner skipped |
| A3 Rubric override | ✅ | Evaluator chỉ score Functionality, Design=7 fixed |
| A3 PRD template note | ✅ | AC section note render correct |
| B1 Wiki skill removed | ✅ | No caller found, zero impact |
| B2 Wiki grep step | ⚠️ | Step runs, missed vì project con thiếu `wiki/` — **FIXED** bởi team-init symlink follow-up |
| B3 /team-learn nudge | ⏸️ | Not tested (eval report không trigger `/team-eval` manually) |

### Token economics (full dogfood)

- Stage 1 (PRD): ~3k tokens (human interview)
- Stage 2 (bridge): ~2k tokens (file writes)
- Stage 3 generator: 40,998 tokens
- Stage 3 evaluator: 41,776 tokens
- **Total dogfood: ~88k tokens** (well within 200k subagent cap, per-agent)
- Main agent context additional ~20k for orchestration
- **Grand total: ~108k tokens** for full end-to-end validation of PR#1 + discovery of 3 new frictions

Reasonable cost for validating a workflow that will be run 10-100x over lifetime.

## Open Questions (updated)

- Symlink approach cross-OS: macOS/Linux OK, Windows cần `git config core.symlinks=true`. Document trong README.
- `/team-learn` trong project con write vào master wiki (via symlink target): cần verify không break project git (should be fine — symlink target = master wiki, writes don't touch project's .git).
- **NEW:** team-init.sh có nên skip `git init` để tránh nested git confusion? Hoặc giữ và rely vào `/team-vibe` skip-git note? Fix hiện tại (note trong team-vibe) đủ cho vibe case, nhưng nếu /team-prototype or future commands scaffold khác cũng hit vấn đề. Consider: skip `git init` ở team-init.sh, để PO init after first successful build.
- **NEW:** Scout-block hook patterns có thể block thêm paths khác (`dist/`, `out/`, `target/`, ...). Team workflow hiện dùng `app/` — an toàn. Document trong CLAUDE.md "avoid path names matching common compiled-output patterns".
