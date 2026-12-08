---
paths:
  - "src/main/java/**/*.java"
  - "**/src/main/java/**/*.java"
---

# Java source rules

- Follow `CLAUDE.md` and the `java-engineering` skill.
- Inspect nearby classes and established patterns before editing.
- Search for behaviorally equivalent methods before creating new methods/classes.
- Reuse existing services, utilities, validators, mappers, repositories, DTOs, exceptions, and configuration where semantics match.
- Keep changes cohesive, readable, and minimal. Apply SOLID, DRY, KISS, and YAGNI pragmatically.
- Follow the configured Java version; do not introduce syntax/APIs newer than the toolchain.
- Prefer constructor injection; avoid field injection in Spring components.
- Keep controllers/adapters thin and business logic in the established application/domain layer.
- Validate untrusted input at boundaries and enforce domain invariants.
- Use specific exceptions; preserve causes; do not swallow failures.
- Do not log secrets, credentials, tokens, or sensitive payloads.
- Consider transaction boundaries, concurrency, resource lifecycle, query performance, and compatibility.
- Avoid speculative abstractions and unnecessary dependencies.
- Add/update tests for behavior changes.
