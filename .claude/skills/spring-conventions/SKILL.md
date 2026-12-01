---
name: spring-conventions
description: Java 21 / Spring Boot coding conventions for the app module. Use when writing or reviewing production code in <app>.
---
# Spring conventions (app module)

- Package root `com.example.tasks`; layers: controller, service, repository. Controllers hold no business logic.
- Inject `Clock`; never call `Instant.now()` or `LocalDateTime.now()` in production code.
- Secrets and environment values come from `AppProperties` / env vars; no defaults for secrets, never log them.
- Every task and user query is owner-scoped (`...AndOwnerId`). No unscoped `findById`, `findAll` or `delete` for tasks.
- Errors: throw `ApiException` subclasses; one `GlobalExceptionHandler` produces the FR-21 error body. No stack traces or exception messages in responses.
- Constructor injection only, `final` fields, no field `@Autowired`. DTOs are records with Bean Validation annotations.
- Schema changes only through Flyway migrations; Hibernate stays on `ddl-auto=validate`.
- Keep methods short and names self-explanatory; extract duplicated logic into a shared method.
- Source of truth for behaviour: docs/requirements.md; for structure: docs/architecture.md.
