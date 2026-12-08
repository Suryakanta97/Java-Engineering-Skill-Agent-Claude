# Testing standards

- Use the test framework already configured.
- Test observable behavior, not private implementation details.
- Cover success, invalid input, boundaries, and failures.
- Keep tests deterministic; control clocks, randomness, ordering, and external systems.
- Reuse fixtures and builders.
- Mock external boundaries; avoid excessive mocking of internal collaborators.
- Add integration tests for wiring, persistence, transactions, serialization, and security boundaries where appropriate.
- Never remove or weaken tests to conceal defects.
