---
description: Show pipeline stage completion and task progress
---
Without delegating anything, report: which of docs/architecture.md, design-review.md,
impl-plan.md, verification-report.md, code-review.md and pr-description.md exist; counts of
TODO/IN_PROGRESS/DONE/BLOCKED rows in docs/progress.md; the next runnable task (all dependencies
DONE, per docs/impl-plan.md); current branch and `git status --short`. Output one compact table
and a one-line recommendation for the next `/sdlc` step.
