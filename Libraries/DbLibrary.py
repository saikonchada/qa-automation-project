
import sys
import sqlite3
from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(PROJECT_ROOT))

from Config.config import DB_PATH


class DbLibrary:
    ROBOT_LIBRARY_SCOPE = "SUITE"

    def query_one(self, sql, *params):
        connection = sqlite3.connect(DB_PATH)
        connection.row_factory = sqlite3.Row

        try:
            row = connection.execute(sql, params).fetchone()
            return dict(row) if row else None
        finally:
            connection.close()

    def query_all(self, sql, *params):
        connection = sqlite3.connect(DB_PATH)
        connection.row_factory = sqlite3.Row

        try:
            rows = connection.execute(sql, params).fetchall()
            return [dict(row) for row in rows]
        finally:
            connection.close()

    def execute_sql(self, sql, *params):
        connection = sqlite3.connect(DB_PATH)

        try:
            cursor = connection.execute(sql, params)
            connection.commit()
            return cursor.rowcount
        finally:
            connection.close()

