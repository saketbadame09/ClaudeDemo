---
name: definition-of-done
description: Checklist an SDLC stage or task must meet before it is marked done. Use before updating docs/progress.md or ending a pipeline stage.
---
# Definition of done

Task (stage 4):
- [ ] All tests listed in the task exist and pass; the full existing suite is still green (`mvn test` run fresh).
- [ ] Only files in the task's scope changed (`git status` checked).
- [ ] No hard-coded secrets, no `System.out`, no TODO left without a task ID.
- [ ] Traceable to the requirement IDs named in the task.
- [ ] docs/progress.md row updated by the orchestrator, not the implementer.

Stage (1-3, 5-7):
- [ ] Artifact file exists, is complete and cites requirement IDs.
- [ ] Reviewer findings rated High are resolved or explicitly accepted by the user.
- [ ] Numbers in reports (tests, coverage) come from a real run in this session.
- [ ] Nothing committed or pushed without user instruction.
