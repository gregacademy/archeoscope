---
name: ddd-change-review
description: Review a pull request, patch series, or diff against existing DDD big-picture maps. Use when asked to review a change for scope mismatch, unowned or duplicated domain logic, unenforced invariants, boundary violations, or to prepare evidence-backed review comments from a current-state map.
license: MIT
compatibility: Needs git and a POSIX shell. GitHub sources use the optional gh CLI.
---

Paths in this file are relative to this skill directory. The workspace root is the repository that holds `ddd-index.md`.

Each invocation reviews one change. Use the change under review, the supplied big-picture maps, and fresh code evidence. Do not reuse an earlier review in place of fresh evidence. Leave earlier runs untouched.

1. Accept a change reference — a pull request, base and head refs, or a diff — and one or more big-picture map paths. Accept a general map, a change-scoped map, or both. Resolve the maps from explicit paths first, then from the current run directory. If no map resolves, stop and report every path searched.
2. Read [the ledger](../../../ddd-index.md). Take the goal row "Review a change against the big picture" and load exactly what its Load column lists.
3. Follow `review-guideline.md`. Validate the combined maps before analysis. If a required section is missing without an explicit absence mark, stop and report the file and the section. Do not start with a partial frame.
4. Save the findings ledger, map corrections, and any comment artifacts in a new run directory under `.ddd-runs/` at the workspace root, outside the checkout. Create the directory if absent. Return the findings path and the review status.
