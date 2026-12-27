#!/usr/bin/env python3
"""
Integrates Autonomous Content Expansion v2 datasets into `assets/data/quotes_seed.json`:
  - ar_v2/ar_wikisource_v2.json (Muqaddimah, Tawq al-Hamamah, Kalila wa Dimna)
  - ar_v2/ar_wikiquote_v2.json (10 new Arab authors)
  - hi_v2/kabir_granthavali.json (Kabir Granthavali, hi.wikisource.org)
  - hi_v2/hi_wikiquote_v2.json (6 Hindi authors, hi.wikiquote.org)
  - en_v2/en_wikisource_v2.json (Emerson Essays, Art of War, en.wikisource.org)
"""

from __future__ import annotations

import json
import re
from pathlib import Path

SEED_JSON = Path("assets/data/quotes_seed.json")
AR_WS = Path("assets/raw_sources/external/ar_v2/ar_wikisource_v2.json")
AR_WQ = Path("assets/raw_sources/external/ar_v2/ar_wikiquote_v2.json")
HI_KABIR = Path("assets/raw_sources/external/hi_v2/kabir_granthavali.json")
HI_WQ = Path("assets/raw_sources/external/hi_v2/hi_wikiquote_v2.json")
EN_WS = Path("assets/raw_sources/external/en_v2/en_wikisource_v2.json")
REPORT_OUT = Path("assets/data/expansion_v2_report.json")

TOPIC_KEYWORDS = {
    "science": ("علم", "علماء", "عقل", "طبيعة", "فكر", "science", "nature", "reason", "experiment", "विज्ञान"),
    "education": ("تعلم", "معلم", "كتاب", "قراءة", "درس", "गुरु", "विद्या", "शिक्षा", "learn", "teach", "study", "book"),
    "leadership": ("ملك", "سلطان", "عدل", "أمة", "أمم", "سياسة", "राज्य", "नीति", "नेतृत्व", "king", "leader", "power", "rule"),
    "patience": ("صبر", "حلم", "تأن", "ذैर्य", "धैर्य", "patience", "endure", "persevere"),
    "courage": ("شجاع", "خوف", "حرب", "سيف", "साहस", "निर्भय", "courage", "brave", "fear", "hero"),
    "love": ("حب", "محبة", "عشق", "ود", "قلب", "प्रेम", "प्रीति", "विरह", "love", "heart", "affection"),
    "friendship": ("صديق", "صاحب", "أخ", "وفاء", "मित्र", "सखा", "friend", "companion", "trust"),
    "happiness": ("سعاد", "فرح", "سرور", "رضى", "सुख", "आनंद", "happy", "joy", "peace", "content"),
    "success": ("نجاح", "عمل", "جهد", "همة", "सफलता", "कर्म", "परिश्रम", "success", "work", "achieve"),
    "literature": ("شعر", "أدب", "بيان", "بلاغة", "قلم", "कवि", "साहित्य", "poetry", "art", "beauty"),
    "philosophy": ("فلسفة", "حقيقة", "وجود", "نفس", "روح", "सत्य", "आत्मा", "मन", "truth", "soul", "mind", "virtue"),
    "life": ("حياة", "دنيا", "زمان", "إنسان", "जीवन", "संसार", "माया", "life", "world", "man", "time"),
}


def classify_topic(text: str, default: str) -> str:
    low = text.lower()
    for cat, kws in TOPIC_KEYWORDS.items():
        if any(k in low for k in kws):
            return cat
    return default


def norm_key(text: str) -> str:
    t = re.sub(r"[\u064B-\u065F\u0670]", "", text.lower())
    t = re.sub(r"[^\w\u0600-\u06FF\u0900-\u097F]+", " ", t)
    return re.sub(r"\s+", " ", t).strip()


