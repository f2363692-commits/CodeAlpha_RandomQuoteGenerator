#!/usr/bin/env python3
"""
Autonomous Content Expansion v2 — Hindi & English Primary Sources:
  1. hi.wikisource.org:
     - कबीर ग्रंथावली (Kabir Granthavali, Public Domain, VERIFIED_PRIMARY)
  2. hi.wikiquote.org (6 authors, CC BY-SA 4.0):
     - तुलसीदास, मुंशी प्रेमचंद, भारतेंदु हरिश्चंद्र, रामकृष्ण परमहंस, चाणक्य, स्वामी दयानंद सरस्वती
  3. en.wikisource.org (Public Domain, VERIFIED_PRIMARY):
     - The Art of War (Giles 1910) — Sun Tzu
     - Essays: First Series — Ralph Waldo Emerson
     - The Essays of Francis Bacon — Francis Bacon
"""

from __future__ import annotations

import json
import re
from pathlib import Path

import requests

HI_OUT = Path("assets/raw_sources/external/hi_v2")
EN_OUT = Path("assets/raw_sources/external/en_v2")
HEADERS = {"User-Agent": "QuotelyApp/1.0 (https://github.com/quotely; offline-etl)"}

HI_WQ_AUTHORS = [
    ("तुलसीदास", "Tulsidas", "तुलसीदास", "Indian", "literature"),
    ("मुंशी प्रेमचंद", "Munshi Premchand", "मुंशी प्रेमचंद", "Indian", "literature"),
    ("भारतेंदु हरिश्चंद्र", "Bharatendu Harishchandra", "भारतेंदु हरिश्चंद्र", "Indian", "literature"),
    ("रामकृष्ण परमहंस", "Ramakrishna Paramahamsa", "रामकृष्ण परमहंस", "Indian", "philosophy"),
    ("चाणक्य", "Chanakya", "चाणक्य", "Indian", "leadership"),
    ("स्वामी दयानंद सरस्वती", "Dayananda Saraswati", "स्वामी दयानंद सरस्वती", "Indian", "education"),
]

HI_BLOCK = ("स्रोतहीन", "विवाद", "आलोचना", "बारे", "सन्दर्भ", "बाहरी", "इन्हें भी", "जीवन")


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


def extract_kabir_granthavali() -> list[dict]:
    r = requests.get(
        "https://hi.wikisource.org/w/api.php",
        params={"action": "query", "list": "allpages", "apprefix": "कबीर ग्रंथावली/", "aplimit": 30, "format": "json"},
        headers=HEADERS,
        timeout=15,
    )
    pages = [p["title"] for p in r.json().get("query", {}).get("allpages", [])]
    contents = fetch_revisions("https://hi.wikisource.org/w/api.php", pages[:20])
    out = []
    seen = set()
    for title, raw in contents.items():
        body = re.sub(r"\{\{.*?\}\}", "", raw, flags=re.S)
        body = re.sub(r"={2,}.*?={2,}", "", body)
        for line in body.splitlines():
            c = clean_wiki(line)
            if 25 <= len(c) <= 200 and re.search(r"[\u0900-\u097F]", c) and "।" in c:
                if c not in seen:
                    seen.add(c)
                    out.append({
                        "text": c,
                        "chapter": title.split("/", 1)[-1],
                        "source_url": "https://hi.wikisource.org/wiki/" + title.replace(" ", "_"),
                    })
                    if len(out) >= 60:
                        return out
    return out


def extract_hi_wikiquote() -> list[dict]:
    titles = [x[0] for x in HI_WQ_AUTHORS]
    meta = {x[0]: x for x in HI_WQ_AUTHORS}
    contents = fetch_revisions("https://hi.wikiquote.org/w/api.php", titles)
    out = []
    for title, raw in contents.items():
        if "{{स्रोतहीन" in raw:
            continue
        _, name_en, name_hi, nat, cat = meta[title]
        blocked = False
        lines = raw.splitlines()
        for idx, line in enumerate(lines):
            s = line.strip()
            if s.startswith("=="):
                sec = s.strip("= ").lower()
                blocked = any(b in sec for b in HI_BLOCK)
                continue
            if blocked:
                continue
            if s.startswith("* ") or (s.startswith("*") and not s.startswith("**")):
                cand = clean_wiki(s.lstrip("* "))
                if not (20 <= len(cand) <= 220) or not re.search(r"[\u0900-\u097F]", cand):
                    continue
                citation = None
                if idx + 1 < len(lines) and lines[idx + 1].strip().startswith("**"):
                    citation = clean_wiki(lines[idx + 1].strip().lstrip("* "))
                out.append({
                    "text": cand,
                    "author_title": title,
                    "author_en": name_en,
                    "author_hi": name_hi,
                    "nationality": nat,
                    "category": cat,
                    "citation": citation,
                    "attribution_status": "verified" if citation else "attributed",
                    "source_url": "https://hi.wikiquote.org/wiki/" + title.replace(" ", "_"),
                })
    return out


