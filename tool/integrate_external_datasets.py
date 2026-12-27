#!/usr/bin/env python3
"""
Idempotently integrates newly downloaded external datasets into `assets/data/quotes_seed.json`:
  1. ar_sayd_al_khatir (ar.wikisource.org, Public Domain, attribution_status='verified')
  2. quotable_io_data (github.com/quotable-io/data, MIT, attribution_status='attributed')
  3. nkilm_hindi_quotes (github.com/nkilm/hindi-quotes, MIT, attribution_status='unverified')

Preserves all existing quotes untouched and deduplicates by normalized text.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

SEED_JSON = Path("assets/data/quotes_seed.json")
SAYD_JSON = Path("assets/raw_sources/external/ar_sayd_al_khatir/sayd_al_khatir_extract.json")
QUOTABLE_QUOTES = Path("assets/raw_sources/external/quotable_io_data/quotes.json")
QUOTABLE_AUTHORS = Path("assets/raw_sources/external/quotable_io_data/authors.json")
HINDI_QUOTES = Path("assets/raw_sources/external/nkilm_hindi_quotes/hindiQuotes.json")
REPORT_OUT = Path("assets/data/external_integration_report.json")


def norm_key(text: str) -> str:
    t = re.sub(r"[\u064B-\u065F\u0670]", "", text.lower())
    t = re.sub(r"[^\w\u0600-\u06FF\u0900-\u097F]+", " ", t)
    return re.sub(r"\s+", " ", t).strip()


def slugify(text: str) -> str:
    s = re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")
    return s[:48] or "unknown"


TAG_TO_CAT = {
    "wisdom": "wisdom",
    "inspirational": "motivation",
    "motivational": "motivation",
    "success": "success",
    "business": "success",
    "work": "success",
    "life": "life",
    "change": "life",
    "time": "life",
    "education": "education",
    "knowledge": "education",
    "learning": "education",
    "leadership": "leadership",
    "politics": "leadership",
    "happiness": "happiness",
    "humor": "happiness",
    "science": "science",
    "technology": "science",
    "friendship": "friendship",
    "creativity": "creativity",
    "art": "creativity",
    "imagination": "creativity",
    "philosophy": "philosophy",
    "truth": "philosophy",
    "virtue": "philosophy",
    "literature": "literature",
    "poetry": "literature",
    "love": "love",
    "courage": "courage",
    "patience": "patience",
    "perseverance": "patience",
    "positive": "motivation",
    "attitude": "motivation",
    "sad": "life",
}


def map_category(tags: list[str], default: str = "wisdom") -> str:
    for tag in tags:
        k = tag.strip().lower()
        if k in TAG_TO_CAT:
            return TAG_TO_CAT[k]
    return default


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))

    licenses = {x["code"]: x for x in data["licenses"]}
    sources = {x["key"]: x for x in data["sources"]}
    authors = {x["key"]: x for x in data["authors"]}
    valid_cats = {c["slug"] for c in data["categories"]}

    seen_texts = {norm_key(q["original_text"]) for q in data["quotes"]}
    stats = {
        "starting_quotes": len(data["quotes"]),
        "sayd_al_khatir": {"input": 0, "added": 0, "skipped_dup": 0},
        "quotable_io_data": {"input": 0, "added": 0, "skipped_dup": 0, "skipped_invalid": 0},
        "nkilm_hindi_quotes": {"input": 0, "added": 0, "skipped_dup": 0, "skipped_invalid": 0},
    }

    # Ensure MIT license exists
    if "mit" not in licenses:
        mit = {
            "code": "mit",
            "name": "MIT License",
            "url": "https://opensource.org/licenses/MIT",
            "allows_redistribution": True,
            "requires_attribution": True,
        }
        licenses["mit"] = mit
        data["licenses"].append(mit)

    # 1. Sayd al-Khatir (ar.wikisource.org, Public Domain, verified)
    if SAYD_JSON.exists():
        sayd_items = json.loads(SAYD_JSON.read_text(encoding="utf-8"))
        stats["sayd_al_khatir"]["input"] = len(sayd_items)

        author_key = "ibn_al_jawzi"
        if author_key not in authors:
            a = {
                "key": author_key,
                "name_ar": "ابن الجوزي",
                "name_en": "Ibn al-Jawzi",
                "name_hi": None,
                "nationality": "Arab",
                "source_reference": "https://ar.wikisource.org/wiki/%D8%B5%D9%8A%D8%AF_%D8%A7%D9%84%D8%AE%D8%A7%D8%B7%D8%B1",
            }
            authors[author_key] = a
            data["authors"].append(a)

        for idx, item in enumerate(sayd_items):
            txt = item["text"].strip()
            nk = norm_key(txt)
            if not txt or nk in seen_texts:
                stats["sayd_al_khatir"]["skipped_dup"] += 1
                continue
            seen_texts.add(nk)

            skey = f"ws_sayd_al_khatir_{idx + 1}"
            if skey not in sources:
                s = {
                    "key": skey,
                    "source_name": f"Sayd al-Khatir — {item['chapter']} (Arabic Wikisource)",
                    "source_name_ar": f"صيد الخاطر — {item['chapter']} (ويكي مصدر)",
                    "source_url": item["source_url"],
                    "bibliographic_reference": f"Ibn al-Jawzi (d. 597 AH), Sayd al-Khatir, {item['chapter']}. Public Domain.",
                    "license_code": "public_domain",
                }
                sources[skey] = s
                data["sources"].append(s)

            data["quotes"].append({
                "original_text": txt,
                "original_language": "ar",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": None,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": author_key,
                "category_slug": "wisdom",
                "source_key": skey,
                "attribution_status": "verified",
                "license_code": "public_domain",
                "origin": "editorial",
                "original_work_rights": "Public Domain (Author died 597 AH / 1201 CE)",
                "translation_rights": "N/A (original Arabic)",
                "license_evidence": item["source_url"],
                "has_citation": True,
                "author_nationality": "Arab",
            })
            stats["sayd_al_khatir"]["added"] += 1

    # 2. quotable-io/data (MIT, attributed)
    if QUOTABLE_QUOTES.exists():
        q_items = json.loads(QUOTABLE_QUOTES.read_text(encoding="utf-8"))
        a_bio = {}
        if QUOTABLE_AUTHORS.exists():
            for au in json.loads(QUOTABLE_AUTHORS.read_text(encoding="utf-8")):
                a_bio[au.get("name", "").strip()] = au

        stats["quotable_io_data"]["input"] = len(q_items)
        skey = "ext_quotable_io_data"
        if skey not in sources:
            s = {
                "key": skey,
                "source_name": "Quotable Open Data Repository (github.com/quotable-io/data)",
                "source_name_ar": "مستودع بيانات Quotable المفتوح (GitHub)",
                "source_url": "https://github.com/quotable-io/data",
                "bibliographic_reference": "Community-curated English quotations dataset (quotable-io/data, MIT).",
                "license_code": "mit",
            }
            sources[skey] = s
            data["sources"].append(s)

        for item in q_items:
            txt = (item.get("content") or "").strip()
            author_name = (item.get("author") or "").strip()
            if len(txt) < 12 or not author_name:
                stats["quotable_io_data"]["skipped_invalid"] += 1
                continue
            nk = norm_key(txt)
            if nk in seen_texts:
                stats["quotable_io_data"]["skipped_dup"] += 1
                continue
            seen_texts.add(nk)

            akey = f"ext_q_{slugify(author_name)}"
            if akey not in authors:
                bio = a_bio.get(author_name, {})
                a = {
                    "key": akey,
                    "name_ar": author_name,
                    "name_en": author_name,
                    "name_hi": None,
                    "nationality": None,
                    "biography_en": bio.get("bio"),
                    "source_reference": bio.get("link") or "https://github.com/quotable-io/data",
                }
                authors[akey] = a
                data["authors"].append(a)

            cat = map_category(item.get("tags") or [], default="wisdom")
            if cat not in valid_cats:
                cat = "wisdom"

            data["quotes"].append({
                "original_text": txt,
                "original_language": "en",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": None,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat,
                "source_key": skey,
                "attribution_status": "attributed",
                "license_code": "mit",
                "origin": "editorial",
                "original_work_rights": "MIT dataset compilation (quotable-io/data); individual quotes attributed without primary work citation.",
                "translation_rights": "N/A (original English)",
                "license_evidence": "https://github.com/quotable-io/data",
                "has_citation": False,
            })
            stats["quotable_io_data"]["added"] += 1

    # 3. nkilm/hindi-quotes (MIT, unverified — no author metadata in upstream dataset)
    if HINDI_QUOTES.exists():
        hi_items = json.loads(HINDI_QUOTES.read_text(encoding="utf-8"))
        stats["nkilm_hindi_quotes"]["input"] = len(hi_items)
        skey = "ext_nkilm_hindi_quotes"
        if skey not in sources:
            s = {
                "key": skey,
                "source_name": "Hindi Quotes Collection (github.com/nkilm/hindi-quotes)",
                "source_name_ar": "مجموعة اقتباسات هندية (nkilm/hindi-quotes)",
                "source_url": "https://github.com/nkilm/hindi-quotes",
                "bibliographic_reference": "nkilm/hindi-quotes MIT repository (unattributed community Hindi sayings).",
                "license_code": "mit",
            }
            sources[skey] = s
            data["sources"].append(s)

        akey = "ext_hindi_collection"
        if akey not in authors:
            a = {
                "key": akey,
                "name_ar": "مجموعة هندية (غير منسوبة)",
                "name_en": "Hindi Collection (Unattributed)",
                "name_hi": "हिन्दी संग्रह (अज्ञात स्रोत)",
                "nationality": "Indian",
                "source_reference": "https://github.com/nkilm/hindi-quotes",
            }
            authors[akey] = a
            data["authors"].append(a)

        for item in hi_items:
            txt = (item.get("quote") or "").strip()
            if len(txt) < 10 or not re.search(r"[\u0900-\u097F]", txt):
                stats["nkilm_hindi_quotes"]["skipped_invalid"] += 1
                continue
            nk = norm_key(txt)
            if nk in seen_texts:
                stats["nkilm_hindi_quotes"]["skipped_dup"] += 1
                continue
            seen_texts.add(nk)

            qtype = (item.get("type") or "wisdom").strip().lower()
            cat = map_category([qtype], default="wisdom")
            if cat not in valid_cats:
                cat = "wisdom"

            data["quotes"].append({
                "original_text": txt,
                "original_language": "hi",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": txt,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat,
                "source_key": skey,
                "attribution_status": "unverified",
                "license_code": "mit",
                "origin": "editorial",
                "original_work_rights": "MIT repository (nkilm/hindi-quotes); upstream lacks per-quote author citation.",
                "translation_rights": "N/A (original Hindi)",
                "license_evidence": "https://github.com/nkilm/hindi-quotes/blob/main/LICENSE",
                "has_citation": False,
                "author_nationality": "Indian",
            })
            stats["nkilm_hindi_quotes"]["added"] += 1

    stats["final_quotes"] = len(data["quotes"])
    SEED_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    REPORT_OUT.write_text(json.dumps(stats, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(stats, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
