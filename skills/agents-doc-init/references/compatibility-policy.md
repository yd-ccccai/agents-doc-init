# CLAUDE.md Compatibility Policy

Use `AGENTS.md` as the single source of truth. `CLAUDE.md` exists only as a compatibility shim for Claude Code.

## Required Shim Format

For every directory containing `AGENTS.md`, create a sibling regular-file `CLAUDE.md` whose entire body is:

```text
@AGENTS.md
```

Allow only an optional trailing newline. Do not add headings, comments, copied instructions, or Claude-specific notes.

## Refresh Behavior

When refreshing an existing repository:

- if `CLAUDE.md` is a symlink to the sibling `AGENTS.md`, replace it with the regular-file shim
- if `CLAUDE.md` is already the exact shim, leave it unchanged
- if `CLAUDE.md` is a regular file with any other content, stop and report a repair action instead of overwriting it

## Why This Contract Exists

- regular files work on Windows without requiring symlink privileges
- the shim keeps `AGENTS.md` as the only maintained instruction source
- rejecting extra `CLAUDE.md` content prevents drift between two copies of the same guidance
