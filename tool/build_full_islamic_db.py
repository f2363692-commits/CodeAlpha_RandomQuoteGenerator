#!/usr/bin/env python3
"""
Quotely Production Islamic Library Ingestion Pipeline (v3 — Full Bilingual Corpus)

Ingests real, verified, redistribution-permitted datasets from `assets/raw_sources/`:
  - Tanzil.net `quran-uthmani.xml` (CC BY 3.0) -> 6,236 verbatim Uthmani verses
  - QuranEnc.com `arabic_moyassar` -> 6,236 full Arabic Al-Muyassar Tafsir entries
  - QuranEnc.com `arabic_mokhtasar` -> 6,236 full Arabic Al-Mukhtasar Tafsir entries
  - QuranEnc.com `english_rwwad` -> 6,236 full English Quran translations (Rowwad Center)
  - QuranEnc.com `english_saheeh` -> 6,236 full English Quran translations (Noor/Saheeh)
  - HadeethEnc.com `hadeethenc_bilingual.json` -> Bilingual AR+EN graded & explained Hadiths
    + authentic Prophetic Adhkar/Duas with English translations
  - Base verified seed (`assets/data/islamic_seed.json`) -> 114 Surahs, 6 Books, 20 Sahihain
    Hadiths, 15 classical Wisdom sayings, 24 primary-source Adhkar, 12 Topics, 15 Thematic Links

Outputs:
  - `assets/db/islamic_library.db` (uncompressed SQLite for local verification & tests)
  - `assets/db/islamic_library.db.gz` (compressed SQLite bundled in Flutter APK)
  - `assets/data/islamic_import_report.json` (full record counts, SHA-256, integrity checks)
  - `assets/data/islamic_quarantine.json` (any rejected/unverified records)
"""

from __future__ import annotations

import gzip
import hashlib
import json
import re
import shutil
import sqlite3
import sys
import xml.etree.ElementTree as ET
from collections import Counter
from pathlib import Path
from typing import Any

from build_islamic_db import (
    normalize_arabic,
    normalize_quran_search,
)

RAW_DIR = Path("assets/raw_sources")
SEED_JSON = Path("assets/data/islamic_seed.json")
OUT_DB = Path("assets/db/islamic_library.db")
OUT_DB_GZ = Path("assets/db/islamic_library.db.gz")
REPORT_JSON = Path("assets/data/islamic_import_report.json")
QUARANTINE_JSON = Path("assets/data/islamic_quarantine.json")


def normalize_english(text: str) -> str:
    if not text or not text.strip():
        return ""
    res = re.sub(r"[^a-zA-Z0-9\s]", " ", text.lower())
    return re.sub(r"\s+", " ", res).strip()


