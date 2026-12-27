#!/usr/bin/env python3
"""
Downloads and extracts substantial verified & attributed Arabic quotation datasets from:
  1. ar.wikisource.org — صيد الخاطر (Ibn al-Jawzi, Public Domain, VERIFIED_PRIMARY)
  2. ar.wikisource.org — الأدب الصغير (Ibn al-Muqaffa', Public Domain, VERIFIED_PRIMARY)
  3. ar.wikiquote.org  — 10 major Arab authors/poets (CC BY-SA 4.0, VERIFIED/ATTRIBUTED)

Outputs raw extracts under `assets/raw_sources/external/ar_expanded/`.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

import requests

OUT_DIR = Path("assets/raw_sources/external/ar_expanded")
HEADERS = {"User-Agent": "QuotelyApp/1.0 (https://github.com/quotely; offline-etl)"}

WQ_AUTHORS = [
    ("أبو الطيب المتنبي", "Al-Mutanabbi", "أبو الطيب المتنبي", "Arab", "literature"),
    ("أحمد شوقي", "Ahmad Shawqi", "أحمد شوقي", "Egyptian", "literature"),
    ("إيليا أبو ماضي", "Elia Abu Madi", "إيليا أبو ماضي", "Lebanese", "life"),
    ("ابن خلدون", "Ibn Khaldun", "ابن خلدون", "Arab", "philosophy"),
    ("الجاحظ", "Al-Jahiz", "الجاحظ", "Arab", "wisdom"),
    ("الشافعي", "Imam Al-Shafi'i", "الإمام الشافعي", "Arab", "wisdom"),
    ("جبران خليل جبران", "Kahlil Gibran", "جبران خليل جبران", "Lebanese", "philosophy"),
    ("طه حسين", "Taha Hussein", "طه حسين", "Egyptian", "education"),
    ("عباس محمود العقاد", "Abbas Mahmoud al-Aqqad", "عباس محمود العقاد", "Egyptian", "philosophy"),
    ("مصطفى لطفي المنفلوطي", "Mustafa Lutfi al-Manfaluti", "مصطفى لطفي المنفلوطي", "Egyptian", "literature"),
]

WQ_BLOCK_SECTIONS = (
    "منسوب", "مشكوك", "قيل عنه", "أقوال عن", "انظر", "مراجع", "وصلات", "مصادر", "حواش", "ترجمة",
)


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


def extract_sayd_al_khatir() -> list[dict]:
    r = requests.get(
        "https://ar.wikisource.org/w/api.php",
        params={
            "action": "query",
            "list": "allpages",
            "apprefix": "صيد الخاطر/",
            "aplimit": 250,
            "format": "json",
        },
        headers=HEADERS,
        timeout=15,
    )
    pages = [p["title"] for p in r.json().get("query", {}).get("allpages", [])]
    contents = fetch_revisions("https://ar.wikisource.org/w/api.php", pages)
    out = []
    for title, raw in contents.items():
        body = re.sub(r"\{\{.*?\}\}", "", raw, flags=re.S)
        body = re.sub(r"={2,}.*?={2,}", "", body)
        for line in body.splitlines():
            c = clean_wiki(line)
            if len(c) < 40:
                continue
            sents = re.split(r"(?<=[.!؟])\s+", c)
            cand = sents[0].strip()
            if 40 <= len(cand) <= 230 and re.search(r"[\u0600-\u06FF]", cand):
                out.append({
                    "text": cand,
                    "chapter": title.replace("صيد الخاطر/", ""),
                    "source_url": "https://ar.wikisource.org/wiki/" + title.replace(" ", "_"),
                })
                break
    return out


def extract_adab_al_saghir() -> list[dict]:
    r = requests.get(
        "https://ar.wikisource.org/w/api.php",
        params={
            "action": "query",
            "list": "allpages",
            "apprefix": "الأدب الصغير",
            "aplimit": 30,
            "format": "json",
        },
        headers=HEADERS,
        timeout=15,
    )
    pages = [p["title"] for p in r.json().get("query", {}).get("allpages", [])]
    contents = fetch_revisions("https://ar.wikisource.org/w/api.php", pages)
    out = []
    seen = set()
    for title, raw in contents.items():
        if "تصدير" in title or "استدراك" in title:
            continue
        body = re.sub(r"\{\{.*?\}\}", "", raw, flags=re.S)
        body = re.sub(r"={2,}.*?={2,}", "", body)
        for line in body.splitlines():
            c = clean_wiki(line)
            if len(c) < 35:
                continue
            for sent in re.split(r"(?<=[.!؟])\s+", c):
                cand = sent.strip()
                if 35 <= len(cand) <= 220 and cand not in seen and re.search(r"[\u0600-\u06FF]", cand):
                    seen.add(cand)
                    out.append({
                        "text": cand,
                        "chapter": title,
                        "source_url": "https://ar.wikisource.org/wiki/" + title.replace(" ", "_"),
                    })
                    if len(out) >= 40:
                        return out
    return out


def extract_ar_wikiquote() -> list[dict]:
    titles = [x[0] for x in WQ_AUTHORS]
    meta_by_title = {x[0]: x for x in WQ_AUTHORS}
    contents = fetch_revisions("https://ar.wikiquote.org/w/api.php", titles)
    out = []
    for title, raw in contents.items():
        _, name_en, name_ar, nationality, default_cat = meta_by_title[title]
        section_blocked = False
        lines = raw.splitlines()
        for idx, line in enumerate(lines):
            s = line.strip()
            if s.startswith("=="):
                sec = s.strip("= ").lower()
                section_blocked = any(b in sec for b in WQ_BLOCK_SECTIONS)
                continue
            if section_blocked:
                continue
            if s.startswith("* ") or (s.startswith("*") and not s.startswith("**")):
                cand = clean_wiki(s.lstrip("* "))
                if not (25 <= len(cand) <= 240) or not re.search(r"[\u0600-\u06FF]", cand):
                    continue
                # Check if next line has a citation (** ...)
                citation = None
                if idx + 1 < len(lines) and lines[idx + 1].strip().startswith("**"):
                    citation = clean_wiki(lines[idx + 1].strip().lstrip("* "))
                out.append({
                    "text": cand,
                    "author_title": title,
                    "author_en": name_en,
                    "author_ar": name_ar,
                    "nationality": nationality,
                    "category": default_cat,
                    "citation": citation,
                    "attribution_status": "verified" if citation else "attributed",
                    "source_url": "https://ar.wikiquote.org/wiki/" + title.replace(" ", "_"),
                })
    return out


def main() -> int:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    sayd = extract_sayd_al_khatir()
    adab_s = extract_adab_al_saghir()
    wq = extract_ar_wikiquote()

    (OUT_DIR / "sayd_al_khatir_full.json").write_text(
        json.dumps(sayd, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    (OUT_DIR / "adab_al_saghir.json").write_text(
        json.dumps(adab_s, ensure_ascii=False, indent=2), encoding="utf-8"
    )
    (OUT_DIR / "ar_wikiquote_10authors.json").write_text(
        json.dumps(wq, ensure_ascii=False, indent=2), encoding="utf-8"
    )

    print(json.dumps({
        "sayd_al_khatir": len(sayd),
        "adab_al_saghir": len(adab_s),
        "ar_wikiquote": len(wq),
    }, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
