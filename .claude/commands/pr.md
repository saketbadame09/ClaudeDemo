---
description: Prepare the PR for the current user story (description, changelog, checklist)
---
Prepare a pull request from this branch into main. Read: `git log main..HEAD`,
`git diff main...HEAD --stat`, docs/requirements.md, docs/code-review.md,
docs/verification-report.md, and the latest `mvn clean verify` output.

Write docs/pr-description.md with exactly these sections:

## Summary
2-3 sentences: what was built and why (the current user story).

## Changes Made
Bulleted list of every file or package added/modified, with the reason.

## Test Evidence
The real test summary (tests run/failed, coverage %) pasted from an actual
`mvn clean verify` run you perform now. Do not invent numbers.

## Known Limitations
Anything out of scope, deferred review findings, and accepted risks
(e.g. no token revocation, in-memory rate limiting).

## Reviewer Checklist
A tick-list of `- [ ]` items the reviewer must complete: requirements
coverage, ownership/privacy tests, no secrets in code or logs, error format,
coverage >= 80%, dependency scan clean, OpenAPI matches behaviour, docs updated.

Show me the file and WAIT. Do not push or create the PR.

Also check that CHANGELOG.md is up to date, and say so if it isn't.
