#!/usr/bin/env python3
"""
Autonomous Content Expansion v2 — Arabic Sources:
  1. ar.wikisource.org:
     - مقدمة ابن خلدون (Ibn Khaldun, d. 1406 CE, Public Domain, VERIFIED_PRIMARY)
     - طوق الحمامة (Ibn Hazm, d. 1064 CE, Public Domain, VERIFIED_PRIMARY)
     - كليلة ودمنة (Ibn al-Muqaffa', d. 759 CE, Public Domain, VERIFIED_PRIMARY)
  2. ar.wikiquote.org (10 new authors, CC BY-SA 4.0):
     - ابن سينا، ابن رشد، الغزالي، أبو العلاء المعري، مصطفى صادق الرافعي،
       ميخائيل نعيمة، نجيب محفوظ، محمود درويش، عمر الخيام، عنترة بن شداد.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

import requests

OUT_DIR = Path("assets/raw_sources/external/ar_v2")
HEADERS = {"User-Agent": "QuotelyApp/1.0 (https://github.com/quotely; offline-etl)"}

AR_WQ_V2 = [
    ("ابن سينا", "Avicenna (Ibn Sina)", "ابن سينا", "Persian", "science"),
    ("ابن رشد", "Averroes (Ibn Rushd)", "ابن رشد", "Arab", "philosophy"),
    ("الغزالي", "Al-Ghazali", "الإمام الغزالي", "Persian", "philosophy"),
    ("أبو العلاء المعري", "Al-Ma'arri", "أبو العلاء المعري", "Arab", "literature"),
    ("مصطفى صادق الرافعي", "Mustafa Sadiq al-Rafi'i", "مصطفى صادق الرافعي", "Egyptian", "literature"),
    ("ميخائيل نعيمة", "Mikhail Naimy", "ميخائيل نعيمة", "Lebanese", "wisdom"),
    ("نجيب محفوظ", "Naguib Mahfouz", "نجيب محفوظ", "Egyptian", "literature"),
    ("محمود درويش", "Mahmoud Darwish", "محمود درويش", "Palestinian", "literature"),
    ("عمر الخيام", "Omar Khayyam", "عمر الخيام", "Persian", "philosophy"),
    ("عنترة بن شداد", "Antarah ibn Shaddad", "عنترة بن شداد", "Arab", "courage"),
]

WQ_BLOCK = ("منسوب", "مشكوك", "قيل عنه", "أقوال عن", "انظر", "مراجع", "وصلات", "مصادر", "حواش", "ترجمة")


def clean_wiki(raw: str) -> str:
    t = re.sub(r"<ref[^>]*>.*?</ref>", "", raw, flags=re.S | re.I)
    t = re.sub(r"<ref[^/>]*/>", "", t, flags=re.I)
    t = re.sub(r"<br\s*/?>", " ", t, flags=re.I)
    t = re.sub(r"<[^>]+>", "", t)
    for _ in range(3):
        t = re.sub(r"\{\{[^{}]*\}\}", "", t)
    t = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", t)
    t = re.sub(r"\[\[([^\]]+)\]\]", r"\1", t)
    t = re.sub(r"\[https?://[^\s\]]+\s+([^\]]+)\]", r"\1", t)
    t = re.sub(r"\[https?://[^\]]+\]", "", t)
    t = t.replace("'''", "").replace("''", "")
    t = re.sub(r"\s+", " ", t).strip()
    return t.strip("«»\"' ")


def fetch_revisions(api_url: str, titles: list[str]) -> dict[str, str]:
    result: dict[str, str] = {}
    for i in range(0, len(titles), 20):
        batch = titles[i : i + 20]
        r = requests.post(
            api_url,
            data={
                "action": "query",
                "titles": "|".join(batch),
                "prop": "revisions",
                "rvprop": "content",
                "rvslots": "main",
                "format": "json",
            },
            headers=HEADERS,
            timeout=20,
        )
        if r.status_code != 200:
            continue
        for page in r.json().get("query", {}).get("pages", {}).values():
            title = page.get("title", "")
            content = (
                page.get("revisions", [{}])[0]
                .get("slots", {})
                .get("main", {})
                .get("*", "")
            )
            if title and content:
                result[title] = content
    return result


def extract_wikisource_book(prefix: str, author_key: str, author_en: str, author_ar: str,
                            work_en: str, work_ar: str, cat: str, rights: str, max_items: int = 50) -> list[dict]:
    r = requests.get(
        "https://ar.wikisource.org/w/api.php",
        params={"action": "query", "list": "allpages", "apprefix": prefix, "aplimit": 80, "format": "json"},
        headers=HEADERS,
        timeout=15,
    )
    pages = [p["title"] for p in r.json().get("query", {}).get("allpages", []) if "/" in p["title"]]
    contents = fetch_revisions("https://ar.wikisource.org/w/api.php", pages[:60])
    out = []
    seen = set()
    for title, raw in contents.items():
        body = re.sub(r"\{\{.*?\}\}", "", raw, flags=re.S)
        body = re.sub(r"={2,}.*?={2,}", "", body)
        for line in body.splitlines():
            c = clean_wiki(line)
            if len(c) < 45:
                continue
            for sent in re.split(r"(?<=[.!؟])\s+", c):
                cand = sent.strip()
                if 45 <= len(cand) <= 230 and cand not in seen and re.search(r"[\u0600-\u06FF]", cand):
                    if "[عدل]" in cand or "الصفحة" in cand[:12]:
                        continue
                    seen.add(cand)
                    out.append({
                        "text": cand,
                        "author_key": author_key,
                        "author_en": author_en,
                        "author_ar": author_ar,
                        "work_en": work_en,
                        "work_ar": work_ar,
                        "chapter": title.split("/", 1)[-1],
                        "category": cat,
                        "rights": rights,
                        "source_url": "https://ar.wikisource.org/wiki/" + title.replace(" ", "_"),
                    })
                    if len(out) >= max_items:
                        return out
                    break
    return out


def extract_ar_wq_v2() -> list[dict]:
    titles = [x[0] for x in AR_WQ_V2]
    meta = {x[0]: x for x in AR_WQ_V2}
    contents = fetch_revisions("https://ar.wikiquote.org/w/api.php", titles)
    out = []
    for title, raw in contents.items():
        _, name_en, name_ar, nat, cat = meta[title]
        blocked = False
        lines = raw.splitlines()
        for idx, line in enumerate(lines):
            s = line.strip()
            if s.startswith("=="):
                sec = s.strip("= ").lower()
                blocked = any(b in sec for b in WQ_BLOCK)
                continue
            if blocked:
                continue
            if s.startswith("* ") or (s.startswith("*") and not s.startswith("**")):
                cand = clean_wiki(s.lstrip("* "))
                if not (25 <= len(cand) <= 240) or not re.search(r"[\u0600-\u06FF]", cand):
                    continue
                if "[عدل]" in cand or "ويكي" in cand:
                    continue
                citation = None
                if idx + 1 < len(lines) and lines[idx + 1].strip().startswith("**"):
                    citation = clean_wiki(lines[idx + 1].strip().lstrip("* "))
                out.append({
                    "text": cand,
                    "author_title": title,
                    "author_en": name_en,
                    "author_ar": name_ar,
                    "nationality": nat,
                    "category": cat,
                    "citation": citation,
                    "attribution_status": "verified" if citation else "attributed",
                    "source_url": "https://ar.wikiquote.org/wiki/" + title.replace(" ", "_"),
                })
    return out


def main() -> int:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    muqaddimah = extract_wikisource_book(
        "مقدمة ابن خلدون/", "ar_wq_ibn_khaldun", "Ibn Khaldun", "ابن خلدون",
        "Muqaddimah", "مقدمة ابن خلدون", "philosophy",
        "Public Domain (Ibn Khaldun died 1406 CE)", max_items=60,
    )
    tawq = extract_wikisource_book(
        "طوق الحمامة/", "ar_ibn_hazm", "Ibn Hazm", "ابن حزم الأندلسي",
        "Tawq al-Hamamah (The Ring of the Dove)", "طوق الحمامة", "love",
        "Public Domain (Ibn Hazm died 1064 CE)", max_items=50,
    )
    kalila = extract_wikisource_book(
        "كليلة ودمنة(الأميرية، 1937)/", "ibn_al_muqaffa", "Ibn al-Muqaffa'", "ابن المقفع",
        "Kalila wa Dimna", "كليلة ودمنة", "wisdom",
        "Public Domain (Ibn al-Muqaffa' died 759 CE; 1937 Bulaq ed.)", max_items=60,
    )
    wq_v2 = extract_ar_wq_v2()

    ws_all = muqaddimah + tawq + kalila
    (OUT_DIR / "ar_wikisource_v2.json").write_text(json.dumps(ws_all, ensure_ascii=False, indent=2), encoding="utf-8")
    (OUT_DIR / "ar_wikiquote_v2.json").write_text(json.dumps(wq_v2, ensure_ascii=False, indent=2), encoding="utf-8")

    print(json.dumps({
        "muqaddimah": len(muqaddimah),
        "tawq_al_hamamah": len(tawq),
        "kalila_wa_dimna": len(kalila),
        "ar_wikiquote_v2": len(wq_v2),
    }, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
