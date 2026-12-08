---
paths:
  - "**/src/test/**/*.java"
---

# Java test rules

- Follow the test framework and conventions already configured.
- Reuse existing fixtures, builders, factories, and test data utilities.
- Test observable behavior and meaningful edge cases; avoid private implementation details.
- Cover success, validation, boundary, and failure behavior as appropriate.
- Use mocks at appropriate boundaries; prefer real domain objects and focused tests.
- Keep tests deterministic: control time, randomness, ordering, and external dependencies.
- Do not delete, skip, weaken, or loosen assertions to hide a defect.
- Add integration tests when framework wiring, persistence, transactions, serialization, or external boundaries are affected.
- Run focused tests first, then broader verification when practical.
