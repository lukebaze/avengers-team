---
name: team-prototype
description: PRD → prototype spec cho Designer/Dev pickup
---

# /team-prototype $ARGUMENTS

PRD path: **$ARGUMENTS**

## Steps

1. **Activate** `karpathy-guidelines` + `shadcn-ui-design` skill.
2. **Read PRD** từ $ARGUMENTS.
3. **Delegate** cho `ui-ux-designer` agent.
4. **Output** vào `prototype/{slug}-spec.md` gồm:
 - Screen list (≤7 screens cho MVP)
 - Mỗi screen: layout ASCII/wireframe + components shadcn cần
 - User flow (numbered steps)
 - State machine (nếu có)
 - Empty/loading/error states
5. **Optional:** generate Figma plan nếu PO yêu cầu.

## Karpathy guardrails
- KHÔNG design ≥7 screens cho MVP.
- KHÔNG vẽ animation/micro-interaction trừ khi PRD yêu cầu.
- Mọi screen phải map tới scope PRD.

## Success
- File `prototype/{slug}-spec.md` tồn tại
- Dev đọc xong code được trong 1 ngày
- Mỗi screen có wireframe + component list
