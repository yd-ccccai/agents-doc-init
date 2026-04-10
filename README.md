# agents-doc-init

Standalone `agents-doc-init` skill for initializing and maintaining an agent-facing documentation system in repositories.

[中文说明](README.zh-CN.md)

## Claude Code Installation

```bash
cp -r skills/agents-doc-init ~/.claude/skills/
```

## Agent Skills Installation

> Compatible with the [agentskills.io](https://agentskills.io/home) specification

```bash
npx skills add https://github.com/yd-ccccai/agents-doc-init.git
```

## Available Skills

### agents-doc-init

Use when a repository needs an agent-facing documentation system with a short AGENTS.md, stable docs/ structure, a CLAUDE.md compatibility import shim, and ongoing verification for future changes.

## Skill Structure

Each skill contains:

- `SKILL.md` - agent operating guide
- `references/` - supporting documentation
- `scripts/` - automation scripts
