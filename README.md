[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Python](https://img.shields.io/badge/python->={{PYTHON_VERSION}}-blue?logo=python&logoColor=white)](https://www.python.org/)
[![Hatch](https://img.shields.io/badge/%F0%9F%A5%9A-Hatch-4051b5.svg)](https://hatch.pypa.io/)
[![Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)](https://github.com/astral-sh/ruff)
[![mypy](https://www.mypy-lang.org/static/mypy_badge.svg)](https://mypy-lang.org/)
[![Tests](https://github.com/chrislyonsKY/{{repo-name}}/actions/workflows/ci.yml/badge.svg)](https://github.com/chrislyonsKY/{{repo-name}}/actions/workflows/ci.yml)
<!-- TODO: add project-specific badges (PyPI version, docs, etc.) -->

# {{ProjectName}}

**{{ONE_LINE_DESCRIPTION}}**

<!-- TODO: add a banner image here -->
<!-- ![{{ProjectName}} banner](branding/{{project-name}}-banner.png) -->

{{TWO_TO_THREE_SENTENCE_PROBLEM_STATEMENT}}

## Install

```bash
pip install {{package-name}}
```

Optional extras:

```bash
pip install {{package-name}}[{{extra1}}]   # TODO: describe extra
pip install {{package-name}}[all]          # Everything
```

## Quick Start

```python
import {{package_name}}

# TODO: show the most common 3–5 line usage pattern
# result = {{package_name}}.{{main_function}}(...)
# print(result)
```

## Examples

<!-- TODO: add 3–5 representative examples with output screenshots or code blocks -->

See [`examples/scripts/`](examples/scripts/) for full runnable source.

## Documentation

Full documentation at [chrislyonsky.github.io/{{repo-name}}/](https://chrislyonsky.github.io/{{repo-name}}/).

- [Getting Started](docs/getting-started.md)
- [API Reference](docs/api/reference.md)
- [Architecture](ARCHITECTURE.md)

## Development

```bash
# Clone and install in editable mode with dev extras
git clone https://github.com/chrislyonsKY/{{repo-name}}.git
cd {{repo-name}}
pip install -e ".[dev]"

# Run tests
pytest

# Run integration tests (requires network)
pytest -m integration

# Lint and format
ruff check src/ tests/
ruff format src/ tests/

# Type check
mypy src/
```

## License

GPL-3.0 — see [LICENSE](LICENSE).
