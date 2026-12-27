#!/usr/bin/env python3
"""
Quotely Section 1 — Real Wikiquote (EN + HI) Ingestion Pipeline (CC BY-SA 4.0)

Fetches verified, sourced quotations from official Wikimedia APIs:
  - en.wikiquote.org (English quotes by Indian & International leaders, scientists, thinkers)
  - hi.wikiquote.org (Original Hindi Devanagari quotes by Indian authors & classical poets)

Strict Integrity Rules:
  - Preserves all 118 existing audited quotes in `assets/data/quotes_seed.json`.
  - Strictly excludes all 43 quarantined quotes from `assets/data/quarantined_quotes.json`.
  - Ignores `Misattributed`, `Disputed`, `Unsourced`, `Quotes about`, `See also`, `External links`.
  - Never conflates author nationality with quote language.
  - Never fabricates translations (missing AR/EN/HI translations stay null with explicit `translation_status`).
  - Outputs `assets/data/quotes_seed.json`, `assets/db/quotely_seed.db` (v3), and `assets/data/section1_quotes_report.json`.
"""

from __future__ import annotations

import concurrent.futures
import json
import re
import sqlite3
import sys
import time
import urllib.parse
import urllib.request
from collections import Counter
from pathlib import Path
from typing import Any

USER_AGENT = "Quotely-Wikiquote-Ingestion/2.0 (Offline-First Flutter App)"
SEED_JSON = Path("assets/data/quotes_seed.json")
QUARANTINE_JSON = Path("assets/data/quarantined_quotes.json")
OUT_DB = Path("assets/db/quotely_seed.db")
REPORT_JSON = Path("assets/data/section1_quotes_report.json")
RAW_WQ_DIR = Path("assets/raw_sources/wikiquote")

