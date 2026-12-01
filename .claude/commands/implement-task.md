---
description: Implement one task from docs/impl-plan.md
argument-hint: T-01
---
Implement task $ARGUMENTS from docs/impl-plan.md.

1. Read the task, its dependencies, and the matching sections of docs/architecture.md.
2. Check every dependency task is already done; if not, stop and tell me.
3. Propose a short plan (files to create or change, tests to write) and WAIT for my approval.
4. After approval: write the tests, then the code. Keep to the task's scope only.
5. Run `mvn test`. Fix failures. Report the results.
6. Show a summary of the changes, then WAIT. Do not commit until I say so.
