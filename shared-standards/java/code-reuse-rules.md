# Reuse-first rules

Before creating a method, class, utility, validator, mapper, repository query, DTO, or exception:
1. Search the repository for the behavior and responsibility.
2. Inspect candidate implementation and its callers.
3. Compare semantics, null/error behavior, side effects, transaction/security context, visibility, and performance.
4. Reuse as-is if behavior matches.
5. Extend an existing cohesive abstraction if it owns the responsibility.
6. Extract shared logic only when multiple real callers need the same stable behavior and extraction clarifies ownership.
7. Create new code only when reuse is unsuitable; document why.

Do not force reuse of superficially similar code with different business meaning. Avoid both duplication and over-generalization.