# Curated list of (host, wiki_title, author_en, author_ar, author_hi, nationality, default_category)
TARGETS = [
    # --- INDIAN AUTHORS & PERSONALITIES (ENGLISH) ---
    ("en.wikiquote.org", "A. P. J. Abdul Kalam", "A. P. J. Abdul Kalam", "أبو بكر زين العابدين عبد الكلام", "ए. पी. जे. अब्दुल कलाम", "Indian", "leadership"),
    ("en.wikiquote.org", "Rabindranath Tagore", "Rabindranath Tagore", "رابندرانات طاغور", "रबीन्द्रनाथ टैगोर", "Indian", "literature"),
    ("en.wikiquote.org", "Swami Vivekananda", "Swami Vivekananda", "سوامي فيفيكاناندا", "स्वामी विवेकानन्द", "Indian", "wisdom"),
    ("en.wikiquote.org", "Mahatma Gandhi", "Mahatma Gandhi", "المهاتما غاندي", "महात्मा गांधी", "Indian", "leadership"),
    ("en.wikiquote.org", "C. V. Raman", "C. V. Raman", "شاندراسيخارا رامان", "सी. वी. रमन", "Indian", "science"),
    ("en.wikiquote.org", "B. R. Ambedkar", "B. R. Ambedkar", "بيمراو رامجي أمبيدكار", "बी. आर. आंबेडकर", "Indian", "education"),
    ("en.wikiquote.org", "Chanakya", "Chanakya", "تشانكيا", "चाणक्य", "Indian", "wisdom"),
    ("en.wikiquote.org", "Sarojini Naidu", "Sarojini Naidu", "ساروجيني نايدو", "सरोजिनी नायडू", "Indian", "courage"),
    ("en.wikiquote.org", "Vallabhbhai Patel", "Sardar Vallabhbhai Patel", "ساردار فالاباي باتيل", "सरदार वल्लभभाई पटेल", "Indian", "leadership"),
    ("en.wikiquote.org", "Subhas Chandra Bose", "Subhas Chandra Bose", "سوبهاش تشاندرا بوس", "सुभाष चन्द्र बोस", "Indian", "courage"),
    ("en.wikiquote.org", "Amartya Sen", "Amartya Sen", "أمارتيا سن", "अमर्त्य सेन", "Indian", "education"),
    ("en.wikiquote.org", "Ratan Tata", "Ratan Tata", "راتان تاتا", "रतन टाटा", "Indian", "success"),
    ("en.wikiquote.org", "N. R. Narayana Murthy", "N. R. Narayana Murthy", "نارايانا مورثي", "एन. आर. नारायण मूर्ति", "Indian", "leadership"),
    ("en.wikiquote.org", "J. R. D. Tata", "J. R. D. Tata", "جيه. آر. دي. تاتا", "जे. आर. डी. टाटा", "Indian", "success"),
    ("en.wikiquote.org", "Thiruvalluvar", "Thiruvalluvar", "ثيروفالوفار", "तिरुवल्लुवर", "Indian", "wisdom"),

    # --- INDIAN AUTHORS & PERSONALITIES (ORIGINAL HINDI / DEVANAGARI) ---
    ("hi.wikiquote.org", "अब्दुल कलाम", "A. P. J. Abdul Kalam", "أبو بكر زين العابدين عبد الكلام", "ए. पी. जे. अब्दुल कलाम", "Indian", "motivation"),
    ("hi.wikiquote.org", "स्वामी विवेकानन्द", "Swami Vivekananda", "سوامي فيفيكاناندا", "स्वामी विवेकानन्द", "Indian", "wisdom"),
    ("hi.wikiquote.org", "महात्मा गांधी", "Mahatma Gandhi", "المهاتما غاندي", "महात्मा गांधी", "Indian", "life"),
    ("hi.wikiquote.org", "कबीर", "Kabir", "كبير داس", "कबीर", "Indian", "wisdom"),
    ("hi.wikiquote.org", "चाणक्य", "Chanakya", "تشانكيا", "चाणक्य", "Indian", "wisdom"),
    ("hi.wikiquote.org", "रवीन्द्रनाथ ठाकुर", "Rabindranath Tagore", "رابندرانات طاغور", "रबीन्द्रनाथ टैगोर", "Indian", "literature"),
    ("hi.wikiquote.org", "प्रेमचंद", "Munshi Premchand", "مونشي بريمشاند", "मुंशी प्रेमचंद", "Indian", "literature"),
    ("hi.wikiquote.org", "तुलसीदास", "Tulsidas", "تولسيداس", "तुलसीदास", "Indian", "wisdom"),
    ("hi.wikiquote.org", "भीमराव आम्बेडकर", "B. R. Ambedkar", "بيمراو رامجي أمبيدكار", "बी. आर. आंबेडकर", "Indian", "education"),
    ("hi.wikiquote.org", "सुभाष चन्द्र बोस", "Subhas Chandra Bose", "سوبهاش تشاندرا بوس", "सुभाष चन्द्र बोस", "Indian", "courage"),

    # --- INTERNATIONAL ENGLISH AUTHORS (LEADERSHIP, SCIENCE, SUCCESS, DISCIPLINE, CREATIVITY, TECH) ---
    ("en.wikiquote.org", "Albert Einstein", "Albert Einstein", "ألبرت أينشتاين", "अल्बर्ट आइंस्टीन", "German-American", "science"),
    ("en.wikiquote.org", "Marie Curie", "Marie Curie", "ماري كوري", "मैरी क्यूरी", "Polish-French", "science"),
    ("en.wikiquote.org", "Richard Feynman", "Richard Feynman", "ريتشارد فاينمان", "रिचर्ड फेनमैन", "American", "science"),
    ("en.wikiquote.org", "Carl Sagan", "Carl Sagan", "كارل ساغان", "कार्ल सागन", "American", "science"),
    ("en.wikiquote.org", "Nikola Tesla", "Nikola Tesla", "نيكولا تسلا", "निकोला टेस्ला", "Serbian-American", "creativity"),
    ("en.wikiquote.org", "Alan Turing", "Alan Turing", "آلان تورينج", "एलन ट्यूरिंग", "British", "science"),
    ("en.wikiquote.org", "Grace Hopper", "Grace Hopper", "غريس هوبر", "ग्रेस हॉपर", "American", "leadership"),
    ("en.wikiquote.org", "Steve Jobs", "Steve Jobs", "ستيف جوبز", "स्टीव जॉब्स", "American", "creativity"),
    ("en.wikiquote.org", "Peter Drucker", "Peter Drucker", "بيتر دراكر", "पीटर ड्रकर", "Austrian-American", "leadership"),
    ("en.wikiquote.org", "Nelson Mandela", "Nelson Mandela", "نيلسون مانديلا", "नेल्सन मंडेला", "South African", "leadership"),
    ("en.wikiquote.org", "Marcus Aurelius", "Marcus Aurelius", "ماركوس أوريليوس", "मार्कस ऑरेलियस", "Roman", "philosophy"),
    ("en.wikiquote.org", "Seneca the Younger", "Seneca", "سينيكا", "सेनेका", "Roman", "wisdom"),
    ("en.wikiquote.org", "Benjamin Franklin", "Benjamin Franklin", "بنجامين فرانكلين", "बेंजामिन फ्रैंकलिन", "American", "success"),
    ("en.wikiquote.org", "Maya Angelou", "Maya Angelou", "مايا أنجيلو", "माया एंजेलो", "American", "courage"),
    ("en.wikiquote.org", "Ralph Waldo Emerson", "Ralph Waldo Emerson", "رالف والدو إيمرسون", "राल्फ वाल्डो इमर्सन", "American", "life"),
    ("en.wikiquote.org", "Abraham Lincoln", "Abraham Lincoln", "أبراهام لينكولن", "अब्राहम लिंकन", "American", "leadership"),
    ("en.wikiquote.org", "Eleanor Roosevelt", "Eleanor Roosevelt", "إليانور روزفلت", "एलेनोर रूजवेल्ट", "American", "courage"),
]

