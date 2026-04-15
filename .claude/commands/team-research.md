---
name: team-research
description: Research thị trường/user/competitor theo team template, lưu vào research/
---

# /team-research $ARGUMENTS

Topic cần research: **$ARGUMENTS**

## Steps (bắt buộc theo thứ tự)

1. **Activate** skill `karpathy-guidelines` đầu tiên.
2. **Wiki lookup (compound knowledge):** chạy bash `grep -rl -i -E "<2-3 keyword từ $ARGUMENTS>" wiki/ 2>/dev/null | head -3`. Nếu có match → read top 3 file, cite trong "Key findings" với prefix `[wiki:<path>]`. Nếu không match → note "no wiki hit" trong report, tiếp tục.
3. **Activate** skill `research`.
4. **Delegate** cho agent `researcher` để gather sources (≥3 nguồn có link).
5. **Output** vào `research/{date}-{slug}.md` theo template `templates/research-report.md`:
 - Goal
 - Sources (≥3, có link)
 - Key findings (bullet)
 - Implications (so what — actionable)
 - Open questions
6. **Verify** checklist cuối file.

## Karpathy guardrails
- KHÔNG generate finding không có nguồn.
- KHÔNG implications chung chung — phải actionable.
- ≤2 trang. Cắt bớt nếu dài.

## Success
- File `research/{date}-{slug}.md` tồn tại
- Pass checklist Verifiable
- PO đọc trong 5 phút hiểu được "so what"
