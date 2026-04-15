# Product Consumer AI — Avengers-Repo

> Source of truth cho workflow đội Product Consumer AI.
> File này được Claude Code auto-load mọi session trong project con.

## 1. Context

**Team:** Product (PM) + Designer + Developer.
**MVP scope:** Workflow nội bộ đội Product trước, mở rộng full team sau.

**2 Goals:**
- **G1** — PO ship được product truyền thống: (a) vibe-code app, hoặc (b) PRD + prototype.
- **G2** — PO ship được AI Agent với specific knowledge domain.

**2 Painpoints cần giải:**
- **P1** — AI usage hiện là cá nhân, không có chuẩn chung.
- **P2** — Skill gap, AI mới chỉ dùng cho research, chưa dùng để deliver.

## 2. Working principles (MANDATORY)

### 2.1 Karpathy guidelines — auto-activate every session
Trước khi làm BẤT KỲ task nào, activate skill `karpathy-guidelines`. 4 rules ép buộc:

1. **Surgical changes only** — không bundle nhiều thay đổi không liên quan.
2. **Surface assumptions** — mọi suggestion phải nói rõ giả định ngầm.
3. **No overcomplication** — không generate code/doc "phòng hờ tương lai".
4. **Verifiable success criteria** — mọi deliverable phải kèm cách verify.

### 2.2 YAGNI / KISS / DRY
PRD 1 trang, không 10 trang. Code đơn giản, không clever. Không lặp lại logic.

### 2.3 PO-first
Ưu tiên dùng **slash command** (`/team-*`) thay vì freestyle prompt. Slash command đã được opinionated cho Team way.

### 2.4 Deliverable-driven
Mọi session phải hướng tới 1 trong 3 deliverable:
- **Vibe-code app** (chạy được)
- **PRD + prototype spec** (Designer/Dev pickup)
- **Vertical AI Agent** (skill đi sâu vào domain hẹp — phase 2)

## 3. Workflow routing

| Khi PO muốn… | Chạy command | Skill/Agent activate |
|---|---|---|
| Research thị trường/user/competitor | `/team-research <topic>` | `research` skill + `researcher` agent |
| Brainstorm ý tưởng | `/team-brainstorm <problem>` | `brainstorm` skill + `brainstormer` agent |
| Viết PRD 1 trang | `/team-new-prd <product>` | `plan` skill + `planner` agent + template |
| Vibe-code từ PRD | `/team-vibe <prd-path>` | **MANDATORY** `adversarial-dev` skill + `fullstack-developer` |
| Eval app vibe-code | `/team-eval <build-path>` | `adversarial-dev` evaluator + `tester` |
| Lên spec prototype cho Dev | `/team-prototype <prd-path>` | `ui-ux-designer` agent + `shadcn-ui-design` |
| Ingest knowledge mới vào master wiki | `/team-learn <topic-or-source>` | `researcher` + `code-reviewer` (evaluator) + `wiki` skill |

**Quy tắc:** PO không biết chọn command nào → đọc lại bảng này, KHÔNG freestyle.

### 3.1 Knowledge ingestion pipeline

Master wiki phải **nở theo thời gian** từ nhiều nguồn (web, paper, repo khác, session learning). Pipeline:

```
source → /team-learn → research → evaluator → PO confirm → wiki/{category}/
```

Evaluator check 5 tiêu chí: uniqueness, quality, fit, reusability, karpathy compliance. Verdict INGEST/REFINE/REJECT. Chi tiết trong `.claude/commands/team-learn.md`.

## 4. Folder conventions (project con)

```
my-product/
├── CLAUDE.md # inherit từ avengers-repo qua team-init
├── .claude/ # agents/skills/commands inherit
├── research/ # output từ /team-research
├── prd/ # output từ /team-new-prd
├── plans/ # output từ planner
├── build/ # output từ /team-vibe (Next.js + Cloudflare Workers)
├── prototype/ # output từ /team-prototype
└── retro.md # PO viết khi xong, contribute về master wiki
```

## 5. Quality bars

### 5.1 PRD checklist (1 trang, không hơn)
- [ ] Problem (user pain cụ thể)
- [ ] Users (ai dùng, persona ngắn)
- [ ] Success metrics (số đo được)
- [ ] Scope (bullet, ≤7 items)
- [ ] Out-of-scope (bullet, ≤5 items)
- [ ] Acceptance criteria (testable, dùng cho `/team-eval`)

### 5.2 Research checklist
- [ ] Sources (≥3, có link)
- [ ] Key findings (bullet, ngắn)
- [ ] Implications (so what)
- [ ] Open questions

### 5.3 Vibe-code acceptance
- [ ] Pass `/team-eval` (adversarial-dev evaluator)
- [ ] Mọi acceptance criteria từ PRD đều test pass
- [ ] Deploy được lên Cloudflare Workers (stack default)

## 6. Stack defaults

- **Vibe-code:** Next.js (App Router) + Cloudflare Workers
- **UI:** shadcn/ui + Tailwind
- **Hosting:** Cloudflare (Workers, Pages, R2, D1)
- Lý do: simple, edge-first, miễn phí cho MVP.

PO không tự đổi stack trừ khi có lý do nghiêm túc — viết vào PRD.

## 7. Wiki contribution (about LLM Wiki pipeline — chi tiết sau)

- Sau khi project xong → PO viết `retro.md` ngắn (what worked / what didn't / pattern reusable).
- Maintainer pull retro về `wiki/retros/` của master.
- Pattern reusable lên `wiki/patterns/`.
- Domain knowledge tích luỹ vào `wiki/domain/`.

## 8. Reuse stack (ClaudeKit skills khuyến khích)

Đã có sẵn trong `.claude/skills/`:
- `karpathy-guidelines` — MANDATORY auto-activate
- `adversarial-dev` — vibe-code Generator→Evaluator loop
- `research`, `plan`, `brainstorm` — core PO workflow
- `web-frameworks`, `devops`, `shadcn-ui-design` — stack execution
- `wiki` — LLM wiki pipeline (sẽ define chi tiết sau)
- `verify`, `cook`, `claude-md` — quality + onboarding

## 9. Behavioral guardrails (đọc kỹ)

- KHÔNG tự thêm agent/skill mới vào project con — request maintainer thêm vào master.
- KHÔNG generate code/doc "for future" — chỉ build cái cần ngay.
- KHÔNG skip `/team-eval` sau `/team-vibe` — bắt buộc loop.
- KHÔNG viết PRD dài >1 trang — cắt bớt scope.
- KHÔNG dùng stack khác Next.js + Cloudflare trừ khi có justification trong PRD.

---

**Maintainer:** @cxzharry (phase 1, sẽ recruit lieutenants sau 2-3 tháng).
**Contribution:** PR vào master, cần 1 approval từ maintainer.
