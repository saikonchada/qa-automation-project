import os
import importlib.util
import sqlite3

CONFIG_FILE = os.path.abspath(
    os.path.join(os.path.dirname(__file__), "..", "Config", "config.py")
)

spec = importlib.util.spec_from_file_location("shopeasy_config", CONFIG_FILE)
config = importlib.util.module_from_spec(spec)
spec.loader.exec_module(config)

DB_PATH = config.DB_PATH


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
