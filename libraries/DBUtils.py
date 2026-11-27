"""Python custom keywords for database setup. Only keywords here."""
import os
import sqlite3

from robot.api.deco import keyword


@keyword("Create Sample Database")
def create_sample_database(db_path):
    """Creates users table with sample rows. Safe to run many times."""
    os.makedirs(os.path.dirname(db_path), exist_ok=True)
    conn = sqlite3.connect(db_path)
    cur = conn.cursor()
    cur.execute("DROP TABLE IF EXISTS users")
    cur.execute("CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT, email TEXT, status TEXT)")
    cur.executemany(
        "INSERT INTO users VALUES (?,?,?,?)",
        [(1, "Ravi", "ravi@test.com", "ACTIVE"),
         (2, "Sita", "sita@test.com", "ACTIVE"),
         (3, "Kiran", "kiran@test.com", "INACTIVE")],
    )
    conn.commit()
    conn.close()
