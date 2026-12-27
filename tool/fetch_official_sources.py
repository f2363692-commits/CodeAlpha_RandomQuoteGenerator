#!/usr/bin/env python3
"""
Quotely Official Dataset Downloader (Offline-First Ingestion Stage 1)

Downloads verified, redistribution-permitted source datasets directly from
their official publishers into `assets/raw_sources/` with SHA-256 checksums,
version metadata, and record counts:
  1. Tanzil.net (`quran-uthmani.xml` — CC BY 3.0, 6,236 Ayat)
  2. QuranEnc.com (`arabic_moyassar`, `arabic_mokhtasar`, `english_rwwad`, `english_saheeh` — 6,236 Ayat each)
  3. HadeethEnc.com (Bilingual AR + EN graded & explained Hadiths + Prophetic Adhkar/Duas)
"""

from __future__ import annotations

import concurrent.futures
import datetime
import hashlib
import json
import sys
import urllib.request
from pathlib import Path
from typing import Any

RAW_DIR = Path("assets/raw_sources")
USER_AGENT = "Quotely-Official-Ingestion/2.0 (Offline-First Flutter App)"


def fetch_bytes(url: str, timeout: int = 30) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=timeout) as resp:
        return resp.read()


def fetch_json(url: str, timeout: int = 30) -> Any:
    return json.loads(fetch_bytes(url, timeout=timeout).decode("utf-8"))


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def download_tanzil(manifest: dict[str, Any]) -> None:
    out = RAW_DIR / "quran-uthmani.xml"
    url = "https://tanzil.net/pub/download/index.php?quranType=uthmani&outType=xml&agree=true"
    if not out.exists() or out.stat().st_size < 1_000_000:
        out.write_bytes(fetch_bytes(url, timeout=45))
    manifest["tanzil_uthmani"] = {
        "file": str(out.as_posix()),
        "url": url,
        "license": "CC BY 3.0",
        "bytes": out.stat().st_size,
        "sha256": sha256_file(out),
    }
    print(f"[OK] Tanzil XML: {out.stat().st_size:,} bytes")


def download_quranenc_package(key: str, meta: dict[str, Any], manifest: dict[str, Any]) -> None:
    out = RAW_DIR / f"quranenc_{key}.json"
    if out.exists() and out.stat().st_size > 500_000:
        existing = json.loads(out.read_text(encoding="utf-8"))
        if len(existing.get("verses", [])) == 6236:
            manifest[f"quranenc_{key}"] = {
                "file": str(out.as_posix()),
                "key": key,
                "version": existing.get("version", meta.get("version", "1.0")),
                "count": 6236,
                "sha256": sha256_file(out),
            }
            print(f"[CACHED] QuranEnc {key}: 6236 verses")
            return

    def fetch_surah(sura_num: int) -> tuple[int, list[dict[str, Any]]]:
        url = f"https://quranenc.com/api/v1/translation/sura/{key}/{sura_num}"
        data = fetch_json(url, timeout=30)
        return sura_num, data.get("result", [])

    verses: list[dict[str, Any]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=12) as pool:
        futures = [pool.submit(fetch_surah, s) for s in range(1, 115)]
        by_surah: dict[int, list[dict[str, Any]]] = {}
        for fut in concurrent.futures.as_completed(futures):
            s_num, rows = fut.result()
            by_surah[s_num] = rows
        for s in range(1, 115):
            verses.extend(by_surah[s])

    payload = {
        "source": "QuranEnc.com",
        "key": key,
        "title": meta.get("title", key),
        "language": meta.get("language_iso_code", "ar" if key.startswith("arabic") else "en"),
        "version": meta.get("version", "1.0"),
        "downloaded_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "count": len(verses),
        "verses": verses,
    }
    out.write_text(json.dumps(payload, ensure_ascii=False), encoding="utf-8")
    manifest[f"quranenc_{key}"] = {
        "file": str(out.as_posix()),
        "key": key,
        "version": payload["version"],
        "count": len(verses),
        "sha256": sha256_file(out),
    }
    print(f"[OK] QuranEnc {key}: {len(verses)} verses (v{payload['version']})")


