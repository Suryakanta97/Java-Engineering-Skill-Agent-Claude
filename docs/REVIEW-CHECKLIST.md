# Java pull request review checklist

## Correctness
- [ ] Business rules match the requirement.
- [ ] Null, empty, boundary, and invalid inputs are handled.
- [ ] Exceptions preserve useful context and causes.
- [ ] No accidental behavior or contract changes.

## Reuse and design
- [ ] Existing methods/components were searched before creating new ones.
- [ ] No duplicated business rules.
- [ ] Classes and methods have cohesive responsibilities.
- [ ] No speculative abstractions or unnecessary dependencies.
- [ ] SOLID/DRY/KISS/YAGNI applied pragmatically.

## Security
- [ ] Authorization is enforced at the correct boundary.
- [ ] Inputs are validated and outputs safely handled.
- [ ] Secrets and sensitive values are not hardcoded or logged.
- [ ] No unsafe query construction.
- [ ] Error responses do not expose internals.

## Reliability and performance
- [ ] Transaction boundaries are correct.
- [ ] Resources are closed.
- [ ] Shared state and concurrency are safe.
- [ ] No obvious N+1 or unbounded query issue.
- [ ] Timeouts/retries are appropriate for external calls.

## Tests and operations
- [ ] Tests cover changed behavior and regression cases.
- [ ] Tests are deterministic and meaningful.
- [ ] Logs are useful without sensitive data.
- [ ] Configuration is externalized.
- [ ] Documentation is updated where necessary.
- [ ] Build and checks actually ran; results are reported.
