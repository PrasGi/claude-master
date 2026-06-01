---
paths:
  - "**/*.py"
  - "**/*.pyi"
---

# Python rules

## Style
- PEP 8. Use `ruff` for lint + format (replaces black + flake8 + isort).
- Type hints on all function signatures and class attributes. No bare `Any`.
- Docstrings: Google style for public modules, classes, functions.
- No bare `except:` — always catch specific exceptions.
- `f-strings` over `.format()` or `%`.

## Types
- `from __future__ import annotations` for forward references.
- `TypeVar`, `Generic`, `Protocol` for generic code.
- `TypedDict` for structured dicts, `dataclasses` or Pydantic for domain models.
- `Final` for constants, `ClassVar` for class-level attributes.
- `mypy --strict` or `pyright` in CI.

## Patterns
- `pathlib.Path` over `os.path` always.
- Context managers for all resources: files, DB connections, HTTP clients.
- Generator expressions over list comprehensions when consumed once.
- `dataclasses` for simple value objects, Pydantic for validated input/config.
- Dependency injection via constructor — no module-level mutable singletons.
- `functools.lru_cache` / `functools.cache` for pure function memoization.

## Async
- `asyncio` with `async/await`. Never mix sync blocking I/O in async code.
- `anyio` for async-agnostic libraries.
- `asyncpg` or `sqlalchemy[asyncio]` for async DB — never sync ORM in async context.
- Structured concurrency: `asyncio.TaskGroup` (Python 3.11+) or `anyio.create_task_group`.

## Data / ML specifics
- Notebooks: logic > 10 lines goes into `.py` modules, imported into the notebook.
- Pandas: use `.loc`/`.iloc`, never chained indexing. Explicit dtypes on read.
- Type-annotate numpy arrays: `npt.NDArray[np.float64]`.
- Reproducibility: seed everything (`np.random.seed`, `torch.manual_seed`), log all params.
- Never load entire dataset into memory without checking size first.

## Project tooling
- `pyproject.toml` as single config (PEP 517/518).
- `uv` for venv + deps. `uv lock` for reproducible installs.
- `pip install --break-system-packages` only in containers.

## Testing
- `pytest` always. Co-locate or in `tests/` mirroring src structure.
- Fixtures in `conftest.py`. Factories with `factory_boy` or `pytest-factoryboy`.
- `pytest-mock` (`mocker` fixture) for mocking.
- `pytest-cov` — aim >80% on business logic, 100% on domain layer.
- `hypothesis` for property-based tests on pure functions.
