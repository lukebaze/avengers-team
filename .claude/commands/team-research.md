---
name: team-research
description: Research thị trường/user/competitor theo team template, lưu vào research/
---

# /team-research $ARGUMENTS

Topic cần research: **$ARGUMENTS**

## Steps (bắt buộc theo thứ tự)

1. **Activate** skill `karpathy-guidelines` đầu tiên.
2. **Activate** skill `research`.
3. **Delegate** cho agent `researcher` để gather sources (≥3 nguồn có link).
4. **Output** vào `research/{date}-{slug}.md` theo template `templates/research-report.md`:
 - Goal
 - Sources (≥3, có link)
 - Key findings (bullet)
 - Implications (so what — actionable)
 - Open questions
5. **Verify** checklist cuối file.

## Karpathy guardrails
- KHÔNG generate finding không có nguồn.
- KHÔNG implications chung chung — phải actionable.
- ≤2 trang. Cắt bớt nếu dài.

## Success
- File `research/{date}-{slug}.md` tồn tại
- Pass checklist Verifiable
- PO đọc trong 5 phút hiểu được "so what"
