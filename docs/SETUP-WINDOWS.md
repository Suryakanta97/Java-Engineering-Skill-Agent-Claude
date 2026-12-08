# Claude Code setup — Windows

## Prerequisites

- Claude Code installed and authenticated.
- PowerShell.
- A Java repository you can safely modify.
- Git recommended, so changes can be reviewed and reverted.

## Option A — Install personal skill

From the extracted package directory, run:

```powershell
.\scripts\install-personal-skill.ps1
```

The script copies the `java-engineering` skill to:

`$HOME\.claude\skills\java-engineering\SKILL.md`

It does not overwrite an existing skill unless `-Force` is supplied.

## Option B — Install project files

From the extracted package directory:

```powershell
.\scripts\install-claude-project.ps1 -ProjectPath "C:\work\my-java-project"
```

It copies `CLAUDE.md`, `.claude/`, and `shared-standards/` into the repository. Existing files are skipped by default.

To overwrite existing files, use `-Force` only after reviewing them:

```powershell
.\scripts\install-claude-project.ps1 -ProjectPath "C:\work\my-java-project" -Force
```

## Verify

1. Change to your project directory.
2. Start Claude Code.
3. Ask: `Use the java-engineering skill. Perform a read-only analysis of this repository. Do not edit files.`
4. Check that Claude reads `CLAUDE.md`, the skill, project context, and relevant rules.
5. Ask Claude to use `java-architect` for a planning-only review.
6. Ask Claude to use `java-reviewer` for a read-only review.

If a subagent is not available, verify the `.claude/agents/*.md` files and YAML frontmatter, then restart the session.

## First-run audit prompt

Use this prompt:

> Use the java-engineering skill. Perform a read-only audit of this repository. Identify Java version, Maven modules, framework versions, architecture, package conventions, test stack, build commands, and CI checks. Map existing reusable services, methods, validators, mappers, repositories, exception handlers, configuration, and test fixtures. Identify duplicate logic and maintainability risks. Do not edit files. Cite paths and explain uncertainty.

Update `.claude/project-context.md` with confirmed facts only.

## Important

- The `settings.json` is a conservative starting point. Review it for your environment and Claude Code version.
- Permission deny rules are supplementary safeguards, not a substitute for secret management.
- No hooks are enabled by default. Add hooks only after choosing and testing exact commands.
- Keep human review, version control, tests, and CI enabled.
