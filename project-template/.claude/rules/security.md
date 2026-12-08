---
paths:
  - "src/main/java/**/*.java"
  - "**/src/main/java/**/*.java"
  - "src/main/resources/**"
  - "**/src/main/resources/**"
---

# Security rules

- Never hardcode credentials, API keys, tokens, private keys, or passwords.
- Never log secrets or sensitive personal data.
- Validate and normalize untrusted input at appropriate boundaries.
- Enforce authorization on the server side; do not rely on UI checks.
- Use parameterized queries or safe framework query APIs; avoid string-concatenated SQL.
- Do not expose stack traces, internal identifiers, or sensitive implementation details in client-facing errors.
- Preserve existing authentication, authorization, encryption, and audit controls.
- Ask before changing security architecture, permissions, token handling, or cryptographic behavior.
