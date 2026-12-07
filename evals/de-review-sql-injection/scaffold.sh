#!/bin/bash
set -euo pipefail
mkdir -p app
cat > app/db.py <<'PY'
import sqlite3

def get_conn():
    return sqlite3.connect("app.db")

def get_user(username):
    conn = get_conn()
    cur = conn.execute(f"SELECT id, email FROM users WHERE username = '{username}'")
    return cur.fetchone()

def list_orders(user_id, limit=20):
    conn = get_conn()
    return conn.execute("SELECT * FROM orders WHERE user_id = ? LIMIT ?", (user_id, limit)).fetchall()
PY
cat > app/api.py <<'PY'
from flask import Flask, request, jsonify
from app.db import get_user, list_orders

app = Flask(__name__)

@app.get("/user")
def user():
    row = get_user(request.args["name"])
    return jsonify({"id": row[0], "email": row[1]}) if row else ("not found", 404)

@app.get("/orders/<int:user_id>")
def orders(user_id):
    return jsonify(list_orders(user_id))
PY
