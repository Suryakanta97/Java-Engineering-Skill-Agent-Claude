# Project context — maintain with verified facts

Claude must verify these facts against repository files. Blank or `TBD` means unknown; never invent details.

## Project identity
- Project name: TBD
- Business purpose: TBD
- Repository/module layout: TBD

## Technology
- Java version/toolchain: TBD — verify Maven and CI
- Build tool: Maven — verify wrapper and configuration
- Spring Boot/framework version: TBD
- Persistence technology: TBD
- Database: TBD
- Messaging/integrations: TBD
- API style/versioning: TBD
- Deployment/runtime: TBD

## Architecture
- Architectural style: TBD — describe what source code actually uses
- Package conventions: TBD
- Module boundaries: TBD
- Transaction conventions: TBD
- DTO/mapping conventions: TBD
- Exception/error response conventions: TBD
- Security/authentication/authorization: TBD

## Commands
Replace with commands verified for this repository:
- Build: `./mvnw clean verify` (Windows: `mvnw.cmd clean verify`) if wrapper exists
- Unit tests: `./mvnw test`
- Package: `./mvnw package`
- Formatting/static analysis: TBD

Do not assume commands are valid until wrapper, plugins, profiles, and CI are inspected.

## Reusable code inventory
Discover from source rather than trusting a stale list:
- Shared utilities
- Validation and mapping
- Error handling
- Persistence helpers
- Security helpers
- Test fixtures/builders

## Constraints
- Backward compatibility: TBD
- Performance: TBD
- Security/privacy: TBD
- Migration: TBD
- Approved coding exceptions: TBD
