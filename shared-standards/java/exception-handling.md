# Exception handling

- Validate untrusted input at boundaries and enforce domain invariants in domain/application logic.
- Use specific exception types and meaningful messages without exposing sensitive data.
- Preserve causes when wrapping exceptions.
- Do not swallow exceptions or use exceptions for normal control flow.
- Catch exceptions only where the code can recover, translate, add context, or handle a boundary.
- Avoid logging and rethrowing the same exception at every layer.
- Return stable client-facing error contracts; never expose stack traces.