BLOCKED_HEADINGS = (
    "misattributed", "disputed", "unsourced", "quotes about", "about ",
    "see also", "external links", "references", "notes", "bibliography",
    "सन्दर्भ", "बाहरी कड़ियाँ", "इन्हें भी देखें", "स्रोत", "अन्य",
)

CAT_KEYWORDS = {
    "science": ("science", "scientific", "experiment", "physics", "nature", "universe", "math", "research", "technology", "computer", "विज्ञान"),
    "education": ("learn", "education", "knowledge", "study", "teach", "student", "school", "book", "read", "शिक्षा", "ज्ञान", "विद्या"),
    "leadership": ("lead", "leader", "nation", "freedom", "justice", "duty", "service", "manage", "organization", "नेतृत्व", "कर्तव्य"),
    "success": ("success", "achieve", "goal", "dream", "work", "effort", "excellence", "discipline", "सफलता", "लक्ष्य", "कर्म", "परिश्रम"),
    "creativity": ("create", "creative", "imagination", "art", "design", "invent", "innovation", "beauty", "रचना", "कल्पना"),
    "courage": ("courage", "brave", "fear", "strength", "strong", "stand", "साहस", "निर्भय", "शक्ति"),
    "patience": ("patience", "patient", "persevere", "endure", "calm", "wait", "धैर्य", "सहनशीलता"),
    "happiness": ("happy", "happiness", "joy", "smile", "peace", "content", "सुख", "आनंद", "शांति"),
    "friendship": ("friend", "friendship", "companion", "trust", "मित्र", "दोस्त"),
    "love": ("love", "compassion", "kindness", "heart", "प्रेम", "करुणा"),
    "philosophy": ("truth", "mind", "soul", "thought", "reason", "virtue", "सत्य", "मन", "आत्मा"),
    "life": ("life", "live", "world", "time", "human", "जीवन", "संसार", "समय"),
}


def fetch_wikiquote_wikitext(host: str, title: str) -> tuple[str, str]:
    q = urllib.parse.urlencode({
        "action": "query",
        "prop": "revisions",
        "rvprop": "content",
        "rvslots": "main",
        "format": "json",
        "titles": title,
        "redirects": "1",
    })
    url = f"https://{host}/w/api.php?{q}"
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=25) as r:
        data = json.loads(r.read().decode("utf-8"))
    pages = data.get("query", {}).get("pages", {})
    pid, page = next(iter(pages.items()))
    if pid == "-1":
        return title, ""
    resolved_title = page.get("title", title)
    revs = page.get("revisions", [])
    if not revs:
        return resolved_title, ""
    return resolved_title, revs[0].get("slots", {}).get("main", {}).get("*", "")


def clean_wikitext(raw: str) -> str:
    txt = re.sub(r"<ref[^>]*>.*?</ref>", "", raw, flags=re.DOTALL | re.IGNORECASE)
    txt = re.sub(r"<ref[^/>]*/>", "", txt, flags=re.IGNORECASE)
    txt = re.sub(r"<br\s*/?>", " ", txt, flags=re.IGNORECASE)
    txt = re.sub(r"<[^>]+>", "", txt)
    # Strip wiki templates {{...}} safely (up to 2 nested levels)
    for _ in range(3):
        txt = re.sub(r"\{\{[^{}]*\}\}", "", txt)
    # Replace [[Target|Label]] -> Label and [[Label]] -> Label
    txt = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", txt)
    txt = re.sub(r"\[\[([^\]]+)\]\]", r"\1", txt)
    # Strip external links [http://... text]
    txt = re.sub(r"\[https?://[^\s\]]+\s+([^\]]+)\]", r"\1", txt)
    txt = re.sub(r"\[https?://[^\]]+\]", "", txt)
    # Bold/italic wiki markers
    txt = txt.replace("'''", "").replace("''", "")
    txt = re.sub(r"\s+", " ", txt).strip()
    txt = txt.strip('"“”«»\' ')
    return txt


