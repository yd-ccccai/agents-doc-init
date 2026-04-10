# Document Templates

Use these as minimal English templates for target repositories. Adapt repo facts, commands, and paths, but keep the structure compact.

## Root README.md documentation section

```md
## Documentation

- `AGENTS.md`: short operating guidance for coding agents
- `docs/index.md`: index of stable, reusable project documentation
- `docs/log.md`: append-only history for targeted retrieval
```

## Root AGENTS.md

```md
# AGENTS.md

## Repo Snapshot

- <what this repo is>
- <key directories or entrypoints>

## Runbook

- Install: `<verified command>`
- Run: `<verified command>`
- Test: `<verified command>`

## Validation Commands

- `<primary test command>`
- `<agent-doc verifier command>`

## Engineering Rules

- <repo-specific rule 1>
- <repo-specific rule 2>

## Documentation Rules

- Keep this file short. Use it as a map, not a manual.
- Use docs/ only for stable, reusable, long-lived documentation. Never keep drafts, one-off analysis, or temporary notes there.
- Treat docs/log.md as a retrieval surface. Do not load it in full; retrieve only the relevant slices by date, keyword, or topic.
- When behavior, config, routes, build outputs, jobs, or integration boundaries change, update docs in the same change and run the agent-doc verifier before finishing.

## Done Criteria

- relevant code checks pass
- agent-doc verifier passes
- docs were updated in the same change when required
```

## docs/index.md

```md
# Documentation Index

This directory stores stable, reusable, long-lived documentation.

Do not load docs/log.md in full; retrieve only the relevant slices by date, keyword, or topic.

## Stable Documents

- [<doc-name>](<path>): <why this document exists>
- [<doc-name>](<path>): <why this document exists>
```

## docs/log.md

```md
# Documentation Log

This file is an append-only history surface.

Do not load docs/log.md in full; retrieve only the relevant slices by date, keyword, or topic.

## Entry Format

- `- YYYY-MM-DD [scaffold|feature|config|ops|docs|lint] summary`

## Entries

- 2026-04-10 [docs] Initialized the agent-facing documentation system.
```

## Nested AGENTS.md

```md
# AGENTS.md

## Local Rules

- <stable local rule 1>
- <stable local rule 2>

## Local Validation

- <local command or check if needed>
```

## CLAUDE.md Compatibility

Do not generate a standalone `CLAUDE.md` body. Create a sibling regular file:

```text
@AGENTS.md
```

This rule applies at the repository root and in every directory containing a nested `AGENTS.md`. Do not append any other content to `CLAUDE.md`.
