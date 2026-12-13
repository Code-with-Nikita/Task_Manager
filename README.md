# Task Manager (FastAPI + SQLite + vanilla JS)

## Prerequisites
- Python 3.10+
- pip (bundled with Python)

## Setup
```bash
cd backend   # from the project root
python -m venv venv
source venv/bin/activate          # Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env              # optional; defaults work without it
```

## Environment configuration
| Variable | Default | Purpose |
|---|---|---|
| `DATABASE_PATH` | `backend/tasks.db` | SQLite file location |
| `SEED_SAMPLE_DATA` | `true` | Insert `seed.sql` rows if the table is empty |
| `CORS_ORIGINS` | localhost:3000, 5173, 5500 | Frontend origins allowed to call the API |

Set them in your shell, e.g. `export DATABASE_PATH=/tmp/tasks.db`
(Windows PowerShell: `$env:DATABASE_PATH="tasks.db"`).

## Run
```bash
uvicorn app.main:app --reload --port 8000
```
- **App (frontend): http://localhost:8000/**
- API: http://localhost:8000/api/tasks
- Interactive docs (Swagger): http://localhost:8000/docs

The database and tables are created automatically on first start from
`schema.sql`; sample data comes from `seed.sql`. Data persists in `tasks.db`.

## Tests
```bash
pytest -v
```

## API
| Method | Path | Description |
|---|---|---|
| GET | `/api/tasks` | List. Query: `status`, `priority`, `search` (title), `sort_by` (created_at, due_date, priority, status, title, id), `order` (asc/desc), `page`, `page_size` |
| POST | `/api/tasks` | Create (201) |
| GET | `/api/tasks/{id}` | Retrieve (404 if missing) |
| PUT | `/api/tasks/{id}` | Full update |
| PATCH | `/api/tasks/{id}` | Partial update (e.g. change status only) |
| DELETE | `/api/tasks/{id}` | Delete (204) |

Fields: `title` (required, ≤200), `description` (≤2000), `status` (`todo` | `in_progress` | `done`),
`priority` (`low` | `medium` | `high`), `due_date` (`YYYY-MM-DD`, optional).
Invalid input → **422** with details; unknown id → **404**.

Example:
```bash
curl -X POST localhost:8000/api/tasks -H "Content-Type: application/json" \
  -d '{"title":"Write README","priority":"high","due_date":"2026-12-20"}'
```
