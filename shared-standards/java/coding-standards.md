# Java coding standards

- Follow the repository's configured Java release and formatter.
- Prefer clear names, cohesive classes, focused methods, and explicit contracts.
- Keep methods short enough to understand; split only when extraction improves meaning or reuse.
- Prefer immutability for value objects where practical.
- Use `java.time` for new date/time code.
- Use `BigDecimal` for exact decimal monetary calculations with deliberate scale/rounding.
- Avoid magic values; use named constants or domain types.
- Avoid mutable static state and side-effecting streams.
- Use try-with-resources for owned closeable resources.
- Avoid unnecessary Optional fields and parameters.
- Avoid premature abstractions and unnecessary inheritance.
- Do not optimize without evidence, but avoid obvious N+1 queries and unbounded operations.
