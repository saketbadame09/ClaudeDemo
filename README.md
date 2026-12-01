# TestSDLCwithHumanLoop

SDLC pipeline driven by Claude Code agents, with a human approval gate between major stages.

## Start a new user story
1. Pull the story from Jira (runs in your terminal, token stays in env vars):
   ```powershell
   $env:JIRA_BASE_URL='https://jiraeu.epam.com'; $env:JIRA_API_TOKEN='<PAT>'
   ./scripts/sync-jira-story.ps1 -IssueKey <KEY> -DryRun
   ./scripts/sync-jira-story.ps1 -IssueKey <KEY>
   ```
   This writes `docs/user-story.md`. Agents cannot edit it (see `.claude/hooks/protect-files.ps1`).
2. Create `docs/requirements.md` from the story (also protected, human-owned).
3. Run `/sdlc` and approve at each gate. `/sdlc status` shows progress.

## Layout
- `.claude/agents` architect, design-reviewer, planner, implementer, verifier, code-reviewer
- `.claude/commands` `/sdlc` (human in the loop), `/sdlc-status`, `/verify`, `/pr`, `/review-branch`, `/implement-task`, `/jira-sync`
- `.claude/skills` definition-of-done, spring-conventions, testing-standards
- `.claude/hooks` block secrets and dangerous commands, protect source-of-truth files

## Notes
- `<app>` in the agents and commands means the Maven project directory chosen in `docs/architecture.md`.
- `spring-conventions` and `testing-standards` assume Java 21 / Spring Boot; edit them if the new story uses another stack.
