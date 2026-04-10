---
name: agents-doc-init
description: Use when a repository needs an agent-facing documentation system with a short AGENTS.md, stable docs/ structure, a CLAUDE.md compatibility import shim, and ongoing verification for future changes.
version: 1.1.0
---

# Agents Doc Init

Initialize or refresh a repository documentation system for AI coding agents.

All generated outputs in the target repository must be in English. This applies to generated docs, verifier messages, and hook messages. It does not require the current conversation to be in English.

## When to Use

Use this skill when the user asks to:

- migrate `CLAUDE.md` to `AGENTS.md`
- replace `CLAUDE.md` symlinks with an import shim
- initialize agent docs for a repository
- add `docs/index.md` and `docs/log.md`
- make `README.md` an entry document instead of a knowledge dump
- add nested `AGENTS.md` files for stable local rules
- make agent documentation enforceable over time

## Workflow

### 1. Inspect

Read the repository in this order when files exist:

1. root `AGENTS.md`
2. root `CLAUDE.md`
3. `README.md`
4. `docs/index.md` and `docs/log.md`
5. existing nested `AGENTS.md` files
6. primary repo signals such as `package.json`, `pyproject.toml`, startup scripts, hook config, and CI config

Use the repository as the source of truth. If docs and code disagree, prefer the current code and configuration.

### 2. Decide

Choose the minimum necessary change set:

- `init` when the repo has no usable agent-doc system
- `refresh` when the structure exists but is stale or incomplete
- `re-index` when stable docs exist but indexes or links are outdated

Decide whether nested `AGENTS.md` files are warranted. Only add them for stable, local, reusable rules that do not belong in the root file.

Choose the verifier runtime using the policy in [references/enforcement-model.md](references/enforcement-model.md):

- prefer Node when the repository is clearly Node-centered
- otherwise prefer Python when the repository is clearly Python-centered
- otherwise fall back to Python stdlib only

### 3. Generate or Update

Produce or refresh the target repository structure:

```text
project-root/
├── README.md
├── AGENTS.md
├── CLAUDE.md
├── docs/
│   ├── index.md
│   └── log.md
└── <optional-subdir>/
    ├── AGENTS.md
    └── CLAUDE.md
```

Use:

- [references/design-rules.md](references/design-rules.md) for layering and scope
- [references/doc-templates.md](references/doc-templates.md) for minimal output templates
- [references/retrieval-policy.md](references/retrieval-policy.md) for `docs/log.md` retrieval rules
- [references/compatibility-policy.md](references/compatibility-policy.md) for the `CLAUDE.md` compatibility contract

When generating or refreshing compatibility files:

- create `CLAUDE.md` as a regular text file whose entire body is `@AGENTS.md`
- if a sibling `CLAUDE.md -> AGENTS.md` symlink already exists, replace it with the regular-file import shim
- if `CLAUDE.md` exists as a regular file and contains anything other than the exact shim, stop and report a repair action instead of overwriting user content

### 4. Install or Refresh Verifier

Generate a cross-platform verifier in the target repository:

- Node: `scripts/verify-agent-docs.mjs`
- Python: `scripts/verify-agent-docs.py`

The verifier must:

- run on Windows, macOS, and Linux
- emit English output
- return actionable repair guidance, not bare errors
- validate every directory containing `AGENTS.md` also contains a sibling `CLAUDE.md` import shim for that same local file

If the repository does not already have remote CI, also generate:

- `.githooks/pre-push`
- a hook installer that sets `git config core.hooksPath .githooks`

If the repository already has CI, wire the same verifier into existing CI instead of creating a new CI system from scratch.

### 5. Re-index

Ensure `docs/index.md` points only to real, stable docs. Remove stale links. Add new stable docs. Do not index `docs/log.md` as a full-text knowledge source.

### 6. Verify

Verify at least:

- every `AGENTS.md` has a sibling `CLAUDE.md` regular-file import shim
- root `AGENTS.md` satisfies the brevity contract
- `docs/index.md` matches real stable docs
- `docs/log.md` uses the required retrieval statement and entry format
- the repo-local verifier passes

## Required Rules For Target Repositories

### Root AGENTS Budget

- 4-6 level-2 headings
- no fenced code blocks
- warn above 80 non-empty lines
- fail above 100 non-empty lines

### Nested AGENTS Budget

- keep them short and local
- fail above 60 non-empty lines

### Documentation Contract

The generated root `AGENTS.md` must include this exact contract block:

```text
- Keep this file short. Use it as a map, not a manual.
- Use docs/ only for stable, reusable, long-lived documentation. Never keep drafts, one-off analysis, or temporary notes there.
- Treat docs/log.md as a retrieval surface. Do not load it in full; retrieve only the relevant slices by date, keyword, or topic.
- When behavior, config, routes, build outputs, jobs, or integration boundaries change, update docs in the same change and run the agent-doc verifier before finishing.
```

### Stable Docs Only

`docs/` is only for durable documentation. Never place drafts, one-off analysis, scratch notes, or temporary files there.

### Log Retrieval

The exact retrieval statement from [references/retrieval-policy.md](references/retrieval-policy.md) must appear in:

- root `AGENTS.md`
- `docs/index.md`
- `docs/log.md`

### CLAUDE.md Compatibility

For every directory containing `AGENTS.md`:

- create a sibling regular-file `CLAUDE.md`
- set the file body to the exact text `@AGENTS.md`
- allow only an optional trailing newline
- do not append comments, headings, or Claude-specific instructions
- on refresh, replace legacy `CLAUDE.md -> AGENTS.md` symlinks automatically
- on refresh, do not overwrite an existing non-shim `CLAUDE.md`; fail with repair guidance instead

### Verifier UX

Every verifier failure must include:

- a stable rule id
- what failed
- why it matters
- how to fix it

Do not emit a bare one-line error unless there is also actionable guidance.
