---
paths:
  - "**/*.ipynb"
  - "**/notebooks/**"
  - "**/pipelines/**"
  - "**/models/**/*.py"
  - "**/training/**"
  - "**/inference/**"
  - "**/data/**/*.py"
  - "**/etl/**"
  - "**/dbt/**"
---

# Data / ML pipeline rules

## Notebooks
- Notebooks are for exploration and presentation only. No business logic in cells.
- Any logic > 10 lines or reused in >1 notebook → extract to a `.py` module.
- Always clear outputs before committing notebooks (use `nbstripout`).
- Cell order must be linear — restart kernel + run all before committing.
- First cell: imports + config. Last cell: summary / next steps.

## Data engineering
- Explicit dtypes on every `pd.read_*` call. Never rely on inference for production.
- `.loc`/`.iloc` always. No chained indexing (`df[col][row]` → `df.loc[row, col]`).
- Never modify input data in-place. Return transformed copies.
- Log row counts at each pipeline step: input, filtered, output.
- Schema validation at pipeline boundaries (Great Expectations, Pandera, or Pydantic).
- Idempotent transformations — running twice produces same result.

## ML training
- Seed everything: `np.random.seed`, `torch.manual_seed`, `random.seed`, PYTHONHASHSEED.
- Log all hyperparameters, dataset versions, and metrics (MLflow, W&B, or at minimum a JSON file).
- Train/val/test split before any preprocessing — never fit on val/test data.
- Data leakage check: verify no future information leaks into training features.
- Model artifacts versioned and reproducible from logged params + dataset version.
- Always evaluate on held-out test set — not val set — for final reporting.

## Inference / serving
- Validate input schema before inference. Reject malformed inputs.
- Log prediction inputs/outputs for monitoring (with PII controls).
- Latency budget: define p50/p95/p99 targets before shipping.
- Feature drift monitoring: alert when input distribution shifts significantly.
- Fallback strategy: what happens when the model fails or is slow?

## SQL / dbt
- CTEs over nested subqueries for readability.
- `{{ ref() }}` for all inter-model references in dbt.
- `{{ source() }}` for raw source tables.
- Unique + not-null tests on every primary key.
- Document every model and column in dbt schema YAML.
- Never `SELECT *` in production queries — explicit columns only.
- Incremental models for large tables — always test full-refresh scenario.

## Reproducibility checklist
- [ ] All random seeds fixed and logged.
- [ ] Dataset version pinned (hash or version tag).
- [ ] All dependencies pinned (`uv lock` / `requirements.txt` with hashes).
- [ ] Training run reproducible from config file alone.
- [ ] Metrics logged and comparable across runs.
