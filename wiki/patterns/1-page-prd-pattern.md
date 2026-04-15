# Pattern: 1-Page PRD

_Promoted: 2026-04-14_
_Source: team avengers-repo MVP design_

## Problem
PRD truyền thống dài 5-10 trang → PO yếu viết ko nổi, dev không đọc, AI ko parse được tốt.

## Solution
PRD ép xuống 1 trang với 6 mục bắt buộc:
1. Problem
2. Users
3. Success metrics
4. Scope (≤7)
5. Out-of-scope (≤5)
6. Acceptance criteria (testable)

## Why it works
- PO không có chỗ trốn vào fluff
- Dev đọc 2 phút hiểu hết
- Acceptance criteria feed thẳng vào `/team-eval` Playwright
- Karpathy compliant: surgical, verifiable

## When to use
- Mọi PRD trong Consumer AI

## When NOT to use
- Product cần regulatory approval (cần spec dài hơn)
- Hệ thống enterprise có 50+ stakeholders

## Template
Xem `templates/prd.md` trong avengers-repo.

## Anti-patterns cần tránh
- Persona dài 1 trang riêng → cắt còn 2 dòng
- Generic metrics ("improve UX") → bắt buộc số đo được
- Acceptance criteria không testable → reject
