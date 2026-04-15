# Product Consumer AI — Avengers-Repo

> Source of truth cho workflow đội Product (PM/Designer/Dev). Auto-load mọi session.
> **Human docs:** `README.md`. **Wiki:** `wiki/README.md`. CLAUDE.md này chỉ cho agent.

## 1. Context

- **Team:** Product (PM) + Designer + Developer.
- **Deliverables:** vibe-code app | PRD + prototype spec | vertical AI agent.
- **Non-negotiable:** `karpathy-guidelines` mandatory, slash command first, deliverable-driven.

## 2. Working principles (MANDATORY)

### 2.1 Karpathy guidelines — auto-activate every session
Trước khi làm BẤT KỲ task nào, activate skill `karpathy-guidelines`. 4 rules ép buộc:

1. **Surgical changes only** — không bundle thay đổi không liên quan.
2. **Surface assumptions** — mọi suggestion nói rõ giả định ngầm.
3. **No overcomplication** — không generate "phòng hờ tương lai".
4. **Verifiable success criteria** — mọi deliverable kèm cách verify.

### 2.2 YAGNI / KISS / DRY
Không build trước khi cần. Đơn giản hơn clever. Không lặp logic.

### 2.3 PO-first
Ưu tiên slash command (`/team-*`) thay vì freestyle prompt. Command đã opinionated.

### 2.4 Deliverable-driven
Mọi session phải hướng tới 1 trong 3 deliverable ở §1. Không ship kết quả lạc scope.

## 3. Workflow routing

| Khi PO muốn… | Chạy command | Skill/Agent activate |
|---|---|---|
| Research thị trường/user/competitor | `/team-research <topic>` | `research` skill + `researcher` agent |
| Brainstorm ý tưởng | `/team-brainstorm <problem>` | `brainstorm` skill + `brainstormer` agent |
| Viết PRD 1 trang | `/team-new-prd <product>` | `plan` skill + `planner` agent |
| Vibe-code từ PRD | `/team-vibe <prd-path>` | **MANDATORY** `adversarial-dev` + `fullstack-developer` |
| Eval app vibe-code | `/team-eval <build-path>` | `adversarial-dev` evaluator + `tester` |
| Spec prototype cho Dev | `/team-prototype <prd-path>` | `ui-ux-designer` + `shadcn-ui-design` |
| Ingest knowledge vào wiki | `/team-learn <topic-or-source>` | `researcher` + `code-reviewer` evaluator |

**Quy tắc:** PO không biết chọn command nào → đọc bảng này, KHÔNG freestyle.

Task-specific quality bars (PRD checklist, acceptance criteria...) sống trong `templates/*.md` và `.claude/commands/team-*.md` — agent load khi invoke command, không cần duplicate ở đây.

## 4. Folder conventions (project con)

```
my-product/
├── CLAUDE.md        # inherit từ avengers-repo qua team-init
├── .claude/         # agents/skills/commands inherit
├── research/        # output /team-research
├── prd/             # output /team-new-prd
├── plans/           # output planner
├── app/             # output /team-vibe (Next.js + Cloudflare Workers) — renamed from build/ to avoid scout-block hook
├── prototype/       # output /team-prototype
└── retro.md         # PO viết khi xong, contribute về master wiki
```

## 5. Stack defaults

- **Vibe-code:** Next.js (App Router) + Cloudflare Workers
- **UI:** shadcn/ui + Tailwind
- **Hosting:** Cloudflare (Workers, Pages, R2, D1)

Đổi stack chỉ khi có justification ghi trong PRD.

## 6. Skills auto-activate

- **Mandatory every session:** `karpathy-guidelines`
- **Mandatory cho `/team-vibe`:** `adversarial-dev`
- **Rest:** discover trong `.claude/skills/`, activate khi command yêu cầu.

## 7. Behavioral guardrails

- KHÔNG tự thêm agent/skill mới vào project con — request maintainer cập nhật master.
- KHÔNG generate code/doc "for future" — chỉ build cái cần ngay.
- KHÔNG skip `/team-eval` sau `/team-vibe` — bắt buộc loop.
- KHÔNG viết PRD dài >1 trang — cắt scope.
- KHÔNG dùng stack khác mặc định trừ khi PRD có justification.
- KHÔNG edit wiki/ trực tiếp — dùng `/team-learn` để có evaluator kiểm soát.

---

**Maintainer:** @cxzharry. **Contribution:** PR vào master, 1 approval.
