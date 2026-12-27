#!/usr/bin/env python3
"""
Phase 5 Content Expansion v3:
  - English (en.wikisource.org via action=parse): Francis Bacon Essays + Sun Tzu Art of War (PD, verified)
  - Hindi (hi.wikisource.org via action=parse): Kabir Granthavali additional chapters (PD, verified)
  - Arabic (ar.wikiquote.org): Al-Farabi, Jurji Zaydan, May Ziadeh, Ahmad Amin, Al-Asma'i (CC BY-SA 4.0)
Integrates idempotently into `assets/data/quotes_seed.json`.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

import requests

SEED_JSON = Path("assets/data/quotes_seed.json")
REPORT_OUT = Path("assets/data/expansion_v3_report.json")
HEADERS = {"User-Agent": "QuotelyApp/1.0 (https://github.com/quotely; offline-etl)"}


def norm_key(text: str) -> str:
    t = re.sub(r"[\u064B-\u065F\u0670]", "", text.lower())
    t = re.sub(r"[^\w\u0600-\u06FF\u0900-\u097F]+", " ", t)
    return re.sub(r"\s+", " ", t).strip()


def clean_html_lines(html: str) -> list[str]:
    txt = re.sub(r"<style[^>]*>.*?</style>", "", html, flags=re.S | re.I)
    txt = re.sub(r"<[^>]+>", "\n", txt)
    lines = []
    for ln in txt.splitlines():
        c = re.sub(r"\s+", " ", ln).strip()
        if c:
            lines.append(c)
    return lines


def parse_en_ws_pages(pages: list[str], author_key: str, author_en: str, author_ar: str,
                      work_en: str, cat: str, rights: str, max_items: int = 25) -> list[dict]:
    out = []
    seen = set()
    for page in pages:
        r = requests.get(
            "https://en.wikisource.org/w/api.php",
            params={"action": "parse", "page": page, "prop": "text", "format": "json"},
            headers=HEADERS,
            timeout=15,
        )
        if r.status_code != 200:
            continue
        html = r.json().get("parse", {}).get("text", {}).get("*", "")
        for line in clean_html_lines(html):
            if len(line) < 40:
                continue
            for sent in re.split(r"(?<=[.!?])\s+", line):
                cand = sent.strip()
                if 45 <= len(cand) <= 220 and cand not in seen and re.search(r"[a-zA-Z]{4,}", cand):
                    if any(b in cand.lower() for b in ("wikisource", "public domain", "chapter", "giles", "bacon")):
                        continue
                    seen.add(cand)
                    out.append({
                        "text": cand,
                        "author_key": author_key,
                        "author_en": author_en,
                        "author_ar": author_ar,
                        "work_en": work_en,
                        "chapter": page.split("/", 1)[-1],
                        "category": cat,
                        "rights": rights,
                        "source_url": "https://en.wikisource.org/wiki/" + page.replace(" ", "_"),
                    })
                    if len(out) >= max_items:
                        return out
                    break
    return out


def parse_kabir_more(pages: list[str], max_items: int = 30) -> list[dict]:
    out = []
    seen = set()
    for page in pages:
        r = requests.get(
            "https://hi.wikisource.org/w/api.php",
            params={"action": "parse", "page": page, "prop": "text", "format": "json"},
            headers=HEADERS,
            timeout=15,
        )
        if r.status_code != 200:
            continue
        html = r.json().get("parse", {}).get("text", {}).get("*", "")
        lines = clean_html_lines(html)
        for i in range(1, len(lines)):
            if "॥" in lines[i] and "—" not in lines[i] and "—" not in lines[i - 1] and "=" not in lines[i - 1]:
                if 15 <= len(lines[i - 1]) <= 90 and 15 <= len(lines[i]) <= 90:
                    sec = re.sub(r"॥[०-९0-9]+॥", "॥", lines[i]).strip()
                    doha = f"{lines[i - 1]}\n{sec}"
                    if doha not in seen and re.search(r"[\u0900-\u097F]", doha):
                        seen.add(doha)
                        out.append({
                            "text": doha,
                            "chapter": page.split("/", 1)[-1],
                            "source_url": "https://hi.wikisource.org/wiki/" + page.replace(" ", "_"),
                        })
                        if len(out) >= max_items:
                            return out
    return out


def fetch_ar_wq_extra() -> list[dict]:
    authors = [
        ("الفارابي", "Al-Farabi", "الفارابي", "Arab", "philosophy"),
        ("جرجي زيدان", "Jurji Zaydan", "جرجي زيدان", "Lebanese", "literature"),
        ("مي زيادة", "May Ziadeh", "مي زيادة", "Lebanese", "literature"),
        ("أحمد أمين", "Ahmad Amin", "أحمد أمين", "Egyptian", "education"),
    ]
    titles = [a[0] for a in authors]
    meta = {a[0]: a for a in authors}
    r = requests.post(
        "https://ar.wikiquote.org/w/api.php",
        data={
            "action": "query",
            "titles": "|".join(titles),
            "prop": "revisions",
            "rvprop": "content",
            "rvslots": "main",
            "format": "json",
        },
        headers=HEADERS,
        timeout=15,
    )
    if r.status_code != 200:
        return []
    out = []
    for page in r.json().get("query", {}).get("pages", {}).values():
        title = page.get("title", "")
        if title not in meta or "missing" in page:
            continue
        _, name_en, name_ar, nat, cat = meta[title]
        raw = page.get("revisions", [{}])[0].get("slots", {}).get("main", {}).get("*", "")
        blocked = False
        for line in raw.splitlines():
            s = line.strip()
            if s.startswith("=="):
                sec = s.strip("= ").lower()
                blocked = any(b in sec for b in ("منسوب", "مشكوك", "انظر", "مراجع", "وصلات"))
                continue
            if blocked:
                continue
            if s.startswith("* ") or (s.startswith("*") and not s.startswith("**")):
                t = re.sub(r"<[^>]+>", "", s.lstrip("* "))
                t = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", t)
                t = re.sub(r"\[\[([^\]]+)\]\]", r"\1", t)
                t = re.sub(r"\s+", " ", t).strip("«»\"' ")
                if 25 <= len(t) <= 230 and re.search(r"[\u0600-\u06FF]", t) and "[عدل]" not in t:
                    out.append({
                        "text": t,
                        "author_title": title,
                        "author_en": name_en,
                        "author_ar": name_ar,
                        "nationality": nat,
                        "category": cat,
                        "source_url": "https://ar.wikiquote.org/wiki/" + title.replace(" ", "_"),
                    })
    return out


def slugify(s: str) -> str:
    return re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")[:48] or "unknown"


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    sources = {x["key"]: x for x in data["sources"]}
    authors = {x["key"]: x for x in data["authors"]}
    seen = {norm_key(q["original_text"]) for q in data["quotes"]}

    bacon = parse_en_ws_pages(
        [
            "The Essays of Francis Bacon/I Of Truth",
            "The Essays of Francis Bacon/V Of Adversity",
            "The Essays of Francis Bacon/XXVII Of Friendship",
            "The Essays of Francis Bacon/L Of Studies",
        ],
        "en_ws_bacon", "Francis Bacon", "فرانسيس بيكون",
        "The Essays of Francis Bacon", "wisdom", "Public Domain (Francis Bacon died 1626)", max_items=25,
    )
    suntzu = parse_en_ws_pages(
        [
            "The Art of War (Giles)/Laying Plans",
            "The Art of War (Giles)/Attack by Stratagem",
            "The Art of War (Giles)/Energy",
        ],
        "en_ws_sun_tzu", "Sun Tzu", "سون تزو",
        "The Art of War (tr. Lionel Giles, 1910)", "leadership", "Public Domain (Lionel Giles 1910 translation)", max_items=25,
    )
    kabir_more = parse_kabir_more(
        [
            "कबीर ग्रंथावली/(५) सूरातन कौ अंग",
            "कबीर ग्रंथावली/(१५) करणी बिना कथणी कौ अंग",
        ],
        max_items=30,
    )
    ar_extra = fetch_ar_wq_extra()

    added = {"en_ws_v3": 0, "hi_kabir_v3": 0, "ar_wq_v3": 0}

    for idx, item in enumerate(bacon + suntzu):
        nk = norm_key(item["text"])
        if nk in seen:
            continue
        seen.add(nk)
        akey = item["author_key"]
        if akey not in authors:
            a = {"key": akey, "name_ar": item["author_ar"], "name_en": item["author_en"], "name_hi": None, "nationality": None, "source_reference": item["source_url"]}
            authors[akey] = a
            data["authors"].append(a)
        skey = f"en_ws_v3_{slugify(item['work_en'])}_{idx + 1}"
        if skey not in sources:
            s = {"key": skey, "source_name": f"{item['work_en']} — {item['chapter']} (English Wikisource)", "source_name_ar": f"{item['work_en']} — {item['chapter']} (ويكي مصدر الإنجليزية)", "source_url": item["source_url"], "bibliographic_reference": f"{item['author_en']}, {item['work_en']}, {item['chapter']}. {item['rights']}.", "license_code": "public_domain"}
            sources[skey] = s
            data["sources"].append(s)
        data["quotes"].append({
            "original_text": item["text"], "original_language": "en",
            "arabic_translation": None, "english_translation": None, "hindi_text": None,
            "translation_status": "native", "translator_attribution": None,
            "author_key": akey, "category_slug": item["category"], "source_key": skey,
            "attribution_status": "verified", "license_code": "public_domain", "origin": "editorial",
            "original_work_rights": item["rights"], "translation_rights": "N/A (original English)",
            "license_evidence": item["source_url"], "has_citation": True,
        })
        added["en_ws_v3"] += 1

    for idx, item in enumerate(kabir_more):
        nk = norm_key(item["text"])
        if nk in seen:
            continue
        seen.add(nk)
        skey = f"hi_ws_kabir_v3_{idx + 1}"
        if skey not in sources:
            s = {"key": skey, "source_name": f"Kabir Granthavali — {item['chapter']} (Hindi Wikisource)", "source_name_ar": f"كبير غرانتافالي — {item['chapter']} (ويكي مصدر الهندية)", "source_url": item["source_url"], "bibliographic_reference": f"Kabir Das (15th c.), Kabir Granthavali, {item['chapter']}. Public Domain.", "license_code": "public_domain"}
            sources[skey] = s
            data["sources"].append(s)
        data["quotes"].append({
            "original_text": item["text"], "original_language": "hi",
            "arabic_translation": None, "english_translation": None, "hindi_text": item["text"],
            "translation_status": "native", "translator_attribution": None,
            "author_key": "hi_ws_kabir", "category_slug": "wisdom", "source_key": skey,
            "attribution_status": "verified", "license_code": "public_domain", "origin": "editorial",
            "original_work_rights": "Public Domain (15th-century classical Hindi/Sant Bhasha work)",
            "translation_rights": "N/A (original Hindi)", "license_evidence": item["source_url"],
            "has_citation": True, "author_nationality": "Indian",
        })
        added["hi_kabir_v3"] += 1

    for item in ar_extra:
        nk = norm_key(item["text"])
        if nk in seen:
            continue
        seen.add(nk)
        slug = slugify(item["author_en"])
        akey = f"ar_wq_v3_{slug}"
        if akey not in authors:
            a = {"key": akey, "name_ar": item["author_ar"], "name_en": item["author_en"], "name_hi": None, "nationality": item["nationality"], "source_reference": item["source_url"]}
            authors[akey] = a
            data["authors"].append(a)
        skey = f"ar_wq_v3_src_{slug}"
        if skey not in sources:
            s = {"key": skey, "source_name": f"{item['author_en']} (Arabic Wikiquote)", "source_name_ar": f"{item['author_ar']} (ويكي الاقتباس)", "source_url": item["source_url"], "bibliographic_reference": f"Arabic Wikiquote (ar.wikiquote.org), {item['author_title']}. CC BY-SA 4.0.", "license_code": "cc_by_sa_4_0"}
            sources[skey] = s
            data["sources"].append(s)
        data["quotes"].append({
            "original_text": item["text"], "original_language": "ar",
            "arabic_translation": None, "english_translation": None, "hindi_text": None,
            "translation_status": "native", "translator_attribution": None,
            "author_key": akey, "category_slug": item["category"], "source_key": skey,
            "attribution_status": "attributed", "license_code": "cc_by_sa_4_0", "origin": "editorial",
            "original_work_rights": "Quote text © its original author/PD per Wikiquote; page text CC BY-SA 4.0",
            "translation_rights": "N/A (original Arabic)", "license_evidence": item["source_url"],
            "has_citation": False, "author_nationality": item["nationality"],
        })
        added["ar_wq_v3"] += 1

    SEED_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    REPORT_OUT.write_text(json.dumps(added, indent=2), encoding="utf-8")
    print("v3 added:", json.dumps(added))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