def download_hadeethenc(manifest: dict[str, Any], target_limit: int = 800) -> None:
    out = RAW_DIR / "hadeethenc_bilingual.json"
    if out.exists() and out.stat().st_size > 500_000:
        existing = json.loads(out.read_text(encoding="utf-8"))
        if len(existing.get("hadiths", [])) >= target_limit:
            manifest["hadeethenc"] = {
                "file": str(out.as_posix()),
                "count": len(existing["hadiths"]),
                "sha256": sha256_file(out),
            }
            print(f"[CACHED] HadeethEnc: {len(existing['hadiths'])} bilingual hadiths")
            return

    # Fetch IDs across major root categories (Virtues/Manners, Quran, Creed, Jurisprudence, Seerah, Da'wah)
    root_ids = ["5", "1", "3", "7", "6", "4"]
    seen_ids: list[str] = []
    seen_set: set[str] = set()

    for cat_id in root_ids:
        if len(seen_ids) >= target_limit:
            break
        page = 1
        while len(seen_ids) < target_limit:
            url = f"https://hadeethenc.com/api/v1/hadeeths/list/?language=en&category_id={cat_id}&page={page}&per_page=100"
            try:
                res = fetch_json(url, timeout=30)
            except Exception:
                break
            rows = res.get("data", [])
            if not rows:
                break
            for r in rows:
                hid = str(r.get("id", "")).strip()
                if hid and hid not in seen_set:
                    seen_set.add(hid)
                    seen_ids.append(hid)
                    if len(seen_ids) >= target_limit:
                        break
            last_page = int(res.get("meta", {}).get("last_page", page))
            if page >= last_page:
                break
            page += 1

    print(f"Collected {len(seen_ids)} unique HadeethEnc IDs. Fetching bilingual AR+EN details...")

    def fetch_one(hid: str) -> dict[str, Any] | None:
        url = f"https://hadeethenc.com/api/v1/hadeeths/one/?language=en&id={hid}"
        try:
            d = fetch_json(url, timeout=25)
            if d.get("hadeeth_ar") and d.get("hadeeth"):
                return d
        except Exception:
            return None
        return None

    hadiths: list[dict[str, Any]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=14) as pool:
        for res in pool.map(fetch_one, seen_ids):
            if res is not None:
                hadiths.append(res)

    payload = {
        "source": "HadeethEnc.com",
        "license": "HadeethEnc Free Offline Redistribution Terms (Verbatim + Attribution + Version)",
        "downloaded_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        "count": len(hadiths),
        "hadiths": hadiths,
    }
    out.write_text(json.dumps(payload, ensure_ascii=False), encoding="utf-8")
    manifest["hadeethenc"] = {
        "file": str(out.as_posix()),
        "count": len(hadiths),
        "sha256": sha256_file(out),
    }
    print(f"[OK] HadeethEnc: {len(hadiths)} bilingual AR+EN hadiths saved")


def main() -> int:
    RAW_DIR.mkdir(parents=True, exist_ok=True)
    manifest: dict[str, Any] = {
        "generated_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    }

    download_tanzil(manifest)

    # Fetch QuranEnc metadata list
    qenc_list = fetch_json("https://quranenc.com/api/v1/translations/list").get("translations", [])
    meta_by_key = {t["key"]: t for t in qenc_list if "key" in t}

    for key in ["arabic_moyassar", "arabic_mokhtasar", "english_rwwad", "english_saheeh"]:
        download_quranenc_package(key, meta_by_key.get(key, {}), manifest)

    download_hadeethenc(manifest, target_limit=800)

    manifest_path = RAW_DIR / "sources_manifest.json"
    manifest_path.write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Manifest written to {manifest_path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
