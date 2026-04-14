---
name: team-new-prd
description: Viết PRD 1 trang theo team template
---

# /team-new-prd $ARGUMENTS

Product: **$ARGUMENTS**

## Steps

1. **Activate** `karpathy-guidelines` + `plan` skill.
2. **Detect input mode:**
 - Nếu `$ARGUMENTS` đã chứa đủ thông tin (problem, users, scope...) hoặc PO đã attach file research/brief → SKIP interview, fill template trực tiếp.
 - Nếu chỉ có product name → tiến hành phỏng vấn dưới đây.
3. **Phỏng vấn PO** qua 5 câu hỏi (chờ trả lời từng câu, KHÔNG đoán):
 - Q1: Problem cụ thể là gì? User đau ở đâu?
 - Q2: Ai là user chính? 1 persona ngắn.
 - Q3: 3 success metrics đo được?
 - Q4: 3-7 features in scope? Cái gì out-of-scope?
 - Q5: 3-5 acceptance criteria testable bằng Playwright?
4. **Fill template** `templates/prd.md` từ câu trả lời.
5. **Output** vào `prd/{slug}.md`.
6. **Self-review** checklist cuối PRD: ≤1 trang, mọi mục có content, acceptance criteria testable.

## Karpathy guardrails
- KHÔNG dài quá 1 trang. Cắt scope nếu dài.
- KHÔNG generate persona/metric "phòng hờ" — chỉ cái PO confirm.
- Acceptance criteria phải testable (verifiable success).
- Stack mặc định: Next.js + Cloudflare Workers. Đổi → ghi lý do.

## Success
- File `prd/{slug}.md` tồn tại
- Pass full checklist trong template
- 1 trang, không hơn