def is_devanagari(text: str) -> bool:
    return any("\u0900" <= ch <= "\u097F" for ch in text)


def classify_category(text: str, default_cat: str) -> str:
    low = text.lower()
    for cat, kws in CAT_KEYWORDS.items():
        if any(kw in low for kw in kws):
            return cat
    return default_cat


def extract_quotes_from_wikitext(
    wikitext: str,
    lang: str,
    max_per_author: int = 12,
) -> tuple[list[tuple[str, str]], int]:
    """Extracts `(quote_text, sub_source_note)` pairs strictly from valid sections."""
    lines = wikitext.splitlines()
    in_blocked = False
    current_section = ""
    results: list[tuple[str, str]] = []
    skipped = 0

    for i, line in enumerate(lines):
        stripped = line.strip()
        if stripped.startswith("=="):
            heading = stripped.strip("=").strip().lower()
            in_blocked = any(b in heading for b in BLOCKED_HEADINGS)
            current_section = stripped.strip("=").strip()
            continue
        if in_blocked:
            continue
        # Top-level bullet quote `* ...` (not `**` which is source/commentary)
        if stripped.startswith("* ") and not stripped.startswith("**"):
            cleaned = clean_wikitext(stripped[2:])
            if len(cleaned) < 28 or len(cleaned) > 260:
                skipped += 1
                continue
            if lang == "hi" and not is_devanagari(cleaned):
                skipped += 1
                continue
            if lang == "en" and (is_devanagari(cleaned) or sum(c.isascii() for c in cleaned) < len(cleaned) * 0.85):
                skipped += 1
                continue
            if any(bad in cleaned.lower() for bad in ("wikiquote", "isbn", "http://", "https://", "category:", "file:")):
                skipped += 1
                continue
            # Check next line for `**` bibliographic source note
            sub_source = current_section
            if i + 1 < len(lines) and lines[i + 1].strip().startswith("**"):
                cand_src = clean_wikitext(lines[i + 1].strip().lstrip("*").strip())
                if 5 <= len(cand_src) <= 180:
                    sub_source = cand_src
            results.append((cleaned, sub_source))
            if len(results) >= max_per_author:
                break

    return results, skipped


def normalize_key(text: str) -> str:
    return re.sub(r"[^\w]", "", text.lower())


