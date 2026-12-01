---
description: Build and run the full verification suite for the current user story
---
Verify the implementation against docs/requirements.md.

1. Build a requirements-to-test traceability matrix: for every FR and NFR, name
   the test(s) that prove it. List any requirement with no test.
2. For each gap, write the missing test (happy path AND edge cases: not found,
   another user's task, invalid token, expired token, missing and invalid fields,
   duplicate email, rate limiting). Do not change production code; if a test
   reveals a bug, report it and stop.
3. Run `mvn clean verify` and report: tests run/failed/skipped, line coverage.
4. Output the results as a table.
