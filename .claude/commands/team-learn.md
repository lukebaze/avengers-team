---
name: team-learn
description: Deep research topic/source, evaluate, suggest ingest vào master wiki
---

# /team-learn $ARGUMENTS

Topic hoặc source: **$ARGUMENTS**

Mục đích: đưa knowledge mới từ nguồn ngoài (web, paper, repo khác, session learning) vào master wiki của team — có kiểm soát qua evaluator, không dump raw.

## Steps (4 phase, không skip)

### Phase 1 — Research
1. **Activate** `karpathy-guidelines` + `research` skill.
2. **Delegate** `researcher` agent:
   - Nếu `$ARGUMENTS` là URL/path → đọc + extract.
   - Nếu là topic → gather ≥3 sources diverse (≥1 primary, ≥1 secondary).
3. **Draft knowledge note** theo Karpathy format:
   ```
   # <title>
   ## Context (1 line: why this matters)
   ## Key insights (≤5 bullet, actionable)
   ## Sources (≥3, link + 1 line why relevant)
   ## When to apply
   ## When NOT to apply
   ## Verifiable (how to check it works)
   ```

### Phase 2 — Evaluator (thẩm định)
4. **Delegate** `code-reviewer` agent trong "knowledge review" mode. Check 5 tiêu chí:

   | Check | Pass nếu |
   |---|---|
   | Uniqueness | KHÔNG duplicate với wiki/ hiện tại (grep title + key terms) |
   | Quality | Sources credible, insights actionable, có "so what" |
   | Fit | Xác định category: `domain` / `patterns` / `examples` |
   | Reusability | Apply được cho ≥2 project khác nhau |
   | Karpathy | Có verifiable criteria, không overcomplication, surface assumption |

5. **Verdict** (1 trong 3):
   - **INGEST** — pass hết 5 check → sẵn sàng merge
   - **REFINE** — fail 1-2 check → đề xuất fix cụ thể, loop lại Phase 1
   - **REJECT** — fail ≥3 check → không đáng ingest, explain tại sao

### Phase 3 — Suggestion
6. **Print report** cho PO:
   ```
   📚 Knowledge: <title>
   🎯 Category: <domain|patterns|examples>
   ✅ Verdict: <INGEST|REFINE|REJECT>
   📝 Draft preview: (20 dòng đầu)
   📂 Target path: wiki/<category>/<date>-<slug>.md
   ```
7. **Wait for PO confirm** (Y/n/edit):
   - Y → tiến Phase 4
   - n → save draft vào `wiki/drafts/<date>-<slug>.md` (soft, không commit)
   - edit → hỏi PO muốn sửa gì, loop Phase 1

### Phase 4 — Contribute
8. **Write** draft vào `wiki/<category>/<date>-<slug>.md`.
9. **Update** `wiki/<category>/README.md` index (add link mới vào).
10. **Git commit** (nếu trong git repo):
    ```
    knowledge: add <title> to wiki/<category>

    Source: <primary source link>
    Verdict: INGEST by /team-learn evaluator
    ```
11. **Print** next step: "Contribute về master: push PR vào avengers-team repo".

## Karpathy guardrails
- KHÔNG ingest raw chat log — phải distil.
- KHÔNG ingest content thiếu verifiable criteria.
- KHÔNG tạo category mới — chỉ dùng `domain` / `patterns` / `examples` / `retros` / `drafts`.
- KHÔNG auto-push — PO phải review diff trước.
- Nếu uniqueness fail → đề xuất **update** file hiện tại, không create duplicate.

## Success criteria
- File `wiki/<category>/<slug>.md` tồn tại với đủ 7 section Karpathy format
- Index README của category đã update
- Git commit tạo được với message đúng convention
- PO đọc 2 phút hiểu "so what" và "when to apply"

## Examples

```bash
# Research 1 topic
/team-learn "RAG evaluation metrics 2026"

# Ingest từ URL
/team-learn "https://arxiv.org/abs/2501.xxx"

# Promote learning từ session hiện tại
/team-learn "session insight: vibe-code adversarial loop gotchas"
```
