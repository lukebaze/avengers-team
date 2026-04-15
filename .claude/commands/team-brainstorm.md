---
name: team-brainstorm
description: Brainstorm giải pháp/ý tưởng với trade-off analysis
---

# /team-brainstorm $ARGUMENTS

Problem cần brainstorm: **$ARGUMENTS**

## Steps

1. **Activate** `karpathy-guidelines`.
2. **Wiki lookup (compound knowledge):** chạy bash `grep -rl -i -E "<2-3 keyword từ $ARGUMENTS>" wiki/ 2>/dev/null | head -3`. Nếu có match → read top 3 file, reference trong options với prefix `[wiki:<path>]`. Nếu không match → note "no wiki hit", tiếp tục.
3. **Activate** `brainstorm` skill.
4. **Delegate** cho `brainstormer` agent.
5. Output: 3-5 options, mỗi option có:
 - Mô tả 1 dòng
 - Pros (≤3 bullet)
 - Cons (≤3 bullet)
 - Effort estimate (S/M/L)
6. **Recommendation** ở cuối + lý do.
7. Lưu vào `brainstorm/{date}-{slug}.md`.

## Karpathy guardrails
- KHÔNG đề xuất option "for future" — chỉ cái có thể làm ngay.
- Surface assumption mỗi option.
- Recommendation phải có verifiable success.

## Success
- File brainstorm/{date}-{slug}.md tồn tại
- ≥3 options
- Có recommendation rõ ràng
