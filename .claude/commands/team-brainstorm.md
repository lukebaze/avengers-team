---
name: team-brainstorm
description: Brainstorm giải pháp/ý tưởng với trade-off analysis
---

# /team-brainstorm $ARGUMENTS

Problem cần brainstorm: **$ARGUMENTS**

## Steps

1. **Activate** `karpathy-guidelines`.
2. **Activate** `brainstorm` skill.
3. **Delegate** cho `brainstormer` agent.
4. Output: 3-5 options, mỗi option có:
 - Mô tả 1 dòng
 - Pros (≤3 bullet)
 - Cons (≤3 bullet)
 - Effort estimate (S/M/L)
5. **Recommendation** ở cuối + lý do.
6. Lưu vào `brainstorm/{date}-{slug}.md`.

## Karpathy guardrails
- KHÔNG đề xuất option "for future" — chỉ cái có thể làm ngay.
- Surface assumption mỗi option.
- Recommendation phải có verifiable success.

## Success
- File brainstorm/{date}-{slug}.md tồn tại
- ≥3 options
- Có recommendation rõ ràng
