# py-pipfile-flask-miss 🔴

A **Flask** app whose only manifest is a **`Pipfile`** (declaring `flask` +
`gunicorn`). No `requirements.txt`, no `pyproject.toml`.

## Expected on deploy
**Pipfile is recognized for language detection (→ Python), but the framework
sniff reads only `.txt`/`.toml` — not the Pipfile — so the framework stays
"generic Python".** Consequence: the resource recommendation is the generic one
rather than the **Flask → dz-starter** mapping; port/framework assumptions are
wrong too. GAP — verify the detected framework/resource (expected generic, not
Flask).

## Run
```bash
pip install flask==3.1.3 gunicorn==26.0.0   # or: pipenv install
gunicorn app:app --bind 0.0.0.0:5000
```
