#!/usr/bin/env python3
"""
Priority 1 + 2 Content Quality Fix & Expansion v4:
  1. Fixes HTML entities (`html.unescape`) & removes mid-sentence lowercase `en_ws_v3` fragments.
  2. Adds 8 new Arabic authors from `ar.wikiquote.org` (CC BY-SA 4.0).
  3. Adds 4 more verified Kabir Granthavali chapters from `hi.wikisource.org` (Public Domain).
"""

from __future__ import annotations

import html
import json
import re
from pathlib import Path

import requests

SEED_JSON = Path("assets/data/quotes_seed.json")
REPORT_OUT = Path("assets/data/expansion_v4_report.json")
HEADERS = {"User-Agent": "QuotelyApp/1.0 (https://github.com/quotely; offline-etl)"}


def norm_key(text: str) -> str:
    t = re.sub(r"[\u064B-\u065F\u0670]", "", text.lower())
    t = re.sub(r"[^\w\u0600-\u06FF\u0900-\u097F]+", " ", t)
    return re.sub(r"\s+", " ", t).strip()


def slugify(s: str) -> str:
    return re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")[:48] or "unknown"


def clean_html_lines(raw_html: str) -> list[str]:
    txt = re.sub(r"<style[^>]*>.*?</style>", "", raw_html, flags=re.S | re.I)
    txt = html.unescape(re.sub(r"<[^>]+>", "\n", txt))
    return [re.sub(r"\s+", " ", ln).strip() for ln in txt.splitlines() if ln.strip()]


def fetch_kabir_chapters() -> list[dict]:
    pages = [
        "कबीर ग्रंथावली/(१२) चितावणी कौ अंग",
        "कबीर ग्रंथावली/(१३) मन को अंग",
        "कबीर ग्रंथावली/(१६) माया कौ अंग",
        "कबीर ग्रंथावली/(१७) चाँणक कौ अंग",
    ]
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
        lines = clean_html_lines(r.json().get("parse", {}).get("text", {}).get("*", ""))
        for i in range(1, len(lines)):
            if "॥" in lines[i] and "—" not in lines[i] and "—" not in lines[i - 1] and "=" not in lines[i - 1]:
                if 15 <= len(lines[i - 1]) <= 95 and 15 <= len(lines[i]) <= 95:
                    sec = re.sub(r"॥[०-९0-9]+॥", "॥", lines[i]).strip()
                    doha = f"{lines[i - 1]}\n{sec}"
                    if doha not in seen and re.search(r"[\u0900-\u097F]", doha):
                        seen.add(doha)
                        out.append({
                            "text": doha,
                            "chapter": page.split("/", 1)[-1],
                            "source_url": "https://hi.wikisource.org/wiki/" + page.replace(" ", "_"),
                        })
                        if len(out) >= 45:
                            return out
    return out


