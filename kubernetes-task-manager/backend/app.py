"""Task Manager REST API (Flask)."""
import os
import socket

import psycopg2
from flask import Flask, jsonify, request

import database as db

app = Flask(__name__)
POD_NAME = socket.gethostname()  # in Kubernetes this is the Pod name


@app.after_request
def add_pod_header(resp):
    # Lets the UI / curl show which backend replica served the request.
    resp.headers["X-Served-By"] = POD_NAME
    return resp


@app.before_request
def ensure_schema():
    # Data endpoints need the table; probes must never block on the DB.
    if request.endpoint not in ("health", "ready"):
        db.ensure_schema()


@app.errorhandler(psycopg2.OperationalError)
def db_unavailable(exc):
    return jsonify({"error": "database unavailable", "pod": POD_NAME}), 503


def _error(msg, code):
    return jsonify({"error": msg}), code


def _validate(data, partial=False):
    fields = {}
    if "title" in data or not partial:
        title = (data.get("title") or "").strip()
        if not title:
            return None, "title is required"
        if len(title) > 200:
            return None, "title must be at most 200 characters"
        fields["title"] = title
    if "description" in data:
        fields["description"] = str(data.get("description") or "").strip()
    elif not partial:
        fields["description"] = ""
    if "status" in data or not partial:
        status = data.get("status") or "Pending"
        if status not in db.VALID_STATUSES:
            return None, f"status must be one of {list(db.VALID_STATUSES)}"
        fields["status"] = status
    return fields, None


@app.get("/health")
def health():
    """Liveness: the process is up and serving HTTP."""
    return jsonify({"status": "ok", "pod": POD_NAME})


@app.get("/ready")
def ready():
    """Readiness: the API can reach PostgreSQL."""
    try:
        db.ping()
        return jsonify({"status": "ready", "pod": POD_NAME})
    except Exception as exc:  # noqa: BLE001
        return jsonify({"status": "not-ready", "error": str(exc), "pod": POD_NAME}), 503


@app.get("/tasks")
def list_tasks():
    return jsonify({"tasks": db.list_tasks(), "pod": POD_NAME})


@app.get("/tasks/<int:task_id>")
def get_task(task_id):
    task = db.get_task(task_id)
    return jsonify(task) if task else _error("task not found", 404)


@app.post("/tasks")
def create_task():
    fields, err = _validate(request.get_json(silent=True) or {})
    if err:
        return _error(err, 400)
    return jsonify(db.create_task(**fields)), 201


@app.put("/tasks/<int:task_id>")
def update_task(task_id):
    fields, err = _validate(request.get_json(silent=True) or {}, partial=True)
    if err:
        return _error(err, 400)
    task = db.update_task(task_id, fields)
    return jsonify(task) if task else _error("task not found", 404)


@app.delete("/tasks/<int:task_id>")
def delete_task(task_id):
    return ("", 204) if db.delete_task(task_id) else _error("task not found", 404)


@app.get("/stats")
def stats():
    return jsonify({**db.stats(), "pod": POD_NAME})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", "5000")))