def extract_en_wikisource_book(prefix: str, author_key: str, author_en: str, author_ar: str,
                               work_en: str, cat: str, rights: str, max_items: int = 40) -> list[dict]:
    r = requests.get(
        "https://en.wikisource.org/w/api.php",
        params={"action": "query", "list": "allpages", "apprefix": prefix, "aplimit": 30, "format": "json"},
        headers=HEADERS,
        timeout=15,
    )
    pages = [p["title"] for p in r.json().get("query", {}).get("allpages", []) if "/" in p["title"]]
    contents = fetch_revisions("https://en.wikisource.org/w/api.php", pages[:20])
    out = []
    seen = set()
    for title, raw in contents.items():
        if "Epistle Dedicatory" in title or "Preface" in title:
            continue
        body = re.sub(r"\{\{.*?\}\}", "", raw, flags=re.S)
        body = re.sub(r"={2,}.*?={2,}", "", body)
        for line in body.splitlines():
            c = clean_wiki(line)
            if len(c) < 40:
                continue
            for sent in re.split(r"(?<=[.!?])\s+", c):
                cand = sent.strip()
                if 40 <= len(cand) <= 220 and cand not in seen and re.search(r"[a-zA-Z]{4,}", cand):
                    if cand.startswith(("Chapter ", "CHAPTER ", "Section ", "I.", "II.")):
                        continue
                    seen.add(cand)
                    out.append({
                        "text": cand,
                        "author_key": author_key,
                        "author_en": author_en,
                        "author_ar": author_ar,
                        "work_en": work_en,
                        "chapter": title.split("/", 1)[-1],
                        "category": cat,
                        "rights": rights,
                        "source_url": "https://en.wikisource.org/wiki/" + title.replace(" ", "_"),
                    })
                    if len(out) >= max_items:
                        return out
                    break
    return out


def main() -> int:
    HI_OUT.mkdir(parents=True, exist_ok=True)
    EN_OUT.mkdir(parents=True, exist_ok=True)

    kabir = extract_kabir_granthavali()
    hi_wq = extract_hi_wikiquote()

    art_of_war = extract_en_wikisource_book(
        "The Art of War (Giles)/", "en_ws_sun_tzu", "Sun Tzu", "سون تزو",
        "The Art of War (tr. Lionel Giles, 1910)", "leadership",
        "Public Domain (Lionel Giles 1910 translation)", max_items=40,
    )
    emerson = extract_en_wikisource_book(
        "Essays: First Series/", "en_ws_emerson", "Ralph Waldo Emerson", "رالف والدو إيمرسون",
        "Essays: First Series (1841)", "philosophy",
        "Public Domain (Emerson died 1882)", max_items=40,
    )
    bacon = extract_en_wikisource_book(
        "The Essays of Francis Bacon/", "en_ws_bacon", "Francis Bacon", "فرانسيس بيكون",
        "The Essays of Francis Bacon", "wisdom",
        "Public Domain (Francis Bacon died 1626)", max_items=40,
    )

    (HI_OUT / "kabir_granthavali.json").write_text(json.dumps(kabir, ensure_ascii=False, indent=2), encoding="utf-8")
    (HI_OUT / "hi_wikiquote_v2.json").write_text(json.dumps(hi_wq, ensure_ascii=False, indent=2), encoding="utf-8")
    (EN_OUT / "en_wikisource_v2.json").write_text(
        json.dumps(art_of_war + emerson + bacon, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    print(json.dumps({
        "kabir_granthavali": len(kabir),
        "hi_wikiquote_v2": len(hi_wq),
        "art_of_war": len(art_of_war),
        "emerson_essays": len(emerson),
        "bacon_essays": len(bacon),
    }, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
