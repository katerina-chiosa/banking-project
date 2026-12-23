# banking-project

A data pipeline for a fictional bank: Python generates customers, accounts and
transactions, real exchange rates come from BNR (XML) and the Frankfurter API (JSON),
and PostgreSQL turns the raw data into clean tables for analysis.

> Status: in progress (Phase 1 – setup and design, planned completion January 2027)

## Architecture

| Layer | Purpose |
|---|---|
| raw | Data exactly as it arrives (generated files, API responses) |
| staging | Cleaned and typed data |
| core | Normalized model with keys and constraints |
| mart | Star schema for analysis |

## Folder structure

| Folder | Contents |
|---|---|
| `sql/` | SQL scripts, numbered in the order they run |
| `src/` | Python code (data generation, loading) |
| `tests/` | pytest tests |
| `docs/` | ERD, decision journal |
| `data/` | Generated files (not in Git) |

## How to run

1. Clone the repo and create a virtual environment:
   `python -m venv .venv`
2. Activate it (Windows PowerShell): `.venv\Scripts\Activate.ps1`
   - If scripts are disabled: `Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned`
3. Install the libraries: `pip install -r requirements.txt`
4. Copy `.env.example` to `.env` and fill in your database settings.
5. Run the scripts in `sql/00_setup/` in order.

_More steps will be added as the pipeline grows._

## Project status

- [x] Phase 1 · S1 – Repo, folder structure, Python environment
- [ ] Phase 1 · S2 – Schema design + ERD (in progress)
- [ ] Phase 1 · S3 – Migrations
- [ ] Phase 2 – Source data
- [ ] Phase 3 – Loading
- [ ] Phase 4 – Transformation
- [ ] Phase 5 – Business logic
- [ ] Phase 6 – Documentation