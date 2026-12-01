---
description: Explain how to pull a Jira story into docs/user-story.md (user runs the script)
argument-hint: <JIRA-KEY>
---
`docs/user-story.md` is read-only for agents (see `.claude/hooks/protect-files.ps1`), so do NOT
write it and do NOT run the sync script yourself. The human runs it.

Argument: `$ARGUMENTS` (a Jira issue key such as PROJ-123).

1. Check that `scripts/sync-jira-story.ps1` exists. Never ask the user to paste a token into chat.
2. Tell the user to run, in their own terminal (token stays in env vars only):
   ```powershell
   $env:JIRA_BASE_URL  = 'https://<company>.atlassian.net'
   $env:JIRA_EMAIL     = '<email>'          # Cloud only; omit for Server/Data Center PAT
   $env:JIRA_API_TOKEN = '<token>'
   ./scripts/sync-jira-story.ps1 -IssueKey $ARGUMENTS -DryRun   # preview
   ./scripts/sync-jira-story.ps1 -IssueKey $ARGUMENTS           # write docs/user-story.md
   ```
3. After they confirm it ran, show `git diff docs/user-story.md`, then ask whether to run
   `/sdlc` (incremental, since the story changed) or `/sdlc-e2e` (full restart).
