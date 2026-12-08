# Claude Java Engineering Skill Agent

A Claude Code-ready Java engineering package focused on repository understanding, reuse-first implementation, clean code, safe refactoring, testing, and evidence-based reviews.

## Contents

- `project-template/CLAUDE.md` — project entry-point instructions.
- `project-template/.claude/skills/java-engineering/SKILL.md` — reusable Java engineering skill.
- `project-template/.claude/agents/` — architect, reviewer, refactorer, and test engineer subagents.
- `project-template/.claude/rules/` — path-scoped Java, test, and security rules.
- `project-template/.claude/settings.json` — conservative example permissions; no automatic destructive commands or hooks.
- `shared-standards/` — detailed standards referenced by the project instructions.
- `scripts/install-claude-project.ps1` — copies the project template into a repository without overwriting existing files.
- `scripts/install-personal-skill.ps1` — installs the skill into the current Windows user's Claude Code skills directory.
- `docs/` — setup, workflows, and review checklist.

## Quick start — Windows

1. Extract this ZIP.
2. Open PowerShell in the extracted folder.
3. Install the personal skill:

   ```powershell
   .\scripts\install-personal-skill.ps1
   ```

4. Open PowerShell in the root of your Java project and run the project installer using its full path, for example:

   ```powershell
   & "C:\path\to\claude-java-engineering-agent\scripts\install-claude-project.ps1" -ProjectPath .
   ```

5. Review the files copied into your project. Edit `CLAUDE.md` and `.claude/project-context.md` with verified project facts.
6. Start or restart Claude Code in the project.

## Use in Claude Code

- Ask: `Use the java-engineering skill to inspect this repository and map reusable code. Do not edit files.`
- Invoke a subagent by asking Claude to use `java-architect`, `java-reviewer`, `java-refactorer`, or `java-test-engineer`.
- Skill invocation can also be requested explicitly with `/java-engineering` in Claude Code versions that expose the skill as a slash command.

## Safety

The package is instruction and workflow guidance, not a security boundary. Review proposed changes, keep CI enabled, and approve destructive operations, schema changes, dependency upgrades, and public API changes deliberately. The example settings file is intentionally conservative and does not grant blanket shell permissions.