def init_v3_schema(conn: sqlite3.Connection) -> None:
    conn.execute("PRAGMA foreign_keys = ON;")
    conn.execute("PRAGMA synchronous = OFF;")
    conn.execute("PRAGMA journal_mode = MEMORY;")
    conn.executescript(
        """
        CREATE TABLE islamic_licenses (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            code TEXT NOT NULL UNIQUE,
            name TEXT NOT NULL,
            url TEXT NULL,
            allows_redistribution INTEGER NOT NULL DEFAULT 1 CHECK (allows_redistribution IN (0, 1)),
            requires_attribution INTEGER NOT NULL DEFAULT 1 CHECK (requires_attribution IN (0, 1)),
            notes TEXT NULL
        );

        CREATE TABLE islamic_sources (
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

        CREATE TABLE quran_surahs (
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
        CREATE INDEX idx_quran_surahs_revelation_type ON quran_surahs (revelation_type);

        CREATE TABLE quran_verses (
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
        CREATE INDEX idx_quran_verses_surah_id ON quran_verses (surah_id);
        CREATE INDEX idx_quran_verses_juz_number ON quran_verses (juz_number);
        CREATE INDEX idx_quran_verses_page_number ON quran_verses (page_number);

        CREATE TABLE quran_translation_sources (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            translator_ar TEXT NOT NULL,
            translator_en TEXT NOT NULL,
            language_code TEXT NOT NULL DEFAULT 'en',
            version TEXT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );

        CREATE TABLE quran_translations (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            translation_source_id INTEGER NOT NULL REFERENCES quran_translation_sources (id),
            surah_id INTEGER NOT NULL REFERENCES quran_surahs (id),
            ayah_number INTEGER NOT NULL,
            translation_text TEXT NOT NULL,
            footnotes TEXT NULL,
            search_text_en TEXT NOT NULL DEFAULT '',
            UNIQUE (translation_source_id, surah_id, ayah_number)
        );
        CREATE INDEX idx_quran_translations_surah_ayah ON quran_translations (surah_id, ayah_number);

        CREATE TABLE tafsir_sources (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            scholar_ar TEXT NOT NULL,
            scholar_en TEXT NOT NULL,
            book_title_ar TEXT NOT NULL,
            is_summary INTEGER NOT NULL DEFAULT 0 CHECK (is_summary IN (0, 1)),
            version TEXT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );

        CREATE TABLE quran_tafsir (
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
        CREATE INDEX idx_quran_tafsir_surah_ayah ON quran_tafsir (surah_id, ayah_number);
        CREATE INDEX idx_quran_tafsir_source_id ON quran_tafsir (tafsir_source_id);

        CREATE TABLE hadith_books (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            author_ar TEXT NOT NULL,
            author_en TEXT NOT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );

        CREATE TABLE hadith (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            book_id INTEGER NOT NULL REFERENCES hadith_books (id),
            hadith_number TEXT NOT NULL,
            chapter_ar TEXT NULL,
            chapter_en TEXT NULL,
            narrator_ar TEXT NULL,
            narrator_en TEXT NULL,
            hadith_text_ar TEXT NOT NULL,
            hadith_text_en TEXT NULL,
            title_ar TEXT NULL,
            title_en TEXT NULL,
            explanation_ar TEXT NULL,
            explanation_en TEXT NULL,
            reference_ar TEXT NULL,
            takhrij_ar TEXT NULL,
            translation_status TEXT NOT NULL DEFAULT 'untranslated',
            search_text_ar TEXT NOT NULL DEFAULT '',
            search_text_en TEXT NOT NULL DEFAULT '',
            UNIQUE (book_id, hadith_number)
        );
        CREATE INDEX idx_hadith_book_id ON hadith (book_id);

        CREATE TABLE hadith_gradings (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            hadith_id INTEGER NOT NULL REFERENCES hadith (id) ON DELETE CASCADE,
            grade_ar TEXT NOT NULL,
            grade_en TEXT NULL,
            graded_by_ar TEXT NOT NULL,
            graded_by_en TEXT NULL,
            grading_source_ref TEXT NULL,
            is_verified INTEGER NOT NULL DEFAULT 1 CHECK (is_verified IN (0, 1))
        );
        CREATE INDEX idx_hadith_gradings_hadith_id ON hadith_gradings (hadith_id);

        CREATE TABLE hadith_explanations (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            hadith_id INTEGER NOT NULL REFERENCES hadith (id) ON DELETE CASCADE,
            explanation_text_ar TEXT NOT NULL,
            scholar_ar TEXT NOT NULL,
            book_title_ar TEXT NOT NULL,
            volume_page TEXT NULL,
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id)
        );
        CREATE INDEX idx_hadith_explanations_hadith_id ON hadith_explanations (hadith_id);

        CREATE TABLE islamic_wisdom_categories (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE islamic_sayings (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            category_id INTEGER NOT NULL REFERENCES islamic_wisdom_categories (id),
            saying_text_ar TEXT NOT NULL,
            saying_text_en TEXT NULL,
            speaker_ar TEXT NULL,
            speaker_en TEXT NULL,
            book_title_ar TEXT NULL,
            volume_page TEXT NULL,
            attribution_status TEXT NOT NULL DEFAULT 'verified',
            translation_status TEXT NOT NULL DEFAULT 'untranslated',
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id),
            search_text_ar TEXT NOT NULL DEFAULT '',
            search_text_en TEXT NOT NULL DEFAULT ''
        );
        CREATE INDEX idx_islamic_sayings_category_id ON islamic_sayings (category_id);
        CREATE INDEX idx_islamic_sayings_attribution_status ON islamic_sayings (attribution_status);

        CREATE TABLE adhkar_categories (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE adhkar (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            category_id INTEGER NOT NULL REFERENCES adhkar_categories (id),
            text_ar TEXT NOT NULL,
            text_en TEXT NULL,
            source_ar TEXT NOT NULL,
            source_en TEXT NULL,
            takhrij_ar TEXT NULL,
            hadith_grade_ar TEXT NULL,
            repeat_count INTEGER NULL,
            occasion_ar TEXT NULL,
            brief_note_ar TEXT NULL,
            translation_status TEXT NOT NULL DEFAULT 'untranslated',
            source_id INTEGER NOT NULL REFERENCES islamic_sources (id),
            search_text_ar TEXT NOT NULL DEFAULT '',
            search_text_en TEXT NOT NULL DEFAULT ''
        );
        CREATE INDEX idx_adhkar_category_id ON adhkar (category_id);

        CREATE TABLE islamic_topics (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE thematic_links (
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
        CREATE INDEX idx_thematic_links_verse_id ON thematic_links (verse_id);
        CREATE INDEX idx_thematic_links_topic_id ON thematic_links (topic_id);
        CREATE INDEX idx_thematic_links_target ON thematic_links (target_type, target_id);

        CREATE VIRTUAL TABLE islamic_fts USING fts5(
            content_type UNINDEXED,
            content_id UNINDEXED,
            category_or_surah_id UNINDEXED,
            source_id UNINDEXED,
            search_text_ar,
            meta_search_ar,
            tokenize = 'unicode61 remove_diacritics 0'
        );

        PRAGMA user_version = 3;
        """
    )


