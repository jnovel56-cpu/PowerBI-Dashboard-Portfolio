"""REST API integration sample: auth, pagination, errors, export.

Usage:
    export API_TOKEN="your-token"
    python api-integration.py
"""
import os
import time

import pandas as pd
import requests


class ApiClient:
    def __init__(self, base_url: str, token_env: str = "API_TOKEN"):
        self.base_url = base_url.rstrip("/")
        token = os.environ.get(token_env, "")
        self.headers = {"Accept": "application/json"}
        if token:
            self.headers["Authorization"] = f"Bearer {token}"
        self.session = requests.Session()

    def get_page(self, path: str, params: dict | None = None) -> dict:
        url = f"{self.base_url}/{path.lstrip('/')}"
        for attempt in range(3):
            resp = self.session.get(url, headers=self.headers, params=params, timeout=30)
            if resp.status_code == 429:  # rate limited: back off
                time.sleep(2 ** attempt)
                continue
            resp.raise_for_status()
            return resp.json()
        raise RuntimeError(f"Rate limited after retries: {url}")

    def get_all(self, path: str, params: dict | None = None) -> list[dict]:
        """Fetch all pages using page/per_page pagination."""
        params = dict(params or {})
        page, rows = 1, []
        while True:
            data = self.get_page(path, {**params, "page": page, "per_page": 100})
            batch = data if isinstance(data, list) else data.get("items", [])
            if not batch:
                break
            rows.extend(batch)
            page += 1
        return rows


def to_dataframe(rows: list[dict]) -> pd.DataFrame:
    df = pd.json_normalize(rows)
    return df.drop_duplicates()


if __name__ == "__main__":
    client = ApiClient("https://api.github.com")
    repos = client.get_all("/users/jnovel56-cpu/repos")
    df = to_dataframe(repos)
    print(df[["name", "stargazers_count", "updated_at"]].to_string(index=False))
    df.to_csv("api_export.csv", index=False)
    print(f"Exported {len(df)} rows to api_export.csv")