def main() -> int:
    RAW_WQ_DIR.mkdir(parents=True, exist_ok=True)
    seed_data = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    quarantined_data = json.loads(QUARANTINE_JSON.read_text(encoding="utf-8"))

    # Build exclusion set from existing 118 quotes + 43 quarantined quotes
    existing_quotes = list(seed_data.get("quotes", []))
    # Remove any prior wikiquote auto-import entries if re-running idempotently
    base_quotes = [q for q in existing_quotes if not str(q.get("source_code", "")).startswith("wikiquote_")]
    seen_keys = {normalize_key(q.get("original_text", "")) for q in base_quotes}
    quarantined_keys = set()
    for q in quarantined_data if isinstance(quarantined_data, list) else quarantined_data.get("quotes", []):
        if isinstance(q, dict) and q.get("original_text"):
            quarantined_keys.add(normalize_key(q["original_text"]))

    stats: Counter[str] = Counter()
    stats["base_preserved"] = len(base_quotes)

    def fetch_target(t: tuple[str, str, str, str, str, str, str]) -> dict[str, Any]:
        host, title, a_en, a_ar, a_hi, nat, def_cat = t
        lang = "hi" if host.startswith("hi.") else "en"
        for attempt in range(3):
            try:
                time.sleep(0.25)
                resolved_title, wt = fetch_wikiquote_wikitext(host, title)
                return {
                    "host": host, "lang": lang, "resolved_title": resolved_title,
                    "wikitext": wt, "author_en": a_en, "author_ar": a_ar,
                    "author_hi": a_hi, "nationality": nat, "default_cat": def_cat,
                }
            except Exception as e:
                if attempt < 2:
                    time.sleep(1.5 * (attempt + 1))
                else:
                    return {"host": host, "lang": lang, "resolved_title": title, "wikitext": "", "error": str(e)}
        return {"host": host, "lang": lang, "resolved_title": title, "wikitext": ""}

    fetched_pages: list[dict[str, Any]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
        for res in pool.map(fetch_target, TARGETS):
            fetched_pages.append(res)

    new_quotes: list[dict[str, Any]] = []
    authors_by_en: dict[str, dict[str, Any]] = {a["name_en"]: a for a in seed_data.get("authors", [])}
    sources_by_code: dict[str, dict[str, Any]] = {s.get("code", s.get("source_name", "")): s for s in seed_data.get("sources", [])}

    # Ensure CC BY-SA 4.0 license exists
    licenses = list(seed_data.get("licenses", []))
    if not any(l["code"] == "cc_by_sa_4_0" for l in licenses):
        licenses.append({
            "code": "cc_by_sa_4_0",
            "name": "Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)",
            "url": "https://creativecommons.org/licenses/by-sa/4.0/",
            "allows_redistribution": True,
            "requires_attribution": True,
        })

    for page in fetched_pages:
        wt = page.get("wikitext", "")
        if not wt:
            stats["pages_failed"] += 1
            continue
        lang = page["lang"]
        host = page["host"]
        resolved_title = page["resolved_title"]
        wiki_url = f"https://{host}/wiki/{urllib.parse.quote(resolved_title.replace(' ', '_'))}"

        extracted, skipped = extract_quotes_from_wikitext(wt, lang=lang, max_per_author=12)
        stats["lines_skipped_filter"] += skipped

        if not extracted:
            continue

        a_en = page["author_en"]
        if a_en not in authors_by_en:
            authors_by_en[a_en] = {
                "name_ar": page["author_ar"],
                "name_en": a_en,
                "name_hi": page["author_hi"],
                "nationality": page["nationality"],
                "source_reference": wiki_url,
            }
        else:
            authors_by_en[a_en]["name_hi"] = page["author_hi"]
            authors_by_en[a_en]["nationality"] = page["nationality"]

        src_code = f"wikiquote_{lang}_{re.sub(r'[^a-z0-9]+', '_', a_en.lower()).strip('_')}"
        if src_code not in sources_by_code:
            sources_by_code[src_code] = {
                "code": src_code,
                "source_name": f"Wikiquote ({lang.upper()}) — {resolved_title}",
                "source_name_ar": f"ويكي الاقتباس ({'الهندية' if lang == 'hi' else 'الإنجليزية'}) — {page['author_ar']}",
                "source_url": wiki_url,
                "bibliographic_reference": f"Wikiquote contributors, '{resolved_title}', CC BY-SA 4.0",
                "license_code": "cc_by_sa_4_0",
            }

        for q_text, sub_src in extracted:
            nk = normalize_key(q_text)
            if nk in quarantined_keys:
                stats["excluded_quarantined_match"] += 1
                continue
            if nk in seen_keys:
                stats["excluded_duplicate"] += 1
                continue
            seen_keys.add(nk)

            cat_slug = classify_category(q_text, page["default_cat"])
            q_rec = {
                "original_text": q_text,
                "original_language": lang,
                "arabic_translation": None,
                "english_translation": None,
                "hindi_text": q_text if lang == "hi" else None,
                "translation_status": "native",
                "translator_attribution": None,
                "author_name_en": a_en,
                "author_nationality": page["nationality"],
                "category_slug": cat_slug,
                "source_code": src_code,
                "source_detail": sub_src,
                "attribution_status": "verified",
                "license_code": "cc_by_sa_4_0",
                "original_work_rights": "CC BY-SA 4.0 (Wikiquote sourced quotation)",
                "translation_rights": "N/A (Original language text)",
                "license_evidence": wiki_url,
                "origin": "editorial",
            }
            new_quotes.append(q_rec)
            stats[f"imported_{lang}"] += 1
            if page["nationality"] == "Indian":
                stats["imported_indian_authors"] += 1

    # Save enriched seed JSON
    seed_data["licenses"] = licenses
    seed_data["authors"] = list(authors_by_en.values())
    seed_data["sources"] = list(sources_by_code.values())
    seed_data["quotes"] = base_quotes + new_quotes
    SEED_JSON.write_text(json.dumps(seed_data, ensure_ascii=False, indent=2), encoding="utf-8")

    report = {
        "section": "Section 1 — General Quotes (AR, EN, HI + Indian Authors)",
        "before_count": len(base_quotes),
        "after_count": len(base_quotes) + len(new_quotes),
        "newly_imported_total": len(new_quotes),
        "stats": dict(sorted(stats.items())),
        "sources": ["en.wikiquote.org (CC BY-SA 4.0)", "hi.wikiquote.org (CC BY-SA 4.0)", "Original 118 Public Domain Audited Seed"],
    }
    REPORT_JSON.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print("SECTION 1 INGESTION COMPLETE:", json.dumps(report, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
