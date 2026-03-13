# ai-dev/architecture.md — {{ProjectName}}

> This is the **AI-facing** architecture document. The human-facing version is `ARCHITECTURE.md`.
> This document includes implementation detail, decision rationale, and agent guidance
> that would clutter the public-facing doc.

---

## System Overview

{{DETAILED_SYSTEM_DESCRIPTION}}

---

## Module Responsibilities

### `{{package_name}}/__init__.py`
- Exposes the public API surface
- Imports are intentional — only what users should call directly
- Do NOT re-export everything blindly

### `{{package_name}}/exceptions.py`
- Base class: `{{ProjectName}}Error(Exception)`
- All domain exceptions inherit from this base
- Never raise bare `Exception` or `ValueError` for domain errors

### `{{package_name}}/{{module_1}}.py`
- **Responsibility**: {{module_1_responsibility}}
- **Inputs**: {{inputs}}
- **Outputs**: {{outputs}}
- **Key decisions**: see `decisions/DL-001-{{topic}}.md`

---

## Interface Contracts

### Public API

```python
# Every public function signature — typed, docstrings required
def {{function_name}}(
    param1: {{Type1}},
    param2: {{Type2}} = {{default}},
) -> {{ReturnType}}:
    """{{summary}}.

    Parameters
    ----------
    param1 : {{Type1}}
        {{description}}
    param2 : {{Type2}}, optional
        {{description}}, by default {{default}}

    Returns
    -------
    {{ReturnType}}
        {{description}}

    Raises
    ------
    {{ProjectName}}Error
        {{when}}
    """
```

---

## Error Handling Patterns

```python
# Pattern: wrap external calls, reraise as domain error
try:
    result = external_lib.do_thing(...)
except external_lib.SomeError as exc:
    raise {{ProjectName}}Error(f"Failed to ...: {exc}") from exc
```

```python
# Pattern: validate inputs early, fail fast
def search(bbox: tuple[float, float, float, float]) -> ...:
    if len(bbox) != 4:
        raise ValueError(f"bbox must have 4 elements, got {len(bbox)}")
    ...
```

---

## Async Strategy

<!-- TODO: fill in based on whether the project is async-first -->
<!-- Option A: Async-first (like earthForge) -->
- All I/O functions are `async def`
- Sync convenience wrappers use `_sync` suffix and call `asyncio.run()`
- Never mix sync and async HTTP clients

<!-- Option B: Sync (like abovepy) -->
- Synchronous API using `httpx` (which supports sync and async)
- Optional async support can be added as `async_{{function}}` variants

---

## Testing Patterns

```python
# Unit test — mock all network calls with respx
import respx
import httpx
import pytest

@pytest.fixture
def mock_stac_response():
    return {...}  # minimal valid STAC response fixture

@respx.mock
def test_search_returns_items(mock_stac_response):
    respx.get("https://api.example.com/search").mock(
        return_value=httpx.Response(200, json=mock_stac_response)
    )
    result = search(bbox=(-85, 37, -84, 38))
    assert len(result) > 0
```

```python
# Integration test — real network, opt-in
@pytest.mark.integration
def test_search_live():
    result = search(bbox=(-85, 37, -84, 38))
    assert result is not None
```

---

## Configuration

<!-- TODO: describe how the package handles configuration -->
- Config via `{{package_name}}/config.py`
- No hardcoded URLs or credentials anywhere else
- Environment variables: `{{PACKAGE_NAME}}_{{CONFIG_KEY}}`
