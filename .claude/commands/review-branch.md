---
description: Structured review of the branch against the 7-area checklist
---
Use the code-reviewer agent. Review all changes on this branch
(`git diff main...HEAD`) and evaluate each area below.

1. Correctness: does each component behave as specified in docs/requirements.md?
   Check each FR against code and tests.
2. Security: are secrets excluded from logs and responses? Is user input validated?
   Is the ownership check applied on every task operation? Check JWT config.
3. Error handling: are all failures handled (not found, invalid token, DB errors,
   bad JSON)? Is the FR-21 error format used everywhere?
4. Test coverage: do tests cover the happy path AND not-found, foreign-task,
   missing-field and invalid-input cases? Report line coverage.
5. Code clarity: are names self-explanatory and the logic easy to follow?
6. DRY: any duplicated logic that should become a shared method?
7. Dependency safety: list direct dependencies and versions and flag known-vulnerable ones.

Output: one table per area (or "no findings" with evidence), then a prioritized
fix list. Don't change any code.
