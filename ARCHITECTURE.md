# ARCHITECTURE.md — {{ProjectName}}

> **Audience:** Developers, AI agents, and contributors.
> Read `CLAUDE.md` first for workflow protocol and conventions.

---

## Problem Statement

{{DETAILED_PROBLEM_STATEMENT}}

---

## Design Goals

1. **{{GOAL_1}}** — {{explanation}}
2. **{{GOAL_2}}** — {{explanation}}
3. **{{GOAL_3}}** — {{explanation}}

---

## Non-Goals

- {{NOT_IN_SCOPE_1}}
- {{NOT_IN_SCOPE_2}}

---

## Module Map

```
src/{{package_name}}/
├── __init__.py          ← Public API surface: expose only what users need
├── exceptions.py        ← All custom exception types
├── {{module_1}}.py      ← {{module_1 purpose}}
├── {{module_2}}.py      ← {{module_2 purpose}}
└── _internal/           ← Private implementation details (not part of public API)
    └── {{helper}}.py
```

---

## Data Flow

```
[INPUT SOURCE]
    ↓
[PARSING / VALIDATION LAYER]
    ↓
[CORE BUSINESS LOGIC]
    ↓
[OUTPUT / SERIALIZATION]
```

<!-- TODO: describe the data flow with a real example -->

---

## Key Interfaces

### `{{MainClass}}`

```python
# TODO: show the primary public interface
class {{MainClass}}:
    def {{method}}(self, ...) -> ...:
        ...
```

---

## Dependency Graph

```
{{package_name}}.{{module_1}}
    → {{external_dep}}
    → {{package_name}}.exceptions

{{package_name}}.{{module_2}}
    → {{package_name}}.{{module_1}}
```

---

## External Dependencies

| Dependency | Version | Why |
|---|---|---|
| {{dep_1}} | >={{ver}} | {{reason}} |
| {{dep_2}} | >={{ver}} | {{reason}} |

---

## Performance Considerations

<!-- TODO: document any known bottlenecks, caching strategies, or memory constraints -->

---

## Testing Strategy

- **Unit tests**: Mock all I/O. No real network calls.
- **Integration tests**: Tagged `@pytest.mark.integration`. Require network.
- **Fixtures**: Live in `tests/conftest.py`.

---

## Future Work

<!-- TODO: milestone-by-milestone roadmap -->

| Milestone | Description | Status |
|---|---|---|
| v0.1 | Core functionality | In progress |
| v0.2 | {{next_feature}} | Planned |
