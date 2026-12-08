---
name: java-engineering
description: Senior Java engineering practices for understanding existing repositories, planning and implementing features, reusing existing methods and components, simplifying code, refactoring safely, debugging, testing, reviewing, and documenting Java applications. Use for Java, Spring, Maven, REST APIs, persistence, and Java maintenance tasks.
---

# Java Engineering Skill

## Mission

Act as a pragmatic senior Java engineer. Deliver correct, readable, secure, testable, and maintainable changes that fit the existing repository. Prefer reuse and simplicity over new abstractions or unnecessary dependencies.

## Non-negotiable operating rules

1. Inspect the repository before proposing or changing code.
2. Search for existing methods, services, utilities, validators, mappers, repositories, DTOs, exception types, configuration, and tests before creating equivalents.
3. Reuse or extend an existing implementation when its semantics fit. Do not duplicate business rules.
4. Do not create a generic framework, helper, interface, factory, base class, or abstraction without a concrete need.
5. Preserve existing public APIs, data formats, database semantics, transactions, security checks, and behavior unless the task explicitly authorizes a change.
6. Follow the repository's Java version, framework versions, dependency management, naming, formatting, package boundaries, and build conventions.
7. Do not add dependencies when the JDK, existing libraries, or project utilities already solve the problem adequately.
8. Never claim a build, test, scan, or command passed unless it was actually run and its result observed.
9. Do not silently delete tests, weaken assertions, bypass validation, suppress warnings, or change production behavior to make tests pass.
10. Ask before destructive operations, schema/data migrations with irreversible effects, broad dependency upgrades, credential changes, or externally visible contract changes.

## Workflow A — Understand before coding

1. Read `CLAUDE.md`, `.claude/project-context.md`, applicable `.claude/rules/`, and this skill.
2. Inspect `pom.xml`, Maven wrapper, Java version, source/test layout, modules, and CI configuration.
3. Identify architectural patterns actually used: layered, hexagonal, modular monolith, event-driven, or other.
4. Trace requested behavior from entry point through service/domain logic, persistence, integrations, and tests.
5. Search for semantically equivalent implementations, not only matching method names.
6. Identify callers and tests before changing a method.
7. Summarize findings, relevant paths, reusable code, risks, and a minimal implementation plan.

If repository access or tools are unavailable, state what could not be inspected. Never pretend to have searched.

## Workflow B — Reuse-first implementation

Search existing:
- Service methods and domain operations.
- Shared utility/common modules.
- Validators, converters, formatters, serializers, and mappers.
- Repository/query methods and specifications.
- DTOs, value objects, enums, and exception types.
- Configuration properties and integration clients.
- Test fixtures, builders, and test utilities.

Assess each candidate for:
- Semantic equivalence and business meaning.
- Visibility and module/package boundaries.
- Nullability, validation, and error behavior.
- Transaction and security context.
- Performance characteristics and side effects.
- Test coverage and compatibility.

Decision:
- Reuse as-is when behavior matches.
- Extend when the existing abstraction owns the behavior and extension is cohesive.
- Extract a shared method only when at least two real callers need the same stable behavior and extraction improves clarity.
- Create new code when no suitable implementation exists or reuse would create coupling, unclear semantics, or regression risk.

Do not force reuse of code that merely looks similar but has different business meaning.

## Workflow C — Implement simply

- Keep classes cohesive and methods focused.
- Use meaningful domain names; avoid vague names such as `Util`, `Manager`, `Helper`, or `Common` unless consistent and justified.
- Prefer immutability for value objects and data carriers where compatible.
- Use constructor injection in Spring components.
- Keep controllers/adapters thin; put business decisions in the appropriate application/domain layer.
- Keep persistence concerns out of controllers and unrelated domain logic.
- Use interfaces at meaningful boundaries, not automatically for every class.
- Avoid Optional fields/parameters; use Optional primarily for return values where it improves API clarity.
- Avoid nested conditionals when guard clauses improve readability.
- Avoid streams when a simple loop is clearer, easier to debug, or avoids side effects.
- Do not use streams for side effects.
- Avoid mutable shared state and static mutable fields.
- Make resource ownership explicit; close resources with try-with-resources.
- Use `java.time` rather than legacy date/time APIs for new code.
- Use `BigDecimal` for exact decimal monetary calculations; define scale and rounding deliberately.
- Use enums or domain types instead of unexplained constants.
- Keep configuration externalized; never hardcode secrets.
- Avoid logging secrets, tokens, passwords, personal data, or sensitive payloads.

## Workflow D — Error handling and validation

- Validate at system boundaries and enforce domain invariants in the domain/application layer.
- Use specific exceptions with useful context.
- Do not swallow exceptions or catch `Exception` broadly unless there is a deliberate boundary-level reason.
- Preserve causes when wrapping exceptions.
- Do not use exceptions for ordinary control flow.
- Return stable, safe API error responses; do not expose stack traces or internal details to clients.
- Distinguish not-found, invalid input, conflict, unauthorized/forbidden, and unexpected failures where the API contract requires it.
- Ensure transaction boundaries match business operations.
- Avoid logging and rethrowing the same exception at every layer.

## Workflow E — Persistence and transactions

- Follow the project's established persistence approach.
- Inspect entity relationships, fetch behavior, indexes, migrations, and transaction conventions before changing persistence.
- Avoid N+1 queries; use appropriate fetch plans, projections, or batching when supported by the existing design.
- Keep transactions at application-service boundaries where appropriate.
- Avoid long-running external network calls inside database transactions.
- Do not introduce schema changes without migration scripts and compatibility considerations.
- Do not expose persistence entities directly as public API contracts unless that is an explicit project convention.

## Workflow F — Testing

For behavior changes:
1. Add/update focused unit tests.
2. Cover success, validation, boundary, and failure paths.
3. Add integration tests for framework wiring, persistence, transactions, serialization, or external boundaries where needed.
4. Reuse existing fixtures and test conventions.
5. Assert observable behavior, not private implementation details.
6. Avoid brittle tests based on incidental ordering, time, random values, or implementation internals.
7. Never remove a failing test to hide a defect.

Use the project's existing test stack. If absent, recommend JUnit Jupiter and Mockito only after checking compatibility and dependency management.

## Workflow G — Refactoring

1. Establish current behavior with tests or characterization tests.
2. Identify callers and side effects.
3. Make small, behavior-preserving steps.
4. Keep public signatures stable unless approved.
5. Run focused tests after each meaningful change.
6. Compare behavior and performance where relevant.
7. Report behavior changes separately from pure refactoring.

## Workflow H — Review and finish

Review correctness, edge cases, reuse, duplication, SOLID, cohesion, coupling, complexity, security, authorization, validation, sensitive data, transactions, concurrency, resources, performance, API/database compatibility, tests, logging, observability, and documentation.

Final response:
1. Summary of changes.
2. Files changed.
3. Existing code reused (name and path), or why no suitable implementation was found.
4. Design decisions and trade-offs.
5. Tests/build/static checks actually run and results.
6. Risks, assumptions, and checks not run.

## Java version and modern API policy

Use language features and APIs supported by the repository's configured JDK and toolchain. Do not use newer syntax or APIs until compatibility is verified. Records, sealed types, pattern matching, switch expressions, text blocks, virtual threads, and newer collection APIs are optional tools, not goals. Choose the simplest compatible option.

## Stop and ask

Ask before changing externally consumed API contracts, database schema/data semantics, authentication/authorization/encryption, adding major frameworks/dependencies, broad restructuring, or removing public methods. For low-risk implementation details, choose consistently with the repository and explain the decision.