def fetch_ar_wq_v4() -> list[dict]:
    authors = [
        ("أبو تمام", "Abu Tammam", "أبو تمام", "Arab", "literature"),
        ("ابن القيم", "Ibn Qayyim al-Jawziyya", "ابن قيم الجوزية", "Arab", "wisdom"),
        ("ابن زيدون", "Ibn Zaydun", "ابن زيدون", "Arab", "love"),
        ("البحتري", "Al-Buhturi", "البحتري", "Arab", "literature"),
        ("الحسن البصري", "Al-Hasan al-Basri", "الحسن البصري", "Arab", "patience"),
        ("امرؤ القيس", "Imru' al-Qais", "امرؤ القيس", "Arab", "literature"),
        ("بدر شاكر السياب", "Badr Shakir al-Sayyab", "بدر شاكر السياب", "Iraqi", "literature"),
        ("نزار قباني", "Nizar Qabbani", "نزار قباني", "Syrian", "love"),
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
        timeout=20,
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
        lines = raw.splitlines()
        for idx, line in enumerate(lines):
            s = line.strip()
            if s.startswith("=="):
                sec = s.strip("= ").lower()
                blocked = any(b in sec for b in ("منسوب", "مشكوك", "انظر", "مراجع", "وصلات", "قيل عنه"))
                continue
            if blocked:
                continue
            if s.startswith("* ") or (s.startswith("*") and not s.startswith("**")):
                t = re.sub(r"<ref[^>]*>.*?</ref>", "", s.lstrip("* "), flags=re.S | re.I)
                t = re.sub(r"<[^>]+>", "", t)
                t = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", t)
                t = re.sub(r"\[\[([^\]]+)\]\]", r"\1", t)
                t = html.unescape(re.sub(r"\s+", " ", t)).strip("«»\"' ")
                if 25 <= len(t) <= 230 and re.search(r"[\u0600-\u06FF]", t) and "[عدل]" not in t:
                    citation = None
                    if idx + 1 < len(lines) and lines[idx + 1].strip().startswith("**"):
                        citation = re.sub(r"<[^>]+>", "", lines[idx + 1].strip().lstrip("* ")).strip()
                    out.append({
                        "text": t,
                        "author_title": title,
                        "author_en": name_en,
                        "author_ar": name_ar,
                        "nationality": nat,
                        "category": cat,
                        "attribution_status": "verified" if citation else "attributed",
                        "source_url": "https://ar.wikiquote.org/wiki/" + title.replace(" ", "_"),
                    })
    return out


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))

    # 1. Clean HTML entities & drop mid-sentence lowercase fragments from en_ws_v3
    cleaned_quotes = []
    fixed_entities = 0
    dropped_fragments = 0
    for q in data["quotes"]:
        txt = q["original_text"]
        if re.search(r"&(amp|quot|lt|gt|nbsp|#\d+);", txt):
            txt = html.unescape(txt)
            q["original_text"] = txt
            fixed_entities += 1
        if q.get("source_key", "").startswith("en_ws_v3_") and txt and txt[0].islower():
            dropped_fragments += 1
            continue
        cleaned_quotes.append(q)
    data["quotes"] = cleaned_quotes

    sources = {x["key"]: x for x in data["sources"]}
    authors = {x["key"]: x for x in data["authors"]}
    seen = {norm_key(q["original_text"]) for q in data["quotes"]}

    ar_items = fetch_ar_wq_v4()
    hi_items = fetch_kabir_more() if False else fetch_kabir_chapters()

    added_ar = 0
    added_hi = 0

    for item in ar_items:
        nk = norm_key(item["text"])
        if nk in seen:
            continue
        seen.add(nk)
        slug = slugify(item["author_en"])
        akey = f"ar_wq_v4_{slug}"
        if akey not in authors:
            a = {"key": akey, "name_ar": item["author_ar"], "name_en": item["author_en"], "name_hi": None, "nationality": item["nationality"], "source_reference": item["source_url"]}
            authors[akey] = a
            data["authors"].append(a)
        skey = f"ar_wq_v4_src_{slug}"
        if skey not in sources:
            s = {"key": skey, "source_name": f"{item['author_en']} (Arabic Wikiquote)", "source_name_ar": f"{item['author_ar']} (ويكي الاقتباس)", "source_url": item["source_url"], "bibliographic_reference": f"Arabic Wikiquote (ar.wikiquote.org), {item['author_title']}. CC BY-SA 4.0.", "license_code": "cc_by_sa_4_0"}
            sources[skey] = s
            data["sources"].append(s)
        data["quotes"].append({
            "original_text": item["text"], "original_language": "ar",
            "arabic_translation": None, "english_translation": None, "hindi_text": None,
            "translation_status": "native", "translator_attribution": None,
            "author_key": akey, "category_slug": item["category"], "source_key": skey,
            "attribution_status": item["attribution_status"], "license_code": "cc_by_sa_4_0", "origin": "editorial",
            "original_work_rights": "Quote text © its original author/PD per Wikiquote; page text CC BY-SA 4.0",
            "translation_rights": "N/A (original Arabic)", "license_evidence": item["source_url"],
            "has_citation": item["attribution_status"] == "verified", "author_nationality": item["nationality"],
        })
        added_ar += 1

    for idx, item in enumerate(hi_items):
        nk = norm_key(item["text"])
        if nk in seen:
            continue
        seen.add(nk)
        skey = f"hi_ws_kabir_v4_{idx + 1}"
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
        added_hi += 1

    SEED_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    report = {
        "fixed_html_entities": fixed_entities,
        "dropped_lowercase_fragments": dropped_fragments,
        "added_ar_wq_v4": added_ar,
        "added_hi_kabir_v4": added_hi,
        "final_total": len(data["quotes"]),
    }
    REPORT_OUT.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
