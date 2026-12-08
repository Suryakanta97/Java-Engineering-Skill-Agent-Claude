# Architecture and design

- Follow the architecture actually used in the repository.
- Keep responsibilities cohesive and dependencies understandable.
- Apply SOLID pragmatically, not mechanically.
- Prefer composition over inheritance where it reduces coupling.
- Keep transport, persistence, and integration details at their established boundaries.
- Keep controllers/adapters thin.
- Use interfaces at real boundaries or where substitution/testing benefits justify them.
- Avoid one-interface-per-class dogma, speculative microservices, CQRS, event sourcing, or generic frameworks without a concrete requirement.
