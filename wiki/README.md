# Team Wiki

LLM Wiki cho đội Product Consumer AI — knowledge base compound qua sessions.

## Structure

| Folder | Purpose |
|---|---|
| [`domain/`](./domain/) | Consumer AI domain knowledge (sản phẩm, market, user insights) |
| [`patterns/`](./patterns/) | Reusable patterns (PRD, research, vibe-code, prototype) |
| [`examples/`](./examples/) | Case studies — "PO X đã build Y trong Z giờ" |
| [`retros/`](./retros/) | Project retros — what worked, what didn't |

## Contribution rules

1. PR vào master, cần 1 approval từ maintainer.
2. Mỗi entry phải có context (date, author, project link).
3. Pattern reusable → `patterns/`. Project-specific → `retros/`.
4. KHÔNG dump raw chat — distil insight ngắn.

## Pipeline (chi tiết sau)

LLM Wiki pipeline sẽ define cách auto-extract insight từ project sessions vào wiki. Phase 2.

## Status

MVP — folder structure created 2026-04-14. Chưa có content thật.
