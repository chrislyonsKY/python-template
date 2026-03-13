---
name: {{project-name}}-skill
description: "Project-specific patterns, conventions, and domain knowledge for {{ProjectName}}. Read before writing any code for this package."
---

# {{ProjectName}} — Project Skill

> Fork of the chrislyonsKY cloud-native geospatial skill, customized for this project.
> Read `CLAUDE.md` and `ai-dev/architecture.md` before this file.

---

## Package Layout

```
src/{{package_name}}/
├── __init__.py          ← Public API — only export what users call directly
├── exceptions.py        ← {{ProjectName}}Error and subclasses
├── config.py            ← Constants, default URLs, environment variable loading
├── {{module_1}}.py      ← {{module_1 purpose}}
└── {{module_2}}.py      ← {{module_2 purpose}}
```

---

## Public API Surface

The following are the functions exposed at the package top level via `__init__.py`:

```python
# TODO: fill in as the public API solidifies
# from {{package_name}}.{{module}} import {{function}}
# __all__ = ["{{function_1}}", "{{function_2}}"]
```

---

## Domain Vocabulary

<!-- TODO: Define terms specific to this project's domain -->

| Term | Definition |
|---|---|
| `{{term_1}}` | {{definition}} |
| `{{term_2}}` | {{definition}} |

---

## Data Sources

<!-- TODO: document the data sources this package interacts with -->

| Source | URL / Path | Format | Auth |
|---|---|---|---|
| {{source_1}} | {{url}} | {{format}} | {{none/env var}} |

---

## Known Gotchas

<!-- Add entries as you encounter them -->

- **{{gotcha_1}}**: {{description and how to handle it}}
- **{{gotcha_2}}**: {{description and how to handle it}}

---

## Code Patterns Specific to This Project

### {{Pattern 1 Name}}

```python
# TODO: add the pattern that keeps coming up in this project
```

### {{Pattern 2 Name}}

```python
# TODO: add another recurring pattern
```
