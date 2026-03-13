# Architecture

!!! note
    This is the human-facing architecture overview.
    The AI-facing version with implementation detail is in `ai-dev/architecture.md`.

## Problem Statement

{{PROBLEM_STATEMENT}}

## Design Goals

{{DESIGN_GOALS}}

## Module Map

```
src/{{package_name}}/
├── __init__.py       ← Public API surface
├── exceptions.py     ← Exception hierarchy
├── config.py         ← Constants and environment config
└── ...               ← Domain modules
```

## Data Flow

```
TODO: diagram the primary data flow
```

## Dependencies

| Dependency | Why |
|---|---|
| {{dep}} | {{reason}} |

## Key Decisions

See [`ai-dev/decisions/`](https://github.com/chrislyonsKY/{{repo-name}}/tree/main/ai-dev/decisions)
for the full decision log.
