# Enforcement Model

This skill should generate an enforceable system, not a documentation suggestion.

## Default Enforcement

If the target repository does not already have remote CI:

- generate a repo-local verifier
- generate `.githooks/pre-push`
- generate a hook installer that sets `core.hooksPath`
- require the verifier command in `AGENTS.md`

If the target repository already has CI:

- reuse the same verifier in CI
- do not create a second independent rule engine

## Runtime Selection

Use one verifier implementation per target repository:

1. Prefer Node when the repository is clearly Node-centered.
2. Otherwise prefer Python when the repository is clearly Python-centered.
3. Otherwise use Python stdlib only.

Suggested output paths:

- Node: `scripts/verify-agent-docs.mjs`
- Python: `scripts/verify-agent-docs.py`

## Minimum Verifier Checks

The generated verifier must validate:

- required root files exist
- every directory containing `AGENTS.md` also contains a sibling regular-file `CLAUDE.md` import shim for that same local `AGENTS.md`
- root `AGENTS.md` satisfies brevity and structure rules
- nested `AGENTS.md` files stay local and short
- the documentation contract exists in root `AGENTS.md`
- `docs/index.md` covers all stable docs and contains no stale paths
- `docs/log.md` uses the required retrieval statement and entry format
- `docs/` does not contain one-off material

## Failure Output

Every failure must be actionable and in English. Use this shape:

```text
[FAIL] <RULE_ID>
What failed: <specific failure>
Why it matters: <brief impact>
How to fix:
- <repair step 1>
- <repair step 2>
```

## Hook Behavior

The versioned hook should only call the verifier. Do not re-implement rule checks inside the hook.

The hook should fail the push when the verifier fails and preserve the verifier's repair guidance in the output.
