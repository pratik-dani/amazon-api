"""Amazon API: search (/v1/amazon/search).

    pip install requests
    API_KEY=sk_live_... python search.py
"""
import json
import os

import requests

params = {
    "query": "laptop stand",
}

response = requests.get(
    "https://api.perceptlayer.com/v1/amazon/search",
    params=params,
    headers={"X-API-Key": os.environ["API_KEY"]},
    timeout=60,
)
if not response.ok:
    raise SystemExit(response.json()["error"]["message"])

print("credits used:", response.headers["X-Credits-Used"])
print(json.dumps(response.json(), indent=2)[:4000])
