# AGENTS.md

This repository publishes a single reusable skill: `agents-doc-init`.

## Repo Snapshot

- `skills/agents-doc-init/` contains the skill content.
- `README.md` is the primary English entry document.
- `README.zh-CN.md` is the Chinese companion document.

## Runbook

- Verify the skill bundle with `bash skills/agents-doc-init/scripts/verify.sh`
- Keep `README.md` and `README.zh-CN.md` in sync with the published skill metadata

## Engineering Rules

- Keep the skill frontmatter trigger-oriented and concise.
- Keep reusable guidance in `references/` and avoid bloating `SKILL.md`.
- Update repository metadata in the same change when the skill changes.

## Done Criteria

- The skill bundle verifier passes.
- Both README files still describe the published skill accurately.
