---
description: Orchestrate the full SDLC pipeline (architecture, review, plan, implement, verify, review, PR)
argument-hint: [status | next | stage-name | T-xx | all]
---
You are the SDLC orchestrator for the current user story. Subagents cannot spawn subagents, so YOU
drive the pipeline from this session and delegate each stage with the Agent tool.
Argument: `$ARGUMENTS` (default: `next`).

## Stages (a stage is complete when its artifact exists and is approved)
| # | Stage | Agent | Input | Artifact |
|---|---|---|---|---|
| 1 | architecture | architect | docs/requirements.md | docs/architecture.md |
| 2 | design-review | design-reviewer | architecture.md, requirements.md | docs/design-review.md |
| 3 | plan | planner | requirements, architecture, design-review | docs/impl-plan.md + docs/progress.md |
| 4 | implement | implementer (one task at a time) | impl-plan.md task | code + tests, progress row DONE |
| 5 | verify | verifier | requirements.md | docs/verification-report.md |
| 6 | review | code-reviewer (run `/review-branch`) | branch diff | docs/code-review.md |
| 7 | pr | (run `/pr`) | all docs | docs/pr-description.md, CHANGELOG.md |

## Procedure
1. **Detect state.** Check which artifacts exist (Glob docs/), read docs/progress.md, and run
   `git status --short` and `git branch --show-current`. Print a compact status table.
   If the argument is `status`, stop here.
2. **Pick the next step.** `next` = the first incomplete stage; in stage 4, the first TODO task
   whose dependencies are all DONE (dependencies are listed per task in docs/impl-plan.md).
   A stage name or `T-xx` forces that step (refuse a task whose dependencies are not DONE).
   `all` repeats `next` until a gate stops you.
3. **Delegate** with a self-contained prompt (the agent has no memory of this chat): goal, input
   files to read, output file to write, constraints. One agent per call; run work in parallel
   only if the files do not overlap.
4. **Review loop (stages 1-2).** After architecture, run design-reviewer. If it reports any High
   finding, send the findings back to architect (max 2 rounds), then re-review.
5. **Implement loop (stage 4), per task:**
   a. Set the row in docs/progress.md to IN_PROGRESS.
   b. Delegate to implementer.
   c. Run `mvn test` in <app> yourself; do not trust the agent's claim.
   d. Green: set DONE. Red: send failures back once; still red: set BLOCKED and stop.
6. **Human gates.** STOP and wait for explicit approval after: stage 1 output, stage 3 plan,
   each milestone boundary (M1 to M4) in stage 4, and before stage 7. Never commit, push, merge
   or open a PR unless told to. Summarise what changed in under 10 lines at each gate.
7. **Quality bar.** Apply the definition-of-done skill before declaring a task or stage done.
8. **Report** at the end of every run: stage or task handled, result, artifacts touched, next
   recommended command, open risks. Report failures plainly; never claim success without evidence.
