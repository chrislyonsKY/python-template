# Getting Started

## Requirements

- Python >={{PYTHON_VERSION}}
- No system-level GDAL installation required (rasterio wheels ship GDAL)

## Installation

### Basic install

```bash
pip install {{package-name}}
```

### With optional extras

```bash
# TODO: document your extras
pip install {{package-name}}[{{extra1}}]   # {{extra1 description}}
pip install {{package-name}}[all]          # All optional dependencies
```

### Development install

```bash
git clone https://github.com/chrislyonsKY/{{repo-name}}.git
cd {{repo-name}}
pip install -e ".[dev]"
```

## Verify the Install

```python
import {{package_name}}
print({{package_name}}.__version__)
```

## First Example

```python
import {{package_name}}

# TODO: paste your Quick Start example here
```

## Next Steps

- [Tutorials](tutorials/{{first_tutorial}}.md) — step-by-step walkthroughs
- [API Reference](api/reference.md) — full function documentation
- [Architecture](architecture.md) — how the package is structured