def main() -> int:
    seed = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    tanzil_xml = RAW_DIR / "quran-uthmani.xml"
    if not tanzil_xml.exists():
        print("ERROR: Missing assets/raw_sources/quran-uthmani.xml — run tool/fetch_official_sources.py first.")
        return 1

    if OUT_DB.exists():
        OUT_DB.unlink()
    OUT_DB.parent.mkdir(parents=True, exist_ok=True)

    conn = sqlite3.connect(str(OUT_DB))
    cur = conn.cursor()
    stats: Counter[str] = Counter()
    quarantined: list[dict[str, Any]] = []

    try:
        init_v3_schema(conn)

        # 1. Licenses (Seed + Official QuranEnc & HadeethEnc licenses)
        licenses = list(seed.get("licenses", [])) + [
            {
                "code": "QURANENC_FREE",
                "name": "QuranEnc Free Offline Redistribution Terms (Verbatim + Attribution + Version)",
                "url": "https://quranenc.com/en/home#terms",
                "allows_redistribution": True,
                "requires_attribution": True,
                "notes": "Verbatim text only; must cite QuranEnc.com and dataset version; no inappropriate ads.",
            },
            {
                "code": "HADEETHENC_FREE",
                "name": "HadeethEnc Free Offline Redistribution Terms (Verbatim + Attribution + Version)",
                "url": "https://hadeethenc.com/en/home",
                "allows_redistribution": True,
                "requires_attribution": True,
                "notes": "Verbatim text only; must cite HadeethEnc.com and keep content free to end-users.",
            },
        ]
        lic_id_by_code: dict[str, int] = {}
        for lic in licenses:
            cur.execute(
                """
                INSERT OR IGNORE INTO islamic_licenses (code, name, url, allows_redistribution, requires_attribution, notes)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                (
                    lic["code"], lic["name"], lic.get("url"),
                    1 if lic.get("allows_redistribution", True) else 0,
                    1 if lic.get("requires_attribution", True) else 0,
                    lic.get("notes"),
                ),
            )
            lic_id_by_code[lic["code"]] = cur.execute(
                "SELECT id FROM islamic_licenses WHERE code = ?", (lic["code"],)
            ).fetchone()[0]

        # 2. Sources
        sources = list(seed.get("sources", [])) + [
            {
                "code": "quranenc_arabic_moyassar",
                "name_ar": "التفسير الميسر — موسوعة القرآن الكريم (QuranEnc)",
                "name_en": "Al-Tafsir al-Muyassar — QuranEnc.com",
                "author_ar": "نخبة من العلماء (مجمع الملك فهد)",
                "author_en": "King Fahd Glorious Quran Printing Complex",
                "source_url": "https://quranenc.com/en/browse/arabic_moyassar",
                "bibliographic_reference": "QuranEnc.com — arabic_moyassar",
                "license_code": "QURANENC_FREE",
                "dataset_version": "1.0",
                "verification_status": "verified",
            },
            {
                "code": "quranenc_arabic_mokhtasar",
                "name_ar": "المختصر في التفسير — موسوعة القرآن الكريم (QuranEnc)",
                "name_en": "Al-Mukhtasar fi Tafsir al-Quran — QuranEnc.com",
                "author_ar": "مركز تفسير للدراسات القرآنية",
                "author_en": "Tafsir Center for Quranic Studies",
                "source_url": "https://quranenc.com/en/browse/arabic_mokhtasar",
                "bibliographic_reference": "QuranEnc.com — arabic_mokhtasar",
                "license_code": "QURANENC_FREE",
                "dataset_version": "1.0",
                "verification_status": "verified",
            },
            {
                "code": "quranenc_english_rwwad",
                "name_ar": "ترجمة معاني القرآن الإنجليزية — مركز روّاد (QuranEnc)",
                "name_en": "English Quran Translation — Rowwad Translation Center (QuranEnc)",
                "author_ar": "مركز روّاد للترجمة",
                "author_en": "Rowwad Translation Center",
                "source_url": "https://quranenc.com/en/browse/english_rwwad",
                "bibliographic_reference": "QuranEnc.com — english_rwwad",
                "license_code": "QURANENC_FREE",
                "dataset_version": "1.0.22",
                "verification_status": "verified",
            },
            {
                "code": "quranenc_english_saheeh",
                "name_ar": "ترجمة معاني القرآن الإنجليزية — مركز نور (QuranEnc)",
                "name_en": "English Quran Translation — Noor International Center (QuranEnc)",
                "author_ar": "مركز نور إنترناشيونال",
                "author_en": "Noor International Center",
                "source_url": "https://quranenc.com/en/browse/english_saheeh",
                "bibliographic_reference": "QuranEnc.com — english_saheeh",
                "license_code": "QURANENC_FREE",
                "dataset_version": "1.1.2",
                "verification_status": "verified",
            },
            {
                "code": "hadeethenc_official",
                "name_ar": "موسوعة الأحاديث النبوية المترجمة (HadeethEnc.com)",
                "name_en": "Encyclopedia of Translated Prophetic Hadiths (HadeethEnc.com)",
                "author_ar": "لجنة علمية محكّمة — موسوعة الأحاديث النبوية",
                "author_en": "HadeethEnc Scholarly Committee",
                "source_url": "https://hadeethenc.com/en/home",
                "bibliographic_reference": "HadeethEnc.com Official Bilingual API v1",
                "license_code": "HADEETHENC_FREE",
                "dataset_version": "1.0",
                "verification_status": "verified",
            },
        ]
        src_id_by_code: dict[str, int] = {}
        for s in sources:
            cur.execute(
                """
                INSERT OR IGNORE INTO islamic_sources (
                    code, name_ar, name_en, author_ar, author_en, source_url,
                    bibliographic_reference, license_id, dataset_version, verification_status
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    s["code"], s["name_ar"], s["name_en"], s.get("author_ar"),
                    s.get("author_en"), s.get("source_url"),
                    s.get("bibliographic_reference"),
                    lic_id_by_code[s["license_code"]],
                    s.get("dataset_version", "1.0"),
                    s.get("verification_status", "verified"),
                ),
            )
            src_id_by_code[s["code"]] = cur.execute(
                "SELECT id FROM islamic_sources WHERE code = ?", (s["code"],)
            ).fetchone()[0]

        # 3. 114 Surahs
        surah_name_by_num: dict[int, str] = {}
        for s in seed["quran_surahs"]:
            num = int(s["surah_number"])
            cur.execute(
                """
                INSERT INTO quran_surahs (
                    id, surah_number, name_ar, name_en, transliteration_en,
                    ayah_count, revelation_type, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    num, num, s["name_ar"], s["name_en"], s["transliteration_en"],
                    int(s["ayah_count"]), s["revelation_type"],
                    src_id_by_code[s["source_code"]],
                ),
            )
            surah_name_by_num[num] = s["name_ar"]

        # 4. Full 6,236 Quranic Verses from Official Tanzil XML (CC BY 3.0)
        tree = ET.parse(tanzil_xml)
        root = tree.getroot()
        tanzil_src_id = src_id_by_code["quran_tanzil_uthmani"]
        fts_batch: list[tuple[Any, ...]] = []
        verse_batch: list[tuple[Any, ...]] = []

        for sura_el in root.findall("sura"):
            s_num = int(sura_el.attrib["index"])
            s_name = surah_name_by_num[s_num]
            for aya_el in sura_el.findall("aya"):
                a_num = int(aya_el.attrib["index"])
                text_u = aya_el.attrib["text"]
                det_id = s_num * 1000 + a_num
                s_ar = normalize_quran_search(text_u)
                verse_batch.append((det_id, s_num, a_num, text_u, s_ar, tanzil_src_id))
                fts_batch.append(("quran", det_id, s_num, tanzil_src_id, s_ar, normalize_arabic(s_name)))

        cur.executemany(
            """
            INSERT INTO quran_verses (id, surah_id, ayah_number, text_uthmani, search_text_ar, source_id)
            VALUES (?, ?, ?, ?, ?, ?)
            """,
            verse_batch,
        )
        stats["quran_verses_tanzil"] = len(verse_batch)
        assert len(verse_batch) == 6236, f"Expected 6236 Quran verses, got {len(verse_batch)}"

        # 5. Full English Quran Translations from QuranEnc (6,236 Ayat x 2 official editions)
        trans_packages = [
            (1, "english_rwwad", "ترجمة معاني القرآن — مركز روّاد", "English Translation — Rowwad Center", "مركز روّاد للترجمة", "Rowwad Translation Center", "quranenc_english_rwwad"),
            (2, "english_saheeh", "ترجمة معاني القرآن — مركز نور", "English Translation — Noor International", "مركز نور إنترناشيونال", "Noor International Center", "quranenc_english_saheeh"),
        ]
        for tid, slug, n_ar, n_en, tr_ar, tr_en, src_code in trans_packages:
            pkg_path = RAW_DIR / f"quranenc_{slug}.json"
            if not pkg_path.exists():
                continue
            pkg = json.loads(pkg_path.read_text(encoding="utf-8"))
            ver = str(pkg.get("version", "1.0"))
            src_id = src_id_by_code[src_code]
            cur.execute(
                """
                INSERT INTO quran_translation_sources (
                    id, slug, name_ar, name_en, translator_ar, translator_en, language_code, version, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, 'en', ?, ?)
                """,
                (tid, slug, n_ar, n_en, tr_ar, tr_en, ver, src_id),
            )
            t_batch = []
            for row in pkg.get("verses", []):
                s_num = int(row["sura"])
                a_num = int(row["aya"])
                txt = str(row.get("translation") or "").strip()
                if not txt:
                    continue
                det_id = tid * 1_000_000 + s_num * 1000 + a_num
                t_batch.append((det_id, tid, s_num, a_num, txt, row.get("footnotes") or None, normalize_english(txt)))
            cur.executemany(
                """
                INSERT OR IGNORE INTO quran_translations (
                    id, translation_source_id, surah_id, ayah_number, translation_text, footnotes, search_text_en
                ) VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                t_batch,
            )
            stats[f"quran_translation_{slug}"] = len(t_batch)

        # 6. Full Arabic Tafsirs from QuranEnc (Al-Muyassar 6,236 + Al-Mukhtasar 6,236) + Ibn Kathir Summaries
        tafsir_packages = [
            (1, "arabic_moyassar", "التفسير الميسر", "Al-Tafsir al-Muyassar", "نخبة من العلماء (مجمع الملك فهد)", "King Fahd Complex Scholars", "التفسير الميسر", 0, "quranenc_arabic_moyassar"),
            (2, "arabic_mokhtasar", "المختصر في التفسير", "Al-Mukhtasar fi al-Tafsir", "مركز تفسير للدراسات القرآنية", "Tafsir Center for Quranic Studies", "المختصر في تفسير القرآن الكريم", 0, "quranenc_arabic_mokhtasar"),
        ]
        for tf_id, slug, n_ar, n_en, sch_ar, sch_en, book_ar, is_sum, src_code in tafsir_packages:
            pkg_path = RAW_DIR / f"quranenc_{slug}.json"
            if not pkg_path.exists():
                continue
            pkg = json.loads(pkg_path.read_text(encoding="utf-8"))
            ver = str(pkg.get("version", "1.0"))
            src_id = src_id_by_code[src_code]
            cur.execute(
                """
                INSERT INTO tafsir_sources (
                    id, slug, name_ar, name_en, scholar_ar, scholar_en, book_title_ar, is_summary, version, source_id
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (tf_id, slug, n_ar, n_en, sch_ar, sch_en, book_ar, is_sum, ver, src_id),
            )
            tf_batch = []
            for row in pkg.get("verses", []):
                s_num = int(row["sura"])
                a_num = int(row["aya"])
                txt = str(row.get("translation") or "").strip()
                if not txt:
                    continue
                det_id = tf_id * 1_000_000 + s_num * 1000 + a_num
                s_ar = normalize_arabic(txt)
                tf_batch.append((det_id, tf_id, s_num, a_num, txt, s_ar))
                if tf_id == 1:
                    fts_batch.append(("tafsir", det_id, s_num, src_id, s_ar, normalize_arabic(f"{n_ar} {surah_name_by_num[s_num]}")))
            cur.executemany(
                """
                INSERT OR IGNORE INTO quran_tafsir (
                    id, tafsir_source_id, surah_id, ayah_number, tafsir_text, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?)
                """,
                tf_batch,
            )
            stats[f"tafsir_{slug}"] = len(tf_batch)

        # Also keep Ibn Kathir curated summaries (id=3) clearly marked is_summary=1
        ibn_src_id = src_id_by_code["tafsir_ibn_kathir_summary"]
        cur.execute(
            """
            INSERT INTO tafsir_sources (
                id, slug, name_ar, name_en, scholar_ar, scholar_en, book_title_ar, is_summary, version, source_id
            ) VALUES (3, 'ibn_kathir_summary', 'ملخص مستند إلى تفسير ابن كثير', 'Concise Summary of Tafsir Ibn Kathir',
                      'الإمام ابن كثير (ت 774 هـ)', 'Imam Ibn Kathir (d. 774 AH)',
                      'تفسير القرآن العظيم (ملخص ميسّر)', 1, '1.0', ?)
            """,
            (ibn_src_id,),
        )
        for tf in seed.get("quran_tafsir", []):
            s_num = int(tf["surah_number"])
            a_num = int(tf["ayah_number"])
            det_id = 3 * 1_000_000 + s_num * 1000 + a_num
            txt = tf["tafsir_text"]
            s_ar = normalize_arabic(txt)
            cur.execute(
                """
                INSERT OR IGNORE INTO quran_tafsir (
                    id, tafsir_source_id, surah_id, ayah_number, tafsir_text, volume, page_number, search_text_ar
                ) VALUES (?, 3, ?, ?, ?, ?, ?, ?)
                """,
                (det_id, s_num, a_num, txt, tf.get("volume"), tf.get("page_number"), s_ar),
            )
            stats["tafsir_ibn_kathir_summary"] += 1

        # 7. Hadith Books + Seed Sahihain + Full HadeethEnc Bilingual Corpus
        book_id_by_slug: dict[str, int] = {}
        for bk in seed["hadith_books"]:
            cur.execute(
                """
                INSERT INTO hadith_books (id, slug, name_ar, name_en, author_ar, author_en, source_id)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    int(bk["id"]), bk["slug"], bk["name_ar"], bk["name_en"],
                    bk["author_ar"], bk["author_en"], src_id_by_code[bk["source_code"]],
                ),
            )
            book_id_by_slug[bk["slug"]] = int(bk["id"])

        # Register Book #7 for HadeethEnc Bilingual Encyclopedia
        henc_src_id = src_id_by_code["hadeethenc_official"]
        cur.execute(
            """
            INSERT INTO hadith_books (id, slug, name_ar, name_en, author_ar, author_en, source_id)
            VALUES (7, 'hadeethenc', 'موسوعة الأحاديث النبوية المترجمة', 'Encyclopedia of Translated Prophetic Hadiths',
                    'لجنة علمية محكّمة — HadeethEnc.com', 'HadeethEnc Scholarly Committee', ?)
            """,
            (henc_src_id,),
        )

        # Insert 20 base Sahihain Hadiths (preserve deterministic IDs 100001..202699 for thematic_links!)
        for hd in seed["hadiths"]:
            bid = book_id_by_slug[hd["book_slug"]]
            h_num = str(hd["hadith_number"]).strip()
            det_id = bid * 100_000 + int(re.sub(r"\D", "", h_num) or "0")
            txt_ar = hd["hadith_text_ar"].strip()
            s_ar = normalize_arabic(txt_ar)
            cur.execute(
                """
                INSERT OR IGNORE INTO hadith (
                    id, book_id, hadith_number, chapter_ar, chapter_en, narrator_ar, narrator_en,
                    hadith_text_ar, takhrij_ar, translation_status, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'untranslated', ?)
                """,
                (
                    det_id, bid, h_num, hd.get("chapter_ar"), hd.get("chapter_en"),
                    hd.get("narrator_ar"), hd.get("narrator_en"), txt_ar,
                    hd.get("takhrij_ar"), s_ar,
                ),
            )
            for g in hd.get("gradings", []):
                cur.execute(
                    """
                    INSERT INTO hadith_gradings (
                        hadith_id, grade_ar, grade_en, graded_by_ar, graded_by_en, grading_source_ref, is_verified
                    ) VALUES (?, ?, ?, ?, ?, ?, 1)
                    """,
                    (
                        det_id, g["grade_ar"], g.get("grade_en"),
                        g["graded_by_ar"], g.get("graded_by_en"), g.get("grading_source_ref"),
                    ),
                )
            fts_batch.append(("hadith", det_id, bid, src_id_by_code["hadith_kutub_sittah_pd"], s_ar, normalize_arabic(hd.get("narrator_ar") or "")))
            stats["hadith_seed"] += 1

        # Insert HadeethEnc Bilingual AR+EN Hadiths (deterministic IDs = 700_000 + henc_id)
        henc_path = RAW_DIR / "hadeethenc_bilingual.json"
        if henc_path.exists():
            henc_data = json.loads(henc_path.read_text(encoding="utf-8"))
            for item in henc_data.get("hadiths", []):
                raw_id = int(item.get("id", 0))
                txt_ar = str(item.get("hadeeth_ar") or "").strip()
                txt_en = str(item.get("hadeeth") or "").strip()
                grade_ar = str(item.get("grade_ar") or "").strip()
                grade_en = str(item.get("grade") or "").strip()
                attr_ar = str(item.get("attribution_ar") or "").strip()
                attr_en = str(item.get("attribution") or "").strip()

                if raw_id <= 0 or not txt_ar or not grade_ar:
                    quarantined.append({
                        "section": "hadeethenc",
                        "id": raw_id,
                        "reason": "Missing Arabic matn or verified scholarly grade.",
                    })
                    continue

                det_id = 700_000 + raw_id
                exp_ar = str(item.get("explanation_ar") or "").strip() or None
                exp_en = str(item.get("explanation") or "").strip() or None
                title_en = str(item.get("title") or "").strip() or None
                narr_ar = str(item.get("hadeeth_intro_ar") or "").strip() or None
                narr_en = str(item.get("hadeeth_intro") or "").strip() or None
                ref_en = attr_en or str(item.get("reference") or "").strip() or None
                s_ar = normalize_arabic(txt_ar)
                s_en = normalize_english(f"{title_en or ''} {narr_en or ''} {txt_en}")

                cur.execute(
                    """
                    INSERT OR IGNORE INTO hadith (
                        id, book_id, hadith_number, narrator_ar, narrator_en, hadith_text_ar, hadith_text_en,
                        title_en, explanation_ar, explanation_en, reference_ar, takhrij_ar,
                        translation_status, search_text_ar, search_text_en
                    ) VALUES (?, 7, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                    """,
                    (
                        det_id, str(raw_id), narr_ar, narr_en, txt_ar, txt_en or None,
                        title_en, exp_ar, exp_en, ref_en, attr_ar or None,
                        "verified" if txt_en else "untranslated", s_ar, s_en,
                    ),
                )
                if cur.rowcount > 0:
                    cur.execute(
                        """
                        INSERT INTO hadith_gradings (
                            hadith_id, grade_ar, grade_en, graded_by_ar, graded_by_en, grading_source_ref, is_verified
                        ) VALUES (?, ?, ?, ?, ?, 'HadeethEnc.com', 1)
                        """,
                        (
                            det_id, grade_ar, grade_en or None,
                            f"موسوعة الأحاديث النبوية ({attr_ar})" if attr_ar else "موسوعة الأحاديث النبوية",
                            f"HadeethEnc ({attr_en})" if attr_en else "HadeethEnc.com",
                        ),
                    )
                    meta_search = f"{normalize_arabic(f'{narr_ar or ''} {attr_ar}')} {normalize_english(f'{narr_en or ''} {attr_en}')}".strip()
                    fts_batch.append(("hadith", det_id, 7, henc_src_id, f"{s_ar} {s_en}", meta_search))
                    stats["hadith_hadeethenc"] += 1

        # 8. Islamic Wisdom Categories & Sayings
        wcat_id_by_slug: dict[str, int] = {}
        for wc in seed["islamic_wisdom_categories"]:
            cid = int(wc["id"])
            cur.execute(
                "INSERT INTO islamic_wisdom_categories (id, slug, name_ar, name_en, icon, sort_order) VALUES (?, ?, ?, ?, ?, ?)",
                (cid, wc["slug"], wc["name_ar"], wc["name_en"], wc["icon"], int(wc.get("sort_order", cid))),
            )
            wcat_id_by_slug[wc["slug"]] = cid

        for ws in seed["islamic_sayings"]:
            cid = wcat_id_by_slug[ws["category_slug"]]
            src_id = src_id_by_code[ws["source_code"]]
            s_ar = normalize_arabic(ws["saying_text_ar"])
            cur.execute(
                """
                INSERT INTO islamic_sayings (
                    id, category_id, saying_text_ar, speaker_ar, speaker_en,
                    book_title_ar, volume_page, attribution_status, translation_status, source_id, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'untranslated', ?, ?)
                """,
                (
                    int(ws["id"]), cid, ws["saying_text_ar"], ws.get("speaker_ar"),
                    ws.get("speaker_en"), ws.get("book_title_ar"), ws.get("volume_page"),
                    ws["attribution_status"], src_id, s_ar,
                ),
            )
            fts_batch.append(("wisdom", int(ws["id"]), cid, src_id, s_ar, normalize_arabic(ws.get("speaker_ar") or "")))
            stats["wisdom_seed"] += 1

        # Section 2 Expansion: Verified PD Sayings (Sayd al-Khatir on ar.wikisource.org)
        # + Cited Attributed Sayings (ar.wikiquote.org with concrete book/volume/page).
        # Uncited Wikiquote items are quarantined in assets/data/quarantined_wisdom.json.
        ws_wisdom_path = RAW_DIR / "wikisource_islamic_wisdom_verified.json"
        if ws_wisdom_path.exists():
            ws_data = json.loads(ws_wisdom_path.read_text(encoding="utf-8"))
            for ws in ws_data.get("verified_sayings", []):
                cid = wcat_id_by_slug.get(ws["category_slug"], 10)
                src_id = src_id_by_code[ws["source_code"]]
                s_ar = normalize_arabic(ws["saying_text_ar"])
                cur.execute(
                    """
                    INSERT OR IGNORE INTO islamic_sayings (
                        id, category_id, saying_text_ar, speaker_ar, speaker_en,
                        book_title_ar, volume_page, attribution_status, translation_status, source_id, search_text_ar
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, 'verified', 'untranslated', ?, ?)
                    """,
                    (
                        int(ws["id"]), cid, ws["saying_text_ar"], ws.get("speaker_ar"),
                        ws.get("speaker_en"), ws.get("book_title_ar"), ws.get("volume_page"),
                        src_id, s_ar,
                    ),
                )
                if cur.rowcount > 0:
                    fts_batch.append(("wisdom", int(ws["id"]), cid, src_id, s_ar, normalize_arabic(ws.get("speaker_ar") or "")))
                    stats["wisdom_wikisource_verified"] += 1
            for ws in ws_data.get("cited_attributed_sayings", []):
                cid = wcat_id_by_slug.get(ws["category_slug"], 10)
                src_id = src_id_by_code[ws["source_code"]]
                s_ar = normalize_arabic(ws["saying_text_ar"])
                cur.execute(
                    """
                    INSERT OR IGNORE INTO islamic_sayings (
                        id, category_id, saying_text_ar, speaker_ar, speaker_en,
                        book_title_ar, volume_page, attribution_status, translation_status, source_id, search_text_ar
                    ) VALUES (?, ?, ?, ?, ?, ?, ?, 'attributed', 'untranslated', ?, ?)
                    """,
                    (
                        int(ws["id"]), cid, ws["saying_text_ar"], ws.get("speaker_ar"),
                        ws.get("speaker_en"), ws.get("book_title_ar"), ws.get("volume_page"),
                        src_id, s_ar,
                    ),
                )
                if cur.rowcount > 0:
                    fts_batch.append(("wisdom", int(ws["id"]), cid, src_id, s_ar, normalize_arabic(ws.get("speaker_ar") or "")))
                    stats["wisdom_wikiquote_cited_attributed"] += 1

        # 9. Adhkar Categories & Adhkar (Seed 24 + Bilingual Prophetic Duas/Adhkar from HadeethEnc)
        acat_id_by_slug: dict[str, int] = {}
        for ac in seed["adhkar_categories"]:
            cid = int(ac["id"])
            cur.execute(
                "INSERT INTO adhkar_categories (id, slug, name_ar, name_en, icon, sort_order) VALUES (?, ?, ?, ?, ?, ?)",
                (cid, ac["slug"], ac["name_ar"], ac["name_en"], ac["icon"], int(ac.get("sort_order", cid))),
            )
            acat_id_by_slug[ac["slug"]] = cid

        for dh in seed["adhkar"]:
            cid = acat_id_by_slug[dh["category_slug"]]
            src_id = src_id_by_code[dh["source_code"]]
            s_ar = normalize_quran_search(dh["text_ar"])
            cur.execute(
                """
                INSERT INTO adhkar (
                    id, category_id, text_ar, source_ar, takhrij_ar, hadith_grade_ar,
                    repeat_count, occasion_ar, brief_note_ar, translation_status, source_id, search_text_ar
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, 'untranslated', ?, ?)
                """,
                (
                    int(dh["id"]), cid, dh["text_ar"], dh["source_ar"], dh.get("takhrij_ar"),
                    dh.get("hadith_grade_ar"), dh.get("repeat_count"), dh.get("occasion_ar"),
                    dh.get("brief_note_ar"), src_id, s_ar,
                ),
            )
            fts_batch.append(("dhikr", int(dh["id"]), cid, src_id, s_ar, normalize_arabic(dh["source_ar"])))
            stats["adhkar_seed"] += 1

        # Section 3A: Authentic Bilingual Quranic Duas extracted directly from Tanzil + QuranEnc Rowwad
        qdua_cid = acat_id_by_slug["quranic_duas"]
        rabbana_refs = [
            (2, 127), (2, 128), (2, 201), (2, 250), (2, 286),
            (3, 8), (3, 9), (3, 16), (3, 38), (3, 53), (3, 147), (3, 191), (3, 192), (3, 193), (3, 194),
            (7, 23), (7, 47), (7, 89), (7, 126), (10, 85), (10, 86),
            (14, 38), (14, 40), (14, 41), (17, 24), (17, 80), (18, 10),
            (20, 25), (20, 114), (21, 83), (21, 87), (21, 89), (23, 29), (23, 97), (23, 109), (23, 118),
            (25, 65), (25, 74), (26, 83), (27, 19), (28, 16), (28, 24),
            (40, 7), (40, 8), (46, 15), (59, 10), (60, 4), (60, 5), (66, 8), (71, 28),
        ]
        qdua_added = 0
        for s_num, a_num in rabbana_refs:
            vid = s_num * 1000 + a_num
            v_row = cur.execute("SELECT text_uthmani FROM quran_verses WHERE id = ?", (vid,)).fetchone()
            t_row = cur.execute(
                "SELECT translation_text FROM quran_translations WHERE translation_source_id = 1 AND surah_id = ? AND ayah_number = ?",
                (s_num, a_num),
            ).fetchone()
            if not v_row:
                continue
            txt_ar = v_row[0]
            txt_en = t_row[0] if t_row else None
            det_id = 620_000 + vid
            s_name = surah_name_by_num[s_num]
            src_ar = f"القرآن الكريم — سورة {s_name} (الآية {a_num})"
            src_en = f"Holy Quran — Surah {s_num}:{a_num} (Rowwad / QuranEnc.com)"
            s_ar = normalize_quran_search(txt_ar)
            s_en = normalize_english(txt_en or "")
            cur.execute(
                """
                INSERT OR IGNORE INTO adhkar (
                    id, category_id, text_ar, text_en, source_ar, source_en,
                    takhrij_ar, hadith_grade_ar, translation_status, source_id,
                    search_text_ar, search_text_en
                ) VALUES (?, ?, ?, ?, ?, ?, ?, 'آية قرآنية', ?, ?, ?, ?)
                """,
                (
                    det_id, qdua_cid, txt_ar, txt_en, src_ar, src_en,
                    f"سورة {s_name}: {a_num} (Tanzil CC BY 3.0)",
                    "verified" if txt_en else "untranslated",
                    tanzil_src_id, s_ar, s_en,
                ),
            )
            if cur.rowcount > 0:
                fts_batch.append(("dhikr", det_id, qdua_cid, tanzil_src_id, f"{s_ar} {s_en}", normalize_arabic(src_ar)))
                qdua_added += 1
        stats["adhkar_quranic_duas_bilingual"] = qdua_added

        # Section 3B: Authentic bilingual Prophetic Duas/Adhkar from HadeethEnc
        if henc_path.exists():
            henc_data = json.loads(henc_path.read_text(encoding="utf-8"))
            dua_cid = acat_id_by_slug["prophetic_duas"]
            dhikr_added = 0
            for item in henc_data.get("hadiths", []):
                txt_ar = str(item.get("hadeeth_ar") or "").strip()
                txt_en = str(item.get("hadeeth") or "").strip()
                grade_ar = str(item.get("grade_ar") or "").strip()
                if not txt_ar or not txt_en or "صحيح" not in grade_ar:
                    continue
                if any(k in txt_ar for k in ("اللَّهُمَّ", "اللهم", "سُبْحَانَ اللَّهِ", "أَعُوذُ بِاللَّهِ", "أَسْتَغْفِرُ اللَّهَ", "الحَمْدُ لِلَّهِ", "لَا إِلَهَ إِلَّا اللَّهُ", "يا رب")):
                    if len(txt_ar) <= 520:
                        raw_id = int(item["id"])
                        det_id = 650_000 + raw_id
                        attr_ar = str(item.get("attribution_ar") or "موسوعة الأحاديث النبوية").strip()
                        attr_en = str(item.get("attribution") or "HadeethEnc.com").strip()
                        s_ar = normalize_arabic(txt_ar)
                        s_en = normalize_english(txt_en)
                        cur.execute(
                            """
                            INSERT OR IGNORE INTO adhkar (
                                id, category_id, text_ar, text_en, source_ar, source_en,
                                takhrij_ar, hadith_grade_ar, translation_status, source_id,
                                search_text_ar, search_text_en
                            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'verified', ?, ?, ?)
                            """,
                            (
                                det_id, dua_cid, txt_ar, txt_en, attr_ar, attr_en,
                                f"{attr_ar} — HadeethEnc #{raw_id}", grade_ar,
                                henc_src_id, s_ar, s_en,
                            ),
                        )
                        if cur.rowcount > 0:
                            fts_batch.append(("dhikr", det_id, dua_cid, henc_src_id, f"{s_ar} {s_en}", normalize_arabic(attr_ar)))
                            dhikr_added += 1
                            if dhikr_added >= 80:
                                break
            stats["adhkar_hadeethenc_bilingual"] = dhikr_added

        # 10. Islamic Topics & Editorially Verified Thematic Links
        topic_id_by_slug: dict[str, int] = {}
        for tp in seed.get("islamic_topics", []):
            tid = int(tp["id"])
            cur.execute(
                "INSERT INTO islamic_topics (id, slug, name_ar, name_en, icon, sort_order) VALUES (?, ?, ?, ?, ?, ?)",
                (tid, tp["slug"], tp["name_ar"], tp["name_en"], tp["icon"], int(tp.get("sort_order", tid))),
            )
            topic_id_by_slug[tp["slug"]] = tid

        for lk in seed.get("thematic_links", []):
            cur.execute(
                """
                INSERT OR IGNORE INTO thematic_links (
                    id, topic_id, verse_id, target_type, target_id,
                    relation_reason_ar, relation_reason_en, review_status
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    int(lk["id"]), topic_id_by_slug[lk["topic_slug"]],
                    int(lk["verse_id"]), lk["target_type"], int(lk["target_id"]),
                    lk["relation_reason_ar"], lk["relation_reason_en"], lk["review_status"],
                ),
            )
            stats["thematic_links"] += 1

        # Bulk-insert FTS5 index
        cur.executemany(
            """
            INSERT INTO islamic_fts (
                content_type, content_id, category_or_surah_id, source_id, search_text_ar, meta_search_ar
            ) VALUES (?, ?, ?, ?, ?, ?)
            """,
            fts_batch,
        )

        conn.commit()
        cur.execute("VACUUM;")
        integrity = [r[0] for r in cur.execute("PRAGMA integrity_check").fetchall()]
        fk_errors = len(cur.execute("PRAGMA foreign_key_check").fetchall())

        totals = {}
        for tbl in [
            "islamic_licenses", "islamic_sources", "quran_surahs", "quran_verses",
            "quran_translation_sources", "quran_translations", "tafsir_sources",
            "quran_tafsir", "hadith_books", "hadith", "hadith_gradings",
            "islamic_wisdom_categories", "islamic_sayings", "adhkar_categories",
            "adhkar", "islamic_topics", "thematic_links", "islamic_fts",
        ]:
            totals[tbl] = cur.execute(f"SELECT COUNT(*) FROM {tbl}").fetchone()[0]
    finally:
        conn.close()

    # Compress to .db.gz for lean Flutter APK bundling
    with OUT_DB.open("rb") as f_in, gzip.open(OUT_DB_GZ, "wb", compresslevel=9) as f_out:
        shutil.copyfileobj(f_in, f_out)

    report = {
        "pipeline_version": "3.0.0-full-bilingual",
        "output_db": str(OUT_DB.as_posix()),
        "output_db_bytes": OUT_DB.stat().st_size,
        "output_db_gz": str(OUT_DB_GZ.as_posix()),
        "output_db_gz_bytes": OUT_DB_GZ.stat().st_size,
        "integrity_check": integrity,
        "foreign_key_violations": fk_errors,
        "stats": dict(sorted(stats.items())),
        "database_totals": totals,
        "quarantined_count": len(quarantined),
    }
    REPORT_JSON.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    QUARANTINE_JSON.write_text(
        json.dumps({"quarantined_count": len(quarantined), "items": quarantined}, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )

    print(
        f"FULL v3 BUILD COMPLETE: raw={OUT_DB.stat().st_size/1024/1024:.2f}MB, "
        f"gz={OUT_DB_GZ.stat().st_size/1024/1024:.2f}MB, "
        f"integrity={integrity}, fk_errors={fk_errors}, quarantined={len(quarantined)}"
    )
    print("TOTALS:", totals)
    return 0


if __name__ == "__main__":
    sys.exit(main())
