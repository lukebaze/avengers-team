---
name: team-new-prd
description: Viết PRD 1 trang theo team template
---

# /team-new-prd $ARGUMENTS

Product: **$ARGUMENTS**

## Steps

1. **Activate** `karpathy-guidelines` + `plan` skill.
2. **Wiki lookup (compound knowledge):** chạy bash `grep -rl -i -E "<2-3 keyword từ $ARGUMENTS>" wiki/ 2>/dev/null | head -3`. Nếu có match → read top 3 file (đặc biệt `wiki/patterns/1-page-prd-pattern.md`), apply pattern nếu relevant. Note wiki references trong open questions nếu cần PO confirm.
3. **Detect input mode:**
 - Nếu `$ARGUMENTS` đã chứa đủ thông tin (problem, users, scope...) hoặc PO đã attach file research/brief → SKIP interview, fill template trực tiếp.
 - Nếu chỉ có product name → tiến hành phỏng vấn dưới đây.
4. **Phỏng vấn PO** qua 5 câu hỏi (chờ trả lời từng câu, KHÔNG đoán):
 - Q1: Problem cụ thể là gì? User đau ở đâu?
 - Q2: Ai là user chính? 1 persona ngắn.
 - Q3: 3 success metrics đo được?
 - Q4: 3-7 features in scope? Cái gì out-of-scope?
 - Q5: 3-5 acceptance criteria testable bằng Playwright?
5. **Fill template** `templates/prd.md` từ câu trả lời.
6. **Output** vào `prd/{slug}.md`.
7. **Self-review** checklist cuối PRD: ≤1 trang, mọi mục có content, acceptance criteria testable bằng Playwright (sẽ dùng làm Functionality rubric cho `/team-vibe`).

## Karpathy guardrails
- KHÔNG dài quá 1 trang. Cắt scope nếu dài.
- KHÔNG generate persona/metric "phòng hờ" — chỉ cái PO confirm.
- Acceptance criteria phải testable (verifiable success).
- Stack mặc định: Next.js + Cloudflare Workers. Đổi → ghi lý do.

## Success
- File `prd/{slug}.md` tồn tại
- Pass full checklist trong template
- 1 trang, không hơn
