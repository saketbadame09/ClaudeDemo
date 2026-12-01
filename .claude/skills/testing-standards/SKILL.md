---
name: testing-standards
description: Test conventions and required edge cases for the app module. Use when writing tests or judging test coverage.
---
# Testing standards

- Write tests first; one behaviour per test; names read as `method_condition_expectedResult`.
- Unit tests: JUnit 5, AssertJ, Mockito. Integration tests: `@SpringBootTest` with Testcontainers PostgreSQL (no H2).
- Time comes from the injectable test `Clock` (TestClockConfig), never real sleeps.
- Every endpoint needs: happy path, not found, another user's resource (must look like not found), missing field, invalid field, missing / invalid / expired token.
- Auth also needs: duplicate email, wrong password, rate limiting.
- Assert error bodies match the FR-21 format and contain no secrets or stack traces.
- Commands, run from `<app>/`: `mvn test` (unit) and `mvn clean verify` (full run plus coverage). Line coverage target is 80% or more.
- Never disable, skip or weaken a test to get green; report the bug instead.
