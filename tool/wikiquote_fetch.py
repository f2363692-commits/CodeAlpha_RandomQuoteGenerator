#!/usr/bin/env python3
"""Polite, cached, batched Wikimedia API fetcher (honours Retry-After on HTTP 429).

Raw wikitext is cached under assets/raw_sources/wikiquote/<host>/<sha1>.json so that
re-runs never re-download pages (reproducible ingestion + minimal load on Wikimedia).
"""

from __future__ import annotations

import hashlib
import json
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

UA = "QuotelyOfflineApp/2.1 (offline educational Flutter app; CC BY-SA attribution preserved)"
CACHE = Path("assets/raw_sources/wikiquote")


def _key(host: str, title: str) -> Path:
    h = hashlib.sha1(f"{host}|{title}".encode("utf-8")).hexdigest()
    return CACHE / host / f"{h}.json"


def _api(host: str, params: dict) -> dict:
    params = dict(params, format="json")
    url = f"https://{host}/w/api.php?" + urllib.parse.urlencode(params)
    for attempt in range(8):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=40) as r:
                return json.loads(r.read().decode("utf-8"))
        except urllib.error.HTTPError as e:
            wait = int(e.headers.get("Retry-After", "0") or 0) or 8 * (attempt + 1)
            print(f"  HTTP {e.code}; waiting {wait}s", file=sys.stderr)
            time.sleep(min(wait, 90))
        except Exception as e:  # network hiccup
            print(f"  {type(e).__name__}; retry", file=sys.stderr)
            time.sleep(5 * (attempt + 1))
    raise RuntimeError(f"giving up on {host}")


def fetch_pages(host: str, titles: list[str], batch: int = 8, pause: float = 2.5) -> dict[str, dict]:
    """Returns {requested_title: {"title": resolved, "text": wikitext|""}}."""
    out: dict[str, dict] = {}
    todo: list[str] = []
    for t in titles:
        p = _key(host, t)
        if p.exists():
            out[t] = json.loads(p.read_text(encoding="utf-8"))
        else:
            todo.append(t)
    for i in range(0, len(todo), batch):
        chunk = todo[i : i + batch]
        data = _api(
            host,
            {
                "action": "query", "prop": "revisions", "rvprop": "content",
                "rvslots": "main", "redirects": "1", "titles": "|".join(chunk),
            },
        )
        q = data.get("query", {})
        # map normalized / redirected titles back to requested ones
        fwd: dict[str, str] = {t: t for t in chunk}
        for n in q.get("normalized", []):
            for k, v in list(fwd.items()):
                if v == n["from"]:
                    fwd[k] = n["to"]
        for rd in q.get("redirects", []):
            for k, v in list(fwd.items()):
                if v == rd["from"]:
                    fwd[k] = rd["to"]
        by_title = {}
        for page in q.get("pages", {}).values():
            revs = page.get("revisions") or []
            text = revs[0].get("slots", {}).get("main", {}).get("*", "") if revs else ""
            by_title[page.get("title", "")] = text
        for t in chunk:
            resolved = fwd[t]
            rec = {"title": resolved, "text": by_title.get(resolved, "")}
            p = _key(host, t)
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(json.dumps(rec, ensure_ascii=False), encoding="utf-8")
            out[t] = rec
        print(f"  fetched {min(i + batch, len(todo))}/{len(todo)} from {host}", file=sys.stderr)
        time.sleep(pause)
    return out
