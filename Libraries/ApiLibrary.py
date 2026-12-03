import sys
from pathlib import Path
import requests

PROJECT_ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(PROJECT_ROOT))

from Config.config import BASE_URL


class ApiLibrary:
    ROBOT_LIBRARY_SCOPE = "SUITE"
    def __init__(self):
        self.session = requests.Session()
    def api_get(self, path):
        r=self.session.get(BASE_URL+path,timeout=10)
        try: body=r.json()
        except ValueError: body={"raw":r.text}
        return {"status":r.status_code,"body":body}
    def api_post(self,path,payload):
        r=self.session.post(BASE_URL+path,json=payload,timeout=10)
        try: body=r.json()
        except ValueError: body={"raw":r.text}
        return {"status":r.status_code,"body":body}
    def api_put(self,path,payload):
        r=self.session.put(BASE_URL+path,json=payload,timeout=10)
        try: body=r.json()
        except ValueError: body={"raw":r.text}
        return {"status":r.status_code,"body":body}
    def api_delete(self,path,payload):
        r=self.session.delete(BASE_URL+path,json=payload,timeout=10)
        try: body=r.json()
        except ValueError: body={"raw":r.text}
        return {"status":r.status_code,"body":body}
