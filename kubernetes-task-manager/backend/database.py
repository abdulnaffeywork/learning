"""Database access layer. All connection settings come from environment
variables, which Kubernetes injects from a ConfigMap (host/port/name) and a
Secret (user/password). Nothing is hardcoded."""
import os
import threading
from contextlib import contextmanager

import psycopg2
import psycopg2.extras

VALID_STATUSES = ("Pending", "In Progress", "Completed")


def _dsn():
    return dict(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "5432")),
        dbname=os.environ.get("DB_NAME", "taskdb"),
        user=os.environ["DB_USER"],
        password=os.environ["DB_PASSWORD"],
        connect_timeout=3,
    )


@contextmanager
def cursor():
    """Open a connection, yield a dict cursor, commit on success, always close."""
    conn = psycopg2.connect(**_dsn(), cursor_factory=psycopg2.extras.RealDictCursor)
    try:
        with conn, conn.cursor() as cur:  # `with conn` commits / rolls back
            yield cur
    finally:
        conn.close()


_schema_ready = False
_schema_lock = threading.Lock()

SCHEMA = """
CREATE TABLE IF NOT EXISTS tasks (
    id          SERIAL PRIMARY KEY,
    title       VARCHAR(200) NOT NULL,
    description TEXT NOT NULL DEFAULT '',
    status      VARCHAR(20) NOT NULL DEFAULT 'Pending'
                CHECK (status IN ('Pending','In Progress','Completed')),
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
)
"""


def ensure_schema():
    """Create the tasks table once, the first time the database is reachable.
    Startup never blocks on the database: the API serves /health right away and
    /ready reports whether PostgreSQL is reachable."""
    global _schema_ready
    if _schema_ready:
        return
    with _schema_lock:
        if _schema_ready:
            return
        with cursor() as cur:
            cur.execute(SCHEMA)
        _schema_ready = True


def ping():
    ensure_schema()
    with cursor() as cur:
        cur.execute("SELECT 1")


def list_tasks():
    with cursor() as cur:
        cur.execute("SELECT * FROM tasks ORDER BY id DESC")
        return cur.fetchall()


def get_task(task_id):
    with cursor() as cur:
        cur.execute("SELECT * FROM tasks WHERE id = %s", (task_id,))
        return cur.fetchone()


def create_task(title, description, status):
    with cursor() as cur:
        cur.execute(
            "INSERT INTO tasks (title, description, status) VALUES (%s, %s, %s) RETURNING *",
            (title, description, status),
        )
        return cur.fetchone()


def update_task(task_id, fields):
    if not fields:
        return get_task(task_id)
    cols = ", ".join(f"{k} = %s" for k in fields)
    with cursor() as cur:
        cur.execute(
            f"UPDATE tasks SET {cols}, updated_at = NOW() WHERE id = %s RETURNING *",
            (*fields.values(), task_id),
        )
        return cur.fetchone()


def delete_task(task_id):
    with cursor() as cur:
        cur.execute("DELETE FROM tasks WHERE id = %s", (task_id,))
        return cur.rowcount > 0


def stats():
    with cursor() as cur:
        cur.execute("SELECT status, COUNT(*) AS n FROM tasks GROUP BY status")
        counts = {s: 0 for s in VALID_STATUSES}
        for row in cur.fetchall():
            counts[row["status"]] = row["n"]
        counts["Total"] = sum(counts.values())
        return counts
