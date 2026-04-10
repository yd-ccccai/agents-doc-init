# Design Rules

Use these rules when generating or refreshing a repository documentation system.

## Core Model

- `README.md` is the entry document.
- root `AGENTS.md` is the agent operating map.
- `docs/index.md` is the stable-document index.
- `docs/log.md` is the append-only history surface.
- nested `AGENTS.md` files are for stable local rules only.

## README.md

Keep `README.md` focused on:

- what the project is
- how to run it
- where the key directories are
- where to find stable docs

Do not keep long-lived architecture notes, historical timelines, or one-off analysis in `README.md`.

## Root AGENTS.md

Keep it short and operational. It should cover:

- repo snapshot
- runbook
- validation commands
- engineering rules
- documentation rules
- done criteria

Do not turn root `AGENTS.md` into a handbook. Push detailed material into `docs/` or closer nested `AGENTS.md` files.

## docs/

`docs/` only holds stable, reusable, long-lived documentation.

Good fits:

- durable architecture overviews
- configuration references that must stay current
- integration contracts
- local subsystem indexes
- operational guidance that stays useful across changes

Do not store:

- drafts
- temporary notes
- one-off analysis
- scratch investigations
- meeting notes without durable reuse value

## docs/index.md

Use it as a map to stable docs, not a duplicate of those docs. Every stable markdown document under `docs/` except `log.md` must be listed there.

## docs/log.md

Use it as an append-only timeline. It exists for historical lookup, not default loading. Keep entries compact and consistently formatted.

## Nested AGENTS.md

Add a nested `AGENTS.md` only when all of the following are true:

- the rules are local to a specific directory
- the rules are stable over time
- the rules are hard to infer from code alone
- the rules are worth reusing in future work

Every directory containing `AGENTS.md` must also contain a sibling regular-file `CLAUDE.md` whose entire body is `@AGENTS.md`, pointing Claude Code back to that same local `AGENTS.md` without duplicating content.
