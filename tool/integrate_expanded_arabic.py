#!/usr/bin/env python3
"""
Idempotently integrates the expanded Arabic datasets under
`assets/raw_sources/external/ar_expanded/` into `assets/data/quotes_seed.json`.
"""

from __future__ import annotations

import json
import re
from pathlib import Path

SEED_JSON = Path("assets/data/quotes_seed.json")
EXP_DIR = Path("assets/raw_sources/external/ar_expanded")
REPORT_OUT = Path("assets/data/ar_expansion_report.json")


def norm_key(text: str) -> str:
    t = re.sub(r"[\u064B-\u065F\u0670]", "", text.lower())
    t = re.sub(r"[^\w\u0600-\u06FF\u0900-\u097F]+", " ", t)
    return re.sub(r"\s+", " ", t).strip()


def is_clean_arabic(text: str) -> bool:
    if len(text) < 25 or not re.search(r"[\u0600-\u06FF]", text):
        return False
    if "[عدل]" in text or "تصنيف:" in text or "ويكي" in text or "http" in text.lower():
        return False
    return True


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    sources = {x["key"]: x for x in data["sources"]}
    authors = {x["key"]: x for x in data["authors"]}
    seen = {norm_key(q["original_text"]) for q in data["quotes"]}

    stats = {
        "starting_quotes": len(data["quotes"]),
        "sayd_al_khatir_full": {"input": 0, "added": 0, "skipped_dup": 0},
        "adab_al_saghir": {"input": 0, "added": 0, "skipped_dup": 0},
        "ar_wikiquote_10authors": {"input": 0, "added": 0, "skipped_dup": 0, "verified": 0, "attributed": 0},
    }

    # 1. Sayd al-Khatir (Ibn al-Jawzi, Public Domain, verified)
    sayd_items = json.loads((EXP_DIR / "sayd_al_khatir_full.json").read_text(encoding="utf-8"))
    stats["sayd_al_khatir_full"]["input"] = len(sayd_items)
    for idx, item in enumerate(sayd_items):
        txt = item["text"].strip()
        nk = norm_key(txt)
        if not is_clean_arabic(txt) or nk in seen:
            stats["sayd_al_khatir_full"]["skipped_dup"] += 1
            continue
        seen.add(nk)

        skey = f"ws_sayd_full_{idx + 1}"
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
            "author_key": "ibn_al_jawzi",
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
        stats["sayd_al_khatir_full"]["added"] += 1

    # 2. Al-Adab al-Saghir (Ibn al-Muqaffa', Public Domain, verified)
    adab_items = json.loads((EXP_DIR / "adab_al_saghir.json").read_text(encoding="utf-8"))
    stats["adab_al_saghir"]["input"] = len(adab_items)
    akey_muqaffa = "ibn_al_muqaffa"
    if akey_muqaffa not in authors:
        a = {
            "key": akey_muqaffa,
            "name_ar": "ابن المقفع",
            "name_en": "Ibn al-Muqaffa'",
            "name_hi": None,
            "nationality": "Arab",
            "source_reference": "https://ar.wikisource.org/wiki/%D8%A7%D9%84%D8%A3%D8%AF%D8%A8_%D8%A7%D9%84%D8%B5%D8%BA%D9%8A%D8%B1",
        }
        authors[akey_muqaffa] = a
        data["authors"].append(a)

    skey_adab_s = "ws_adab_al_saghir"
    if skey_adab_s not in sources:
        s = {
            "key": skey_adab_s,
            "source_name": "Al-Adab al-Saghir — Ibn al-Muqaffa' (Arabic Wikisource)",
            "source_name_ar": "الأدب الصغير — ابن المقفع (ويكي مصدر)",
            "source_url": "https://ar.wikisource.org/wiki/%D8%A7%D9%84%D8%A3%D8%AF%D8%A8_%D8%A7%D9%84%D8%B5%D8%BA%D9%8A%D8%B1",
            "bibliographic_reference": "Abdullah ibn al-Muqaffa' (d. 759 CE), Al-Adab al-Saghir. Public Domain.",
            "license_code": "public_domain",
        }
        sources[skey_adab_s] = s
        data["sources"].append(s)

    for item in adab_items:
        txt = item["text"].strip()
        nk = norm_key(txt)
        if not is_clean_arabic(txt) or nk in seen:
            stats["adab_al_saghir"]["skipped_dup"] += 1
            continue
        seen.add(nk)
        data["quotes"].append({
            "original_text": txt,
            "original_language": "ar",
            "arabic_translation": None,
            "english_translation": None,
            "hindi_text": None,
            "translation_status": "native",
            "translator_attribution": None,
            "author_key": akey_muqaffa,
            "category_slug": "wisdom",
            "source_key": skey_adab_s,
            "attribution_status": "verified",
            "license_code": "public_domain",
            "origin": "editorial",
            "original_work_rights": "Public Domain (Author died 759 CE)",
            "translation_rights": "N/A (original Arabic)",
            "license_evidence": item["source_url"],
            "has_citation": True,
            "author_nationality": "Arab",
        })
        stats["adab_al_saghir"]["added"] += 1

    # 3. Arabic Wikiquote (10 major Arab authors, CC BY-SA 4.0)
    wq_items = json.loads((EXP_DIR / "ar_wikiquote_10authors.json").read_text(encoding="utf-8"))
    stats["ar_wikiquote_10authors"]["input"] = len(wq_items)
    for item in wq_items:
        txt = item["text"].strip()
        nk = norm_key(txt)
        if not is_clean_arabic(txt) or nk in seen:
            stats["ar_wikiquote_10authors"]["skipped_dup"] += 1
            continue
        seen.add(nk)

        slug = re.sub(r"[^a-z0-9]+", "_", item["author_en"].lower()).strip("_")
        akey = f"ar_wq_{slug}"
        if akey not in authors:
            a = {
                "key": akey,
                "name_ar": item["author_ar"],
                "name_en": item["author_en"],
                "name_hi": None,
                "nationality": item["nationality"],
                "source_reference": item["source_url"],
            }
            authors[akey] = a
            data["authors"].append(a)

        skey = f"ar_wq_src_{slug}"
        if skey not in sources:
            s = {
                "key": skey,
                "source_name": f"{item['author_en']} (Arabic Wikiquote)",
                "source_name_ar": f"{item['author_ar']} (ويكي الاقتباس)",
                "source_url": item["source_url"],
                "bibliographic_reference": f"Arabic Wikiquote (ar.wikiquote.org), {item['author_title']}. CC BY-SA 4.0.",
                "license_code": "cc_by_sa_4_0",
            }
            sources[skey] = s
            data["sources"].append(s)

        attr = item["attribution_status"]
        if attr == "verified":
            stats["ar_wikiquote_10authors"]["verified"] += 1
        else:
            stats["ar_wikiquote_10authors"]["attributed"] += 1

        data["quotes"].append({
            "original_text": txt,
            "original_language": "ar",
            "arabic_translation": None,
            "english_translation": None,
            "hindi_text": None,
            "translation_status": "native",
            "translator_attribution": None,
            "author_key": akey,
            "category_slug": item["category"],
            "source_key": skey,
            "attribution_status": attr,
            "license_code": "cc_by_sa_4_0",
            "origin": "editorial",
            "original_work_rights": "Quote text © its original author/PD per Wikiquote; page text CC BY-SA 4.0",
            "translation_rights": "N/A (original Arabic)",
            "license_evidence": item["source_url"],
            "has_citation": bool(item.get("citation")),
            "author_nationality": item["nationality"],
        })
        stats["ar_wikiquote_10authors"]["added"] += 1

    stats["final_quotes"] = len(data["quotes"])
    SEED_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    REPORT_OUT.write_text(json.dumps(stats, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(stats, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
