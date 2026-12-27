#!/usr/bin/env python3
"""
Section 2 — Verified Classical Islamic Wisdom Ingestion (`ar.wikiquote.org`, CC BY-SA 4.0)

Fetches attributed classical sayings of Companions, Imams, and Islamic scholars
from Arabic Wikiquote (CC BY-SA 4.0), filters out misattributed/unsourced sections,
deduplicates against the 15 base primary-book sayings, and saves to
`assets/raw_sources/wikiquote_islamic_wisdom_ar.json`.
"""

from __future__ import annotations

import json
import re
import sys
import time
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any

USER_AGENT = "Quotely-Wikiquote-Ingestion/2.0 (Offline-First Flutter App)"
OUT_FILE = Path("assets/raw_sources/wikiquote_islamic_wisdom_ar.json")

SCHOLARS = [
    ("محمد بن إدريس الشافعي", "الإمام الشافعي رحمه الله", "Imam al-Shafi'i", "knowledge"),
    ("علي بن أبي طالب", "علي بن أبي طالب رضي الله عنه", "Ali ibn Abi Talib", "wisdom_general"),
    ("عمر بن الخطاب", "عمر بن الخطاب رضي الله عنه", "Umar ibn al-Khattab", "patience"),
    ("ابن قيم الجوزية", "ابن قيم الجوزية رحمه الله", "Ibn al-Qayyim", "tawakkul"),
    ("الحسن البصري", "الحسن البصري رحمه الله", "Al-Hasan al-Basri", "zuhd"),
    ("أبو حامد الغزالي", "الإمام الغزالي رحمه الله", "Imam al-Ghazali", "character"),
    ("ابن تيمية", "ابن تيمية رحمه الله", "Ibn Taymiyyah", "sincerity"),
    ("ابن خلدون", "ابن خلدون رحمه الله", "Ibn Khaldun", "knowledge"),
    ("ابن حزم الأندلسي", "ابن حزم الأندلسي رحمه الله", "Ibn Hazm", "character"),
    ("أحمد بن حنبل", "الإمام أحمد بن حنبل رحمه الله", "Imam Ahmad ibn Hanbal", "righteous_work"),
]

BLOCKED = ("انظر أيضاً", "انظر أيضا", "مراجع", "وصلات خارجية", "مصادر", "منسوب", "مختلف")


def fetch_wt(title: str) -> tuple[str, str]:
    q = urllib.parse.urlencode({
        "action": "query", "prop": "revisions", "rvprop": "content",
        "rvslots": "main", "format": "json", "titles": title, "redirects": "1",
    })
    req = urllib.request.Request(f"https://ar.wikiquote.org/w/api.php?{q}", headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=25) as r:
        data = json.loads(r.read().decode("utf-8"))
    pages = data.get("query", {}).get("pages", {})
    pid, page = next(iter(pages.items()))
    if pid == "-1":
        return title, ""
    revs = page.get("revisions", [])
    return page.get("title", title), (revs[0].get("slots", {}).get("main", {}).get("*", "") if revs else "")


def clean_ar(raw: str) -> str:
    txt = re.sub(r"<ref[^>]*>.*?</ref>", "", raw, flags=re.DOTALL | re.IGNORECASE)
    txt = re.sub(r"<[^>]+>", "", txt)
    for _ in range(3):
        txt = re.sub(r"\{\{[^{}]*\}\}", "", txt)
    txt = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", txt)
    txt = re.sub(r"\[\[([^\]]+)\]\]", r"\1", txt)
    txt = txt.replace("'''", "").replace("''", "")
    txt = re.sub(r"\s+", " ", txt).strip().strip('"“”«»\' ')
    return txt


def has_arabic(text: str) -> bool:
    return sum(1 for c in text if "\u0600" <= c <= "\u06FF") >= 12


def main() -> int:
    OUT_FILE.parent.mkdir(parents=True, exist_ok=True)
    seed = json.loads(Path("assets/data/islamic_seed.json").read_text(encoding="utf-8"))
    seen = {re.sub(r"[^\w]", "", s["saying_text_ar"]) for s in seed.get("islamic_sayings", [])}

    records: list[dict[str, Any]] = []
    skipped = 0
    next_id = 500101

    for title, sp_ar, sp_en, cat_slug in SCHOLARS:
        time.sleep(0.35)
        try:
            resolved, wt = fetch_wt(title)
        except Exception as e:
            print(f"[SKIP] {title}: {e}")
            continue
        if not wt:
            continue
        wiki_url = f"https://ar.wikiquote.org/wiki/{urllib.parse.quote(resolved.replace(' ', '_'))}"
        in_blocked = False
        added_for_scholar = 0
        for line in wt.splitlines():
            s = line.strip()
            if s.startswith("=="):
                h = s.strip("=").strip()
                in_blocked = any(b in h for b in BLOCKED)
                continue
            if in_blocked or not s.startswith("* ") or s.startswith("**"):
                continue
            cleaned = clean_ar(s[2:])
            if len(cleaned) < 25 or len(cleaned) > 260 or not has_arabic(cleaned):
                skipped += 1
                continue
            if any(bad in cleaned for bad in ("http", "ويكي", "تصنيف:", "ملف:")):
                skipped += 1
                continue
            nk = re.sub(r"[^\w]", "", cleaned)
            if nk in seen:
                skipped += 1
                continue
            seen.add(nk)
            records.append({
                "id": next_id,
                "category_slug": cat_slug,
                "saying_text_ar": cleaned,
                "speaker_ar": sp_ar,
                "speaker_en": sp_en,
                "book_title_ar": f"ويكي الاقتباس العربية — {resolved} (CC BY-SA 4.0)",
                "volume_page": wiki_url,
                "attribution_status": "attributed",
                "source_code": "islamic_wisdom_classical_pd",
            })
            next_id += 1
            added_for_scholar += 1
            if added_for_scholar >= 12:
                break
        print(f"[OK] {sp_ar}: +{added_for_scholar}")

    OUT_FILE.write_text(
        json.dumps({"source": "ar.wikiquote.org (CC BY-SA 4.0)", "count": len(records), "skipped": skipped, "sayings": records}, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )
    print(f"SECTION 2 WISDOM READY: +{len(records)} new sayings (skipped={skipped})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
