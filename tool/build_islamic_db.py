#!/usr/bin/env python3
"""
Quotely Islamic Library — Deterministic-ID Content Ingestion Pipeline

Stages:
  Source Acquisition -> License Verification -> Schema Validation ->
  Text Integrity Check -> Attribution & Grading Validation ->
  Duplicate Detection -> SQLite + islamic_fts Build ->
  PRAGMA integrity_check & foreign_key_check ->
  Import Report (`assets/data/islamic_import_report.json`) +
  Quarantine Report (`assets/data/islamic_quarantine.json`)

Deterministic ID Scheme (prevents orphaned user favorites across future DB updates):
  - quran_surahs.id  = surah_number (1..114)
  - quran_verses.id  = surah_number * 1000 + ayah_number
  - quran_tafsir.id  = tafsir_source_id * 1_000_000 + surah_number * 1000 + ayah_number
  - hadith.id        = book_id * 100_000 + numeric_hadith_number
  - islamic_sayings.id = explicit deterministic `id` (500_000+)
  - adhkar.id        = explicit deterministic `id` (600_000+)
"""

from __future__ import annotations

import argparse
import json
import re
import sqlite3
import sys
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path
from typing import Any

# Mirror of lib/core/utilities/search_normalizer.dart (normalizeArabic & normalizeQuranSearch)
ARABIC_DIACRITICS_RE = re.compile(r"[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]")
QURAN_SIGNS_RE = re.compile(r"[\u06DF-\u06E8]")
TATWEEL_RE = re.compile(r"\u0640")
ALEF_VARIANTS_RE = re.compile(r"[أإآٱ]")
PUNCTUATION_RE = re.compile(r"[^\w\s]", re.UNICODE)
WHITESPACE_RE = re.compile(r"\s+")

VALID_REVELATION_TYPES = {"meccan", "medinan", "disputed"}
VALID_WISDOM_ATTRIBUTION = {"verified", "attributed", "unverified"}


def normalize_arabic(text: str) -> str:
    """Normalizes Arabic text for derived search columns ONLY.
    Preserves Ta Marbuta (ة) distinct from Ha (ه)."""
    if not text or not text.strip():
        return ""
    res = ARABIC_DIACRITICS_RE.sub("", text)
    res = TATWEEL_RE.sub("", res)
    res = ALEF_VARIANTS_RE.sub("ا", res)
    res = res.replace("ى", "ي").replace("ؤ", "و").replace("ئ", "ي").replace("ء", "")
    res = res.lower()
    res = PUNCTUATION_RE.sub(" ", res).replace("_", " ")
    return WHITESPACE_RE.sub(" ", res).strip()


def normalize_quran_search(text: str) -> str:
    """Normalizes Uthmani Quranic text strictly for search columns.
    NEVER mutates stored text_uthmani."""
    if not text or not text.strip():
        return ""
    cleaned = text.replace("\u0671", "ا").replace("\u0670", "")
    cleaned = QURAN_SIGNS_RE.sub("", cleaned)
    return normalize_arabic(cleaned)


