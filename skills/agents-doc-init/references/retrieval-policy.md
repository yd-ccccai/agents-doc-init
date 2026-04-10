# Retrieval Policy

Use this exact statement everywhere the history surface is described:

```text
Do not load docs/log.md in full; retrieve only the relevant slices by date, keyword, or topic.
```

## Required Locations

The exact statement must appear in:

- root `AGENTS.md`
- `docs/index.md`
- `docs/log.md`

## Why

- `docs/log.md` is a history surface, not a default context document.
- Full-file loading increases noise and weakens retrieval quality.
- Targeted retrieval keeps the useful history without polluting working context.

## Retrieval Behavior

Use date, keyword, or topic filters to retrieve only the relevant slices. Do not summarize the entire log into root guidance.