def slugify(text: str) -> str:
    return re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")[:48] or "unknown"


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    sources = {x["key"]: x for x in data["sources"]}
    authors = {x["key"]: x for x in data["authors"]}
    valid_cats = {c["slug"] for c in data["categories"]}
    seen = {norm_key(q["original_text"]) for q in data["quotes"]}

    stats = {
        "starting_quotes": len(data["quotes"]),
        "ar_wikisource_v2": {"input": 0, "added": 0, "skipped_dup": 0},
        "ar_wikiquote_v2": {"input": 0, "added": 0, "skipped_dup": 0, "verified": 0, "attributed": 0},
        "hi_kabir_granthavali": {"input": 0, "added": 0, "skipped_dup": 0},
        "hi_wikiquote_v2": {"input": 0, "added": 0, "skipped_dup": 0, "verified": 0, "attributed": 0},
        "en_wikisource_v2": {"input": 0, "added": 0, "skipped_dup": 0},
    }

    # 1. Arabic Wikisource v2 (Public Domain, verified)
    if AR_WS.exists():
        items = json.loads(AR_WS.read_text(encoding="utf-8"))
        stats["ar_wikisource_v2"]["input"] = len(items)
        for idx, item in enumerate(items):
            txt = item["text"].strip()
            nk = norm_key(txt)
            if len(txt) < 35 or nk in seen:
                stats["ar_wikisource_v2"]["skipped_dup"] += 1
                continue
            seen.add(nk)

            akey = item["author_key"]
            if akey not in authors:
                a = {
                    "key": akey,
                    "name_ar": item["author_ar"],
                    "name_en": item["author_en"],
                    "name_hi": None,
                    "nationality": "Arab",
                    "source_reference": item["source_url"],
                }
                authors[akey] = a
                data["authors"].append(a)

            skey = f"ar_ws_v2_{slugify(item['work_en'])}_{idx + 1}"
            if skey not in sources:
                s = {
                    "key": skey,
                    "source_name": f"{item['work_en']} — {item['chapter']} (Arabic Wikisource)",
                    "source_name_ar": f"{item['work_ar']} — {item['chapter']} (ويكي مصدر)",
                    "source_url": item["source_url"],
                    "bibliographic_reference": f"{item['author_en']}, {item['work_en']}, {item['chapter']}. {item['rights']}.",
                    "license_code": "public_domain",
                }
                sources[skey] = s
                data["sources"].append(s)

            cat = classify_topic(txt, item["category"])
            if cat not in valid_cats:
                cat = "wisdom"

            data["quotes"].append({
                "original_text": txt,
                "original_language": "ar",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": None,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat,
                "source_key": skey,
                "attribution_status": "verified",
                "license_code": "public_domain",
                "origin": "editorial",
                "original_work_rights": item["rights"],
                "translation_rights": "N/A (original Arabic)",
                "license_evidence": item["source_url"],
                "has_citation": True,
                "author_nationality": "Arab",
            })
            stats["ar_wikisource_v2"]["added"] += 1

    # 2. Arabic Wikiquote v2 (CC BY-SA 4.0)
    if AR_WQ.exists():
        items = json.loads(AR_WQ.read_text(encoding="utf-8"))
        stats["ar_wikiquote_v2"]["input"] = len(items)
        for item in items:
            txt = item["text"].strip()
            nk = norm_key(txt)
            if len(txt) < 25 or nk in seen:
                stats["ar_wikiquote_v2"]["skipped_dup"] += 1
                continue
            seen.add(nk)

            slug = slugify(item["author_en"])
            akey = f"ar_wq_v2_{slug}"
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

            skey = f"ar_wq_v2_src_{slug}"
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
            stats["ar_wikiquote_v2"][attr] += 1
            cat = classify_topic(txt, item["category"])
            if cat not in valid_cats:
                cat = "wisdom"

            data["quotes"].append({
                "original_text": txt,
                "original_language": "ar",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": None,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat,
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
            stats["ar_wikiquote_v2"]["added"] += 1

    # 3. Hindi Kabir Granthavali (hi.wikisource.org, Public Domain, verified)
    if HI_KABIR.exists():
        items = json.loads(HI_KABIR.read_text(encoding="utf-8"))
        stats["hi_kabir_granthavali"]["input"] = len(items)
        akey = "hi_ws_kabir"
        if akey not in authors:
            a = {
                "key": akey,
                "name_ar": "كبير داس",
                "name_en": "Kabir Das",
                "name_hi": "कबीर दास",
                "nationality": "Indian",
                "source_reference": "https://hi.wikisource.org/wiki/%E0%A4%95%E0%A4%AC%E0%A5%80%E0%A4%B0_%E0%A4%97%E0%A5%8D%E0%A4%B0%E0%A4%82%E0%A4%A5%E0%A4%BE%E0%A4%B5%E0%A4%B2%E0%A5%80",
            }
            authors[akey] = a
            data["authors"].append(a)

        for idx, item in enumerate(items):
            txt = item["text"].strip()
            nk = norm_key(txt)
            if len(txt) < 20 or nk in seen:
                stats["hi_kabir_granthavali"]["skipped_dup"] += 1
                continue
            seen.add(nk)

            skey = f"hi_ws_kabir_granth_{idx + 1}"
            if skey not in sources:
                s = {
                    "key": skey,
                    "source_name": f"Kabir Granthavali — {item['chapter']} (Hindi Wikisource)",
                    "source_name_ar": f"كبير غرانتافالي — {item['chapter']} (ويكي مصدر الهندية)",
                    "source_url": item["source_url"],
                    "bibliographic_reference": f"Kabir Das (15th c.), Kabir Granthavali, {item['chapter']}. Public Domain.",
                    "license_code": "public_domain",
                }
                sources[skey] = s
                data["sources"].append(s)

            cat = classify_topic(txt, "wisdom")
            data["quotes"].append({
                "original_text": txt,
                "original_language": "hi",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": txt,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat if cat in valid_cats else "wisdom",
                "source_key": skey,
                "attribution_status": "verified",
                "license_code": "public_domain",
                "origin": "editorial",
                "original_work_rights": "Public Domain (15th-century classical Hindi/Sant Bhasha work)",
                "translation_rights": "N/A (original Hindi)",
                "license_evidence": item["source_url"],
                "has_citation": True,
                "author_nationality": "Indian",
            })
            stats["hi_kabir_granthavali"]["added"] += 1

    # 4. Hindi Wikiquote v2 (CC BY-SA 4.0)
    if HI_WQ.exists():
        items = json.loads(HI_WQ.read_text(encoding="utf-8"))
        stats["hi_wikiquote_v2"]["input"] = len(items)
        for item in items:
            txt = item["text"].strip()
            nk = norm_key(txt)
            if len(txt) < 20 or nk in seen:
                stats["hi_wikiquote_v2"]["skipped_dup"] += 1
                continue
            seen.add(nk)

            slug = slugify(item["author_en"])
            akey = f"hi_wq_v2_{slug}"
            if akey not in authors:
                a = {
                    "key": akey,
                    "name_ar": item["author_en"],
                    "name_en": item["author_en"],
                    "name_hi": item["author_hi"],
                    "nationality": item["nationality"],
                    "source_reference": item["source_url"],
                }
                authors[akey] = a
                data["authors"].append(a)

            skey = f"hi_wq_v2_src_{slug}"
            if skey not in sources:
                s = {
                    "key": skey,
                    "source_name": f"{item['author_en']} (Hindi Wikiquote)",
                    "source_name_ar": f"{item['author_en']} (ويكي الاقتباس الهندية)",
                    "source_url": item["source_url"],
                    "bibliographic_reference": f"Hindi Wikiquote (hi.wikiquote.org), {item['author_title']}. CC BY-SA 4.0.",
                    "license_code": "cc_by_sa_4_0",
                }
                sources[skey] = s
                data["sources"].append(s)

            attr = item["attribution_status"]
            stats["hi_wikiquote_v2"][attr] += 1
            cat = classify_topic(txt, item["category"])
            data["quotes"].append({
                "original_text": txt,
                "original_language": "hi",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": txt,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat if cat in valid_cats else "wisdom",
                "source_key": skey,
                "attribution_status": attr,
                "license_code": "cc_by_sa_4_0",
                "origin": "editorial",
                "original_work_rights": "Quote text © its original author/PD per Wikiquote; page text CC BY-SA 4.0",
                "translation_rights": "N/A (original Hindi)",
                "license_evidence": item["source_url"],
                "has_citation": bool(item.get("citation")),
                "author_nationality": item["nationality"],
            })
            stats["hi_wikiquote_v2"]["added"] += 1

    # 5. English Wikisource v2 (Public Domain, verified)
    if EN_WS.exists():
        items = json.loads(EN_WS.read_text(encoding="utf-8"))
        stats["en_wikisource_v2"]["input"] = len(items)
        for idx, item in enumerate(items):
            txt = item["text"].strip()
            nk = norm_key(txt)
            if len(txt) < 35 or nk in seen:
                stats["en_wikisource_v2"]["skipped_dup"] += 1
                continue
            seen.add(nk)

            akey = item["author_key"]
            if akey not in authors:
                a = {
                    "key": akey,
                    "name_ar": item["author_ar"],
                    "name_en": item["author_en"],
                    "name_hi": None,
                    "nationality": None,
                    "source_reference": item["source_url"],
                }
                authors[akey] = a
                data["authors"].append(a)

            skey = f"en_ws_v2_{slugify(item['work_en'])}_{idx + 1}"
            if skey not in sources:
                s = {
                    "key": skey,
                    "source_name": f"{item['work_en']} — {item['chapter']} (English Wikisource)",
                    "source_name_ar": f"{item['work_en']} — {item['chapter']} (ويكي مصدر الإنجليزية)",
                    "source_url": item["source_url"],
                    "bibliographic_reference": f"{item['author_en']}, {item['work_en']}, {item['chapter']}. {item['rights']}.",
                    "license_code": "public_domain",
                }
                sources[skey] = s
                data["sources"].append(s)

            cat = classify_topic(txt, item["category"])
            data["quotes"].append({
                "original_text": txt,
                "original_language": "en",
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": None,
                "translation_status": "native",
                "translator_attribution": None,
                "author_key": akey,
                "category_slug": cat if cat in valid_cats else "wisdom",
                "source_key": skey,
                "attribution_status": "verified",
                "license_code": "public_domain",
                "origin": "editorial",
                "original_work_rights": item["rights"],
                "translation_rights": "N/A (original English)",
                "license_evidence": item["source_url"],
                "has_citation": True,
            })
            stats["en_wikisource_v2"]["added"] += 1

    stats["final_quotes"] = len(data["quotes"])
    SEED_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")
    REPORT_OUT.write_text(json.dumps(stats, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(stats, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
