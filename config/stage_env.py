"""STAGE environment variables. Only variables here, no keywords."""
import os

ENV_NAME = "STAGE"
BASE_URL = "https://www.saucedemo.com"
API_BASE_URL = "https://jsonplaceholder.typicode.com"
BROWSER = "chrome"
HEADLESS = "True"
TIMEOUT = "15s"
DB_PATH = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "test_data", "stage_test.db")