def init_islamic_schema(conn: sqlite3.Connection) -> None:
    """Creates Drift-compatible `islamic_library.db` schema (`schemaVersion = 1`) + `islamic_fts`."""
    conn.execute("PRAGMA foreign_keys = ON;")
    conn.executescript(
        """
        CREATE TABLE IF NOT EXISTS islamic_licenses (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            code TEXT NOT NULL UNIQUE,
            name TEXT NOT NULL,
            url TEXT NULL,
            allows_redistribution INTEGER NOT NULL DEFAULT 1 CHECK (allows_redistribution IN (0, 1)),
            requires_attribution INTEGER NOT NULL DEFAULT 1 CHECK (requires_attribution IN (0, 1)),
            notes TEXT NULL
        );

        CREATE TABLE IF NOT EXISTS islamic_sources (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            code TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            author_ar TEXT NULL,
            author_en TEXT NULL,
            source_url TEXT NULL,
            bibliographic_reference TEXT NULL,
            license_id INTEGER NOT NULL REFERENCES islamic_licenses (id),
            dataset_version TEXT NOT NULL DEFAULT '1.0',
            download_date TEXT NULL,
            verification_status TEXT NOT NULL DEFAULT 'verified'
        );

        CREATE TABLE IF NOT EXISTS quran_surahs (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            surah_number INTEGER NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            transliteration_en TEXT NOT NULL,
            ayah_count INTEGER NOT NULL,
            revelation_type TEXT NOT NULL,
            revelation_order INTEGER NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );
        CREATE INDEX IF NOT EXISTS idx_quran_surahs_revelation_type ON quran_surahs (revelation_type);

        CREATE TABLE IF NOT EXISTS quran_verses (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            surah_id INTEGER NOT NULL REFERENCES quran_surahs (id),
            ayah_number INTEGER NOT NULL,
            text_uthmani TEXT NOT NULL,
            text_imlaei TEXT NULL,
            search_text_ar TEXT NOT NULL DEFAULT '',
            juz_number INTEGER NULL,
            hizb_number INTEGER NULL,
            page_number INTEGER NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id),
            UNIQUE (surah_id, ayah_number)
        );
        CREATE INDEX IF NOT EXISTS idx_quran_verses_surah_id ON quran_verses (surah_id);
        CREATE INDEX IF NOT EXISTS idx_quran_verses_juz_number ON quran_verses (juz_number);
        CREATE INDEX IF NOT EXISTS idx_quran_verses_page_number ON quran_verses (page_number);

        CREATE TABLE IF NOT EXISTS tafsir_sources (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            scholar_ar TEXT NOT NULL,
            scholar_en TEXT NOT NULL,
            book_title_ar TEXT NOT NULL,
            is_summary INTEGER NOT NULL DEFAULT 0 CHECK (is_summary IN (0, 1)),
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );

        CREATE TABLE IF NOT EXISTS quran_tafsir (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            tafsir_source_id INTEGER NOT NULL REFERENCES tafsir_sources (id),
            surah_id INTEGER NOT NULL REFERENCES quran_surahs (id),
            ayah_number INTEGER NOT NULL,
            tafsir_text TEXT NOT NULL,
            volume TEXT NULL,
            page_number TEXT NULL,
            search_text_ar TEXT NOT NULL DEFAULT '',
            UNIQUE (tafsir_source_id, surah_id, ayah_number)
        );
        CREATE INDEX IF NOT EXISTS idx_quran_tafsir_surah_ayah ON quran_tafsir (surah_id, ayah_number);
        CREATE INDEX IF NOT EXISTS idx_quran_tafsir_source_id ON quran_tafsir (tafsir_source_id);

        CREATE TABLE IF NOT EXISTS hadith_books (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            author_ar TEXT NOT NULL,
            author_en TEXT NOT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );

        CREATE TABLE IF NOT EXISTS hadith (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            book_id INTEGER NOT NULL REFERENCES hadith_books (id),
            hadith_number TEXT NOT NULL,
            chapter_ar TEXT NULL,
            chapter_en TEXT NULL,
            narrator_ar TEXT NULL,
            narrator_en TEXT NULL,
            hadith_text_ar TEXT NOT NULL,
            takhrij_ar TEXT NULL,
            search_text_ar TEXT NOT NULL DEFAULT '',
            UNIQUE (book_id, hadith_number)
        );
        CREATE INDEX IF NOT EXISTS idx_hadith_book_id ON hadith (book_id);

        CREATE TABLE IF NOT EXISTS hadith_gradings (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            hadith_id INTEGER NOT NULL REFERENCES hadith (id) ON DELETE CASCADE,
            grade_ar TEXT NOT NULL,
            grade_en TEXT NULL,
            graded_by_ar TEXT NOT NULL,
            graded_by_en TEXT NULL,
            grading_source_ref TEXT NULL,
            is_verified INTEGER NOT NULL DEFAULT 1 CHECK (is_verified IN (0, 1))
        );
        CREATE INDEX IF NOT EXISTS idx_hadith_gradings_hadith_id ON hadith_gradings (hadith_id);

        CREATE TABLE IF NOT EXISTS hadith_explanations (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            hadith_id INTEGER NOT NULL REFERENCES hadith (id) ON DELETE CASCADE,
            explanation_text_ar TEXT NOT NULL,
            scholar_ar TEXT NOT NULL,
            book_title_ar TEXT NOT NULL,
            volume_page TEXT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );
        CREATE INDEX IF NOT EXISTS idx_hadith_explanations_hadith_id ON hadith_explanations (hadith_id);

        CREATE TABLE IF NOT EXISTS islamic_wisdom_categories (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE IF NOT EXISTS islamic_sayings (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            category_id INTEGER NOT NULL REFERENCES islamic_wisdom_categories (id),
            saying_text_ar TEXT NOT NULL,
            speaker_ar TEXT NULL,
            speaker_en TEXT NULL,
            book_title_ar TEXT NULL,
            volume_page TEXT NULL,
            attribution_status TEXT NOT NULL DEFAULT 'verified',
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id),
            search_text_ar TEXT NOT NULL DEFAULT ''
        );
        CREATE INDEX IF NOT EXISTS idx_islamic_sayings_category_id ON islamic_sayings (category_id);
        CREATE INDEX IF NOT EXISTS idx_islamic_sayings_attribution_status ON islamic_sayings (attribution_status);

        CREATE TABLE IF NOT EXISTS adhkar_categories (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE IF NOT EXISTS adhkar (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            category_id INTEGER NOT NULL REFERENCES adhkar_categories (id),
            text_ar TEXT NOT NULL,
            source_ar TEXT NOT NULL,
            takhrij_ar TEXT NULL,
            hadith_grade_ar TEXT NULL,
            repeat_count INTEGER NULL,
            occasion_ar TEXT NULL,
            brief_note_ar TEXT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id),
            search_text_ar TEXT NOT NULL DEFAULT ''
        );
        CREATE INDEX IF NOT EXISTS idx_adhkar_category_id ON adhkar (category_id);

        CREATE VIRTUAL TABLE IF NOT EXISTS islamic_fts USING fts5(
            content_type UNINDEXED,
            content_id UNINDEXED,
            category_or_surah_id UNINDEXED,
            source_id UNINDEXED,
            search_text_ar,
            meta_search_ar,
            tokenize = 'unicode61 remove_diacritics 0'
        );

        CREATE TABLE IF NOT EXISTS islamic_topics (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE IF NOT EXISTS thematic_links (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            topic_id INTEGER NOT NULL REFERENCES islamic_topics (id),
            verse_id INTEGER NOT NULL REFERENCES quran_verses (id),
            target_type TEXT NOT NULL,
            target_id INTEGER NOT NULL,
            relation_reason_ar TEXT NOT NULL,
            relation_reason_en TEXT NOT NULL,
            review_status TEXT NOT NULL DEFAULT 'verified',
            UNIQUE (verse_id, target_type, target_id)
        );
        CREATE INDEX IF NOT EXISTS idx_thematic_links_verse_id ON thematic_links (verse_id);
        CREATE INDEX IF NOT EXISTS idx_thematic_links_topic_id ON thematic_links (topic_id);
        CREATE INDEX IF NOT EXISTS idx_thematic_links_target ON thematic_links (target_type, target_id);

        PRAGMA user_version = 2;
        """
    )


