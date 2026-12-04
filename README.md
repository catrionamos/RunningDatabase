# Running Database

**INFO8021 DevOps Strategy and Automation – Final Project**
Student: Catriona O'Sullivan

This is my Flask web application for Running Database, connected to a local PostgreSQL 18 database (running_db). Users can browse running training programs, log their runs, log in, and view running gear in the shop.

## Features
- Home/About | Basic webpage
- Feature 1: Find a Program | Filter the running programs by fitness level
- Feature 2: Shop | Browse running gear from the products table
- Feature 3: Login / Logout | Sign in with a hashed password stored in the users table
- Feature 4: Log a Run | Logged in users save a run and see their run history

## Tech Stack
- Python 3.12
- Flask 3.1 with Flask-WTF forms
- PostgreSQL 18 with psycopg2
- Werkzeug password hashing
- pytest for automated testing
- GitHub Actions for the CI pipeline
- Docker and Docker Compose for containerisation

## Getting Started
### Run locally
```
venv\Scripts\activate
pip install -r requirements.txt
python initialise_db.py
python populate_db.py
python run.py
```
Then open http://127.0.0.1:5000/ in a browser.

### Run the tests
```
python -m pytest -v
```

### Run with Docker
Create a `.env` file with `DB_USER`, `DB_PASSWORD` and `DATABASE`, then run:
```
docker compose up --build
```

### Test account
Username: CatrionaRuns
Password: Running2026

## Project Structure
- `app/` – routes, forms, templates and stylesheet
- `data/` – csv files and `init.sql` for the Docker database
- `tests/` – `conftest.py` and `test_routes.py`
- `.github/workflows/pipeline.yml` – GitHub Actions pipeline
- `Dockerfile` and `docker-compose.yml` – container set up

