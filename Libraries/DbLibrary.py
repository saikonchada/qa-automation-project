
import os
import sys
import sqlite3

# Add Config folder to Python path
CONFIG_DIR = os.path.abspath(
    os.path.join(os.path.dirname(__file__), "..", "Config")
)

if CONFIG_DIR not in sys.path:
    sys.path.insert(0, CONFIG_DIR)

from config import DB_PATH


class DbLibrary:

    def _normalize_params(self, params):
        if params is None:
            return ()

        if isinstance(params, (list, tuple)):
            return params

        return (params,)

    def query_one(self, query, params=None):
        connection = sqlite3.connect(DB_PATH)
        connection.row_factory = sqlite3.Row

        try:
            cursor = connection.cursor()

            values = self._normalize_params(params)

            cursor.execute(query, values)

            row = cursor.fetchone()

            if row is None:
                return None

            return dict(row)

        finally:
            connection.close()

    def query_all(self, query, params=None):
        connection = sqlite3.connect(DB_PATH)
        connection.row_factory = sqlite3.Row

        try:
            cursor = connection.cursor()

            values = self._normalize_params(params)

            cursor.execute(query, values)

            rows = cursor.fetchall()

            return [dict(row) for row in rows]

        finally:
            connection.close()


