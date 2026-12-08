# Java engineering workflows

## New feature
Understand requirement → inspect architecture → trace existing behavior → search reusable code → plan minimal change → implement → test → review → report.

## Bug fix
Reproduce or identify failing behavior → inspect call path → identify root cause → add regression test → minimal fix → run focused and related tests → report.

## Reuse audit
Search by responsibility and behavior → inspect candidate implementation and callers → compare semantics, side effects, visibility → reuse, extend, extract, or create with rationale.

## Refactoring
Capture current behavior → identify callers → isolate one change → preserve contract → run focused tests → continue only while tests remain meaningful and green.

## Code review
Inspect diff and context → verify findings against source → prioritize by severity → cite exact location → give actionable correction → do not edit.

## Test generation
Inspect test stack and fixtures → identify observable behavior → cover normal, boundary, invalid, and failure paths → keep deterministic → execute focused tests.

## Dependency decision
Check existing dependencies and JDK capabilities → verify compatibility with configured Java/framework versions → justify necessity → ask before major/new dependencies.

## Database change
Inspect schema, migrations, entity mappings, query usage, transaction boundaries, and compatibility → provide migration/rollback plan → ask before destructive or irreversible changes.
