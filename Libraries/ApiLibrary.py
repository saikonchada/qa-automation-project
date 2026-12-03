
import os
import importlib.util
import requests

CONFIG_FILE = os.path.abspath(
    os.path.join(os.path.dirname(__file__), "..", "Config", "config.py")
)

spec = importlib.util.spec_from_file_location("shopeasy_config", CONFIG_FILE)
config = importlib.util.module_from_spec(spec)
spec.loader.exec_module(config)

BASE_URL = config.BASE_URL


class ApiLibrary:

    def _get_response_data(self, response):
        try:
            body = response.json()
        except ValueError:
            body = response.text

        return {
            "status": response.status_code,
            "body": body
        }

    def api_get(self, endpoint):
        url = f"{BASE_URL}{endpoint}"
        response = requests.get(url, timeout=30)
        return self._get_response_data(response)

    def api_post(self, endpoint, payload):
        url = f"{BASE_URL}{endpoint}"
        response = requests.post(url, json=payload, timeout=30)
        return self._get_response_data(response)

    def api_put(self, endpoint, payload):
        url = f"{BASE_URL}{endpoint}"
        response = requests.put(url, json=payload, timeout=30)
        return self._get_response_data(response)

    def api_delete(self, endpoint, payload=None):
        url = f"{BASE_URL}{endpoint}"
        response = requests.delete(url, json=payload, timeout=30)
        return self._get_response_data(response)