def index_fts(
    cur: sqlite3.Cursor,
    content_type: str,
    content_id: int,
    cat_or_surah_id: int,
    source_id: int,
    search_text_ar: str,
    meta_search_ar: str,
) -> None:
    cur.execute(
        "DELETE FROM islamic_fts WHERE content_type = ? AND content_id = ?",
        (content_type, content_id),
    )
    cur.execute(
        """
        INSERT INTO islamic_fts (
            content_type, content_id, category_or_surah_id, source_id,
            search_text_ar, meta_search_ar
        ) VALUES (?, ?, ?, ?, ?, ?)
        """,
        (content_type, content_id, cat_or_surah_id, source_id, search_text_ar, meta_search_ar),
    )


def run_pipeline(
    input_path: Path,
    output_path: Path,
    report_path: Path,
    quarantine_path: Path,
    tanzil_xml_path: Path | None = None,
    rebuild: bool = True,
) -> dict[str, Any]:
    with input_path.open("r", encoding="utf-8") as f:
        data = json.load(f)

    output_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.parent.mkdir(parents=True, exist_ok=True)
    quarantine_path.parent.mkdir(parents=True, exist_ok=True)

    if rebuild and output_path.exists():
        output_path.unlink()

    conn = sqlite3.connect(str(output_path))
    quarantined: list[dict[str, Any]] = []
    stats: Counter[str] = Counter()

    try:
        init_islamic_schema(conn)
        cur = conn.cursor()

        # 1. Licenses
        lic_id_by_code: dict[str, int] = {}
        lic_redist_by_code: dict[str, bool] = {}
        for lic in data.get("licenses", []):
            code = str(lic.get("code", "")).strip()
            name = str(lic.get("name", "")).strip()
            if not code or not name:
                continue
            allows = 1 if lic.get("allows_redistribution", False) else 0
            req_attr = 1 if lic.get("requires_attribution", True) else 0
            cur.execute("SELECT id, allows_redistribution FROM islamic_licenses WHERE code = ?", (code,))
            row = cur.fetchone()
            if row:
                lic_id_by_code[code] = row[0]
                lic_redist_by_code[code] = bool(row[1])
            else:
                cur.execute(
                    """
                    INSERT INTO islamic_licenses (code, name, url, allows_redistribution, requires_attribution, notes)
                    VALUES (?, ?, ?, ?, ?, ?)
                    """,
                    (code, name, lic.get("url"), allows, req_attr, lic.get("notes")),
                )
                lic_id_by_code[code] = cur.lastrowid
                lic_redist_by_code[code] = bool(allows)

        # 2. Sources (reject non-redistributable sources!)
        src_id_by_code: dict[str, int] = {}
        for src in data.get("sources", []):
            code = str(src.get("code", "")).strip()
            lic_code = str(src.get("license_code", "")).strip()
            if not code or lic_code not in lic_id_by_code:
                continue
            if not lic_redist_by_code.get(lic_code, False):
                quarantined.append({
                    "section": "sources",
                    "code": code,
                    "reason": f"License '{lic_code}' does not allow redistribution.",
                })
                continue
            cur.execute("SELECT id FROM islamic_sources WHERE code = ?", (code,))
            row = cur.fetchone()
            if row:
                src_id_by_code[code] = row[0]
            else:
                cur.execute(
                    """
                    INSERT INTO islamic_sources (
                        code, name_ar, name_en, author_ar, author_en,
                        source_url, bibliographic_reference, license_id,
                        dataset_version, download_date, verification_status
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                    """,
                    (
                        code,
                        src["name_ar"],
                        src["name_en"],
                        src.get("author_ar"),
                        src.get("author_en"),
                        src.get("source_url"),
                        src.get("bibliographic_reference"),
                        lic_id_by_code[lic_code],
                        src.get("dataset_version", "1.0"),
                        src.get("download_date"),
                        src.get("verification_status", "verified"),
                    ),
                )
                src_id_by_code[code] = cur.lastrowid

        # 3. Quran Surahs (deterministic id = surah_number 1..114)
        surah_name_by_num: dict[int, str] = {}
        for s in data.get("quran_surahs", []):
            num = int(s["surah_number"])
            rev = str(s.get("revelation_type", "")).strip()
            src_id = src_id_by_code.get(s.get("source_code", ""))
            if rev not in VALID_REVELATION_TYPES or src_id is None:
                quarantined.append({"section": "quran_surahs", "surah_number": num, "reason": "Invalid revelation_type or source."})
                continue
            cur.execute(
                """
                INSERT OR IGNORE INTO quran_surahs (
                    id, surah_number, name_ar, name_en, transliteration_en,
                    ayah_count, revelation_type, revelation_order, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    num, num, s["name_ar"], s["name_en"], s["transliteration_en"],
                    int(s["ayah_count"]), rev, s.get("revelation_order"), src_id,
                ),
            )
            surah_name_by_num[num] = s["name_ar"]
            if cur.rowcount > 0:
                stats["surahs_accepted"] += 1
            else:
                stats["surahs_duplicates"] += 1

        # 4. Quran Verses (deterministic id = surah * 1000 + ayah)
        verse_records = list(data.get("quran_verses", []))
        if tanzil_xml_path and tanzil_xml_path.exists():
            tree = ET.parse(str(tanzil_xml_path))
            root = tree.getroot()
            tanzil_src_code = "quran_tanzil_uthmani"
            for sura_el in root.findall("sura"):
                s_num = int(sura_el.attrib["index"])
                for aya_el in sura_el.findall("aya"):
                    a_num = int(aya_el.attrib["index"])
                    text_u = aya_el.attrib["text"]
                    verse_records.append({
                        "surah_number": s_num,
                        "ayah_number": a_num,
                        "text_uthmani": text_u,
                        "source_code": tanzil_src_code,
                    })

        for v in verse_records:
            stats["verses_input"] += 1
            s_num = int(v.get("surah_number", 0))
            a_num = int(v.get("ayah_number", 0))
            text_u = str(v.get("text_uthmani") or "").strip()
            src_id = src_id_by_code.get(v.get("source_code", ""))
            if s_num not in surah_name_by_num or a_num <= 0 or not text_u or src_id is None:
                quarantined.append({
                    "section": "quran_verses",
                    "ref": f"{s_num}:{a_num}",
                    "reason": "Missing surah, ayah number, text_uthmani, or licensed source.",
                })
                stats["verses_rejected"] += 1
                continue

            det_id = s_num * 1000 + a_num
            search_ar = normalize_quran_search(text_u)
            cur.execute(
                """
                INSERT OR IGNORE INTO quran_verses (
                    id, surah_id, ayah_number, text_uthmani, text_imlaei,
                    search_text_ar, juz_number, hizb_number, page_number, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    det_id, s_num, a_num, text_u, v.get("text_imlaei"),
                    search_ar, v.get("juz_number"), v.get("hizb_number"),
                    v.get("page_number"), src_id,
                ),
            )
            if cur.rowcount > 0:
                index_fts(cur, "quran", det_id, s_num, src_id, search_ar, normalize_arabic(surah_name_by_num[s_num]))
                stats["verses_accepted"] += 1
            else:
                stats["verses_duplicates"] += 1

        # 5. Tafsir Sources & Quran Tafsir
        tafsir_src_id_by_slug: dict[str, int] = {}
        tafsir_meta_by_id: dict[int, tuple[str, int]] = {}
        for ts in data.get("tafsir_sources", []):
            slug = str(ts["slug"]).strip()
            src_id = src_id_by_code.get(ts.get("source_code", ""))
            if not slug or src_id is None:
                continue
            ts_id = int(ts["id"])
            cur.execute(
                """
                INSERT OR IGNORE INTO tafsir_sources (
                    id, slug, name_ar, name_en, scholar_ar, scholar_en,
                    book_title_ar, is_summary, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    ts_id, slug, ts["name_ar"], ts["name_en"], ts["scholar_ar"],
                    ts["scholar_en"], ts["book_title_ar"],
                    1 if ts.get("is_summary", False) else 0, src_id,
                ),
            )
            tafsir_src_id_by_slug[slug] = ts_id
            tafsir_meta_by_id[ts_id] = (f"{ts['name_ar']} {ts['scholar_ar']}", src_id)

        for tf in data.get("quran_tafsir", []):
            stats["tafsir_input"] += 1
            ts_id = tafsir_src_id_by_slug.get(tf.get("tafsir_source_slug", ""))
            s_num = int(tf.get("surah_number", 0))
            a_num = int(tf.get("ayah_number", 0))
            text_t = str(tf.get("tafsir_text") or "").strip()
            if ts_id is None or s_num not in surah_name_by_num or a_num <= 0 or not text_t:
                quarantined.append({
                    "section": "quran_tafsir",
                    "ref": f"{s_num}:{a_num}",
                    "reason": "Missing tafsir source, surah/ayah reference, or tafsir_text.",
                })
                stats["tafsir_rejected"] += 1
                continue

            det_id = ts_id * 1_000_000 + s_num * 1000 + a_num
            search_ar = normalize_arabic(text_t)
            cur.execute(
                """
                INSERT OR IGNORE INTO quran_tafsir (
                    id, tafsir_source_id, surah_id, ayah_number,
                    tafsir_text, volume, page_number, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (det_id, ts_id, s_num, a_num, text_t, tf.get("volume"), tf.get("page_number"), search_ar),
            )
            if cur.rowcount > 0:
                meta_label, src_id = tafsir_meta_by_id[ts_id]
                index_fts(
                    cur, "tafsir", det_id, s_num, src_id, search_ar,
                    normalize_arabic(f"{surah_name_by_num[s_num]} {meta_label}"),
                )
                stats["tafsir_accepted"] += 1
            else:
                stats["tafsir_duplicates"] += 1

        # 6. Hadith Books, Hadiths & Gradings
        book_id_by_slug: dict[str, int] = {}
        book_meta_by_id: dict[int, tuple[str, int]] = {}
        for bk in data.get("hadith_books", []):
            slug = str(bk["slug"]).strip()
            src_id = src_id_by_code.get(bk.get("source_code", ""))
            if not slug or src_id is None:
                continue
            bid = int(bk["id"])
            cur.execute(
                """
                INSERT OR IGNORE INTO hadith_books (
                    id, slug, name_ar, name_en, author_ar, author_en, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (bid, slug, bk["name_ar"], bk["name_en"], bk["author_ar"], bk["author_en"], src_id),
            )
            book_id_by_slug[slug] = bid
            book_meta_by_id[bid] = (bk["name_ar"], src_id)

        for hd in data.get("hadiths", []):
            stats["hadith_input"] += 1
            bid = book_id_by_slug.get(hd.get("book_slug", ""))
            h_num = str(hd.get("hadith_number") or "").strip()
            text_h = str(hd.get("hadith_text_ar") or "").strip()
            if bid is None or not h_num or not text_h:
                quarantined.append({
                    "section": "hadith",
                    "ref": f"{hd.get('book_slug')}:{h_num}",
                    "reason": "Missing book, hadith_number, or hadith_text_ar.",
                })
                stats["hadith_rejected"] += 1
                continue

            # Validate gradings before insert: every grading MUST specify graded_by_ar
            gradings = hd.get("gradings", [])
            bad_grading = any(
                not str(g.get("grade_ar") or "").strip() or not str(g.get("graded_by_ar") or "").strip()
                for g in gradings
            )
            if bad_grading:
                quarantined.append({
                    "section": "hadith",
                    "ref": f"{hd.get('book_slug')}:{h_num}",
                    "reason": "Hadith grading missing mandatory grade_ar or graded_by_ar authority.",
                })
                stats["hadith_rejected"] += 1
                continue

            numeric_part = int(re.sub(r"\D", "", h_num) or "0")
            det_id = bid * 100_000 + numeric_part
            search_ar = normalize_arabic(text_h)
            cur.execute(
                """
                INSERT OR IGNORE INTO hadith (
                    id, book_id, hadith_number, chapter_ar, chapter_en,
                    narrator_ar, narrator_en, hadith_text_ar, takhrij_ar, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    det_id, bid, h_num, hd.get("chapter_ar"), hd.get("chapter_en"),
                    hd.get("narrator_ar"), hd.get("narrator_en"), text_h,
                    hd.get("takhrij_ar"), search_ar,
                ),
            )
            if cur.rowcount > 0:
                for g in gradings:
                    cur.execute(
                        """
                        INSERT INTO hadith_gradings (
                            hadith_id, grade_ar, grade_en, graded_by_ar,
                            graded_by_en, grading_source_ref, is_verified
                        ) VALUES (?, ?, ?, ?, ?, ?, ?)
                        """,
                        (
                            det_id, g["grade_ar"], g.get("grade_en"),
                            g["graded_by_ar"], g.get("graded_by_en"),
                            g.get("grading_source_ref"),
                            1 if g.get("is_verified", True) else 0,
                        ),
                    )
                book_name, src_id = book_meta_by_id[bid]
                meta = f"{book_name} {hd.get('narrator_ar') or ''} {hd.get('chapter_ar') or ''}"
                index_fts(cur, "hadith", det_id, bid, src_id, search_ar, normalize_arabic(meta))
                stats["hadith_accepted"] += 1
            else:
                stats["hadith_duplicates"] += 1

        # 7. Islamic Wisdom Categories & Sayings
        wcat_id_by_slug: dict[str, int] = {}
        wcat_name_by_id: dict[int, str] = {}
        for wc in data.get("islamic_wisdom_categories", []):
            cid = int(wc["id"])
            slug = str(wc["slug"]).strip()
            cur.execute(
                """
                INSERT OR IGNORE INTO islamic_wisdom_categories (id, slug, name_ar, name_en, icon, sort_order)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                (cid, slug, wc["name_ar"], wc["name_en"], wc["icon"], int(wc.get("sort_order", cid))),
            )
            wcat_id_by_slug[slug] = cid
            wcat_name_by_id[cid] = wc["name_ar"]

        for ws in data.get("islamic_sayings", []):
            stats["wisdom_input"] += 1
            cid = wcat_id_by_slug.get(ws.get("category_slug", ""))
            src_id = src_id_by_code.get(ws.get("source_code", ""))
            text_w = str(ws.get("saying_text_ar") or "").strip()
            attr_st = str(ws.get("attribution_status") or "").strip()
            book_t = str(ws.get("book_title_ar") or "").strip()
            det_id = int(ws.get("id", 0))

            if cid is None or src_id is None or not text_w or attr_st not in VALID_WISDOM_ATTRIBUTION or det_id <= 0:
                quarantined.append({
                    "section": "islamic_sayings",
                    "preview": text_w[:48],
                    "reason": "Missing deterministic id, category, licensed source, text, or valid attribution_status.",
                })
                stats["wisdom_rejected"] += 1
                continue
            if attr_st == "verified" and (not book_t or not str(ws.get("speaker_ar") or "").strip()):
                quarantined.append({
                    "section": "islamic_sayings",
                    "preview": text_w[:48],
                    "reason": "Saying marked 'verified' must cite both speaker_ar and book_title_ar.",
                })
                stats["wisdom_rejected"] += 1
                continue

            search_ar = normalize_arabic(text_w)
            cur.execute(
                """
                INSERT OR IGNORE INTO islamic_sayings (
                    id, category_id, saying_text_ar, speaker_ar, speaker_en,
                    book_title_ar, volume_page, attribution_status, source_id, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    det_id, cid, text_w, ws.get("speaker_ar"), ws.get("speaker_en"),
                    book_t or None, ws.get("volume_page"), attr_st, src_id, search_ar,
                ),
            )
            if cur.rowcount > 0:
                meta = f"{ws.get('speaker_ar') or ''} {book_t} {wcat_name_by_id[cid]}"
                index_fts(cur, "wisdom", det_id, cid, src_id, search_ar, normalize_arabic(meta))
                stats["wisdom_accepted"] += 1
            else:
                stats["wisdom_duplicates"] += 1

        # 8. Adhkar Categories & Adhkar
        acat_id_by_slug: dict[str, int] = {}
        acat_name_by_id: dict[int, str] = {}
        for ac in data.get("adhkar_categories", []):
            cid = int(ac["id"])
            slug = str(ac["slug"]).strip()
            cur.execute(
                """
                INSERT OR IGNORE INTO adhkar_categories (id, slug, name_ar, name_en, icon, sort_order)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                (cid, slug, ac["name_ar"], ac["name_en"], ac["icon"], int(ac.get("sort_order", cid))),
            )
            acat_id_by_slug[slug] = cid
            acat_name_by_id[cid] = ac["name_ar"]

        for dh in data.get("adhkar", []):
            stats["adhkar_input"] += 1
            cid = acat_id_by_slug.get(dh.get("category_slug", ""))
            src_id = src_id_by_code.get(dh.get("source_code", ""))
            text_d = str(dh.get("text_ar") or "").strip()
            src_ar = str(dh.get("source_ar") or "").strip()
            det_id = int(dh.get("id", 0))
            rep = dh.get("repeat_count")
            if rep is not None and int(rep) <= 0:
                rep = None

            if cid is None or src_id is None or not text_d or not src_ar or det_id <= 0:
                quarantined.append({
                    "section": "adhkar",
                    "preview": text_d[:48],
                    "reason": "Missing deterministic id, category, licensed source, text_ar, or source_ar.",
                })
                stats["adhkar_rejected"] += 1
                continue

            search_ar = normalize_quran_search(text_d)
            cur.execute(
                """
                INSERT OR IGNORE INTO adhkar (
                    id, category_id, text_ar, source_ar, takhrij_ar, hadith_grade_ar,
                    repeat_count, occasion_ar, brief_note_ar, source_id, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    det_id, cid, text_d, src_ar, dh.get("takhrij_ar"),
                    dh.get("hadith_grade_ar"), rep, dh.get("occasion_ar"),
                    dh.get("brief_note_ar"), src_id, search_ar,
                ),
            )
            if cur.rowcount > 0:
                meta = f"{acat_name_by_id[cid]} {src_ar} {dh.get('occasion_ar') or ''}"
                index_fts(cur, "dhikr", det_id, cid, src_id, search_ar, normalize_arabic(meta))
                stats["adhkar_accepted"] += 1
            else:
                stats["adhkar_duplicates"] += 1

        # 9. Islamic Topics & Editorially Verified Thematic Links
        topic_id_by_slug: dict[str, int] = {}
        for tp in data.get("islamic_topics", []):
            tid = int(tp["id"])
            slug = str(tp["slug"]).strip()
            cur.execute(
                """
                INSERT OR IGNORE INTO islamic_topics (id, slug, name_ar, name_en, icon, sort_order)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                (tid, slug, tp["name_ar"], tp["name_en"], tp["icon"], int(tp.get("sort_order", tid))),
            )
            topic_id_by_slug[slug] = tid

        valid_target_types = {"wisdom", "hadith", "quran", "quote"}
        for lk in data.get("thematic_links", []):
            stats["thematic_links_input"] += 1
            tid = topic_id_by_slug.get(str(lk.get("topic_slug", "")).strip())
            v_id = int(lk.get("verse_id", 0))
            t_type = str(lk.get("target_type", "")).strip()
            t_id = int(lk.get("target_id", 0))
            reason_ar = str(lk.get("relation_reason_ar") or "").strip()
            reason_en = str(lk.get("relation_reason_en") or "").strip()
            rev_status = str(lk.get("review_status") or "").strip()
            det_id = int(lk.get("id", 0))

            if (
                det_id <= 0
                or tid is None
                or v_id <= 0
                or t_type not in valid_target_types
                or t_id <= 0
                or not reason_ar
                or not reason_en
                or rev_status != "verified"
            ):
                quarantined.append({
                    "section": "thematic_links",
                    "ref": f"verse:{v_id}->{t_type}:{t_id}",
                    "reason": "Thematic link must be review_status='verified' with non-empty Arabic & English reasons and valid topic/target.",
                })
                stats["thematic_links_rejected"] += 1
                continue

            # Ensure verse exists and (for internal Islamic targets) target row exists
            if cur.execute("SELECT 1 FROM quran_verses WHERE id = ?", (v_id,)).fetchone() is None:
                quarantined.append({
                    "section": "thematic_links",
                    "ref": f"verse:{v_id}->{t_type}:{t_id}",
                    "reason": f"Referenced verse_id={v_id} does not exist in quran_verses.",
                })
                stats["thematic_links_rejected"] += 1
                continue

            target_table = {"wisdom": "islamic_sayings", "hadith": "hadith", "quran": "quran_verses"}.get(t_type)
            if target_table and cur.execute(f"SELECT 1 FROM {target_table} WHERE id = ?", (t_id,)).fetchone() is None:
                quarantined.append({
                    "section": "thematic_links",
                    "ref": f"verse:{v_id}->{t_type}:{t_id}",
                    "reason": f"Referenced {target_table}.id={t_id} does not exist.",
                })
                stats["thematic_links_rejected"] += 1
                continue

            cur.execute(
                """
                INSERT OR IGNORE INTO thematic_links (
                    id, topic_id, verse_id, target_type, target_id,
                    relation_reason_ar, relation_reason_en, review_status
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (det_id, tid, v_id, t_type, t_id, reason_ar, reason_en, rev_status),
            )
            if cur.rowcount > 0:
                stats["thematic_links_accepted"] += 1
            else:
                stats["thematic_links_duplicates"] += 1

        conn.commit()

        # Database Integrity & FK Verification
        integrity_res = cur.execute("PRAGMA integrity_check").fetchall()
        fk_res = cur.execute("PRAGMA foreign_key_check").fetchall()

        db_totals = {}
        for tbl in [
            "islamic_licenses", "islamic_sources", "quran_surahs", "quran_verses",
            "tafsir_sources", "quran_tafsir", "hadith_books", "hadith",
            "hadith_gradings", "islamic_wisdom_categories", "islamic_sayings",
            "adhkar_categories", "adhkar", "islamic_topics", "thematic_links",
            "islamic_fts",
        ]:
            db_totals[tbl] = cur.execute(f"SELECT COUNT(*) FROM {tbl}").fetchone()[0]

        report = {
            "pipeline_version": "1.0.0",
            "input_file": str(input_path.as_posix()),
            "tanzil_xml": str(tanzil_xml_path.as_posix()) if tanzil_xml_path else None,
            "output_db": str(output_path.as_posix()),
            "integrity_check": [r[0] for r in integrity_res],
            "foreign_key_violations": len(fk_res),
            "stats": dict(sorted(stats.items())),
            "database_totals": db_totals,
            "quarantined_count": len(quarantined),
        }

        with report_path.open("w", encoding="utf-8") as rf:
            json.dump(report, rf, ensure_ascii=False, indent=2)

        with quarantine_path.open("w", encoding="utf-8") as qf:
            json.dump(
                {
                    "quarantined_count": len(quarantined),
                    "items": quarantined,
                },
                qf,
                ensure_ascii=False,
                indent=2,
            )

        return report
    finally:
        conn.close()


def main() -> int:
    parser = argparse.ArgumentParser(description="Build Quotely Islamic Library SQLite DB.")
    parser.add_argument("--input", default="assets/data/islamic_seed.json")
    parser.add_argument("--output", default="assets/db/islamic_library.db")
    parser.add_argument("--report", default="assets/data/islamic_import_report.json")
    parser.add_argument("--quarantine", default="assets/data/islamic_quarantine.json")
    parser.add_argument("--tanzil-xml", default=None, help="Optional official Tanzil quran-uthmani.xml path.")
    parser.add_argument("--append", action="store_true", help="Idempotent append without recreating DB.")
    args = parser.parse_args()

    tanzil = Path(args.tanzil_xml) if args.tanzil_xml else None
    report = run_pipeline(
        input_path=Path(args.input),
        output_path=Path(args.output),
        report_path=Path(args.report),
        quarantine_path=Path(args.quarantine),
        tanzil_xml_path=tanzil,
        rebuild=not args.append,
    )
    print(
        f"Islamic Pipeline Complete: totals={report['database_totals']}, "
        f"quarantined={report['quarantined_count']}, "
        f"integrity={report['integrity_check']}, fk_errors={report['foreign_key_violations']}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
