#!/usr/bin/env python3
"""
Quotely JSON Content Ingestion Pipeline
JSON -> Validation -> Deduplication -> Attribution & License Checks -> SQLite (with FTS5)

Generates a pre-populated, Drift-compatible SQLite database (`assets/db/quotely_seed.db`)
and a detailed import report (`assets/data/import_report.json`).

Idempotent: safe to re-run against an existing database or rebuild cleanly
without introducing duplicate quotes.
"""

from __future__ import annotations

import argparse
import json
import re
import sqlite3
import sys
import time
from collections import Counter
from pathlib import Path
from typing import Any

# Mirror of lib/core/utilities/search_normalizer.dart
ARABIC_DIACRITICS_RE = re.compile(r"[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]")
TATWEEL_RE = re.compile(r"\u0640")
ALEF_VARIANTS_RE = re.compile(r"[أإآٱ]")
PUNCTUATION_RE = re.compile(r"[^\w\s]", re.UNICODE)
WHITESPACE_RE = re.compile(r"\s+")

VALID_LANGUAGES = {"ar", "en"}
VALID_ORIGINS = {"editorial", "user"}
VALID_TRANSLATION_STATUSES = {"native", "reviewed", "untranslated", "user_provided"}
VALID_ATTRIBUTION_STATUSES = {
    "verified",
    "attributed",
    "traditional",
    "unverified",
    "personal",
}


def normalize_arabic(text: str) -> str:
    """Normalize Arabic text for search indexing without mutating original text.

    Preserves Ta Marbuta (ة) distinct from Ha (ه).
    """
    if not text or not text.strip():
        return ""
    res = ARABIC_DIACRITICS_RE.sub("", text)
    res = TATWEEL_RE.sub("", res)
    res = ALEF_VARIANTS_RE.sub("ا", res)
    res = res.replace("ى", "ي").replace("ؤ", "و").replace("ئ", "ي").replace("ء", "")
    res = res.lower()
    res = PUNCTUATION_RE.sub(" ", res)
    res = res.replace("_", " ")
    res = WHITESPACE_RE.sub(" ", res).strip()
    return res


def normalize_english(text: str) -> str:
    if not text or not text.strip():
        return ""
    res = text.lower()
    res = PUNCTUATION_RE.sub(" ", res)
    res = res.replace("_", " ")
    res = WHITESPACE_RE.sub(" ", res).strip()
    return res


def quote_fingerprint(lang: str, original_text: str) -> str:
    norm = (
        normalize_arabic(original_text)
        if lang == "ar"
        else normalize_english(original_text)
    )
    return f"{lang}::{norm}"


def init_schema(conn: sqlite3.Connection) -> None:
    """Creates Drift-compatible schema (schemaVersion = 1) + FTS5 + triggers."""
    conn.execute("PRAGMA foreign_keys = ON;")
    conn.executescript(
        """
        CREATE TABLE IF NOT EXISTS licenses (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            code TEXT NOT NULL UNIQUE,
            name TEXT NOT NULL,
            url TEXT NULL,
            allows_redistribution INTEGER NOT NULL DEFAULT 1 CHECK (allows_redistribution IN (0, 1)),
            requires_attribution INTEGER NOT NULL DEFAULT 1 CHECK (requires_attribution IN (0, 1))
        );

        CREATE TABLE IF NOT EXISTS sources (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            source_name TEXT NOT NULL,
            source_name_ar TEXT NULL,
            source_url TEXT NULL,
            bibliographic_reference TEXT NULL,
            license_id INTEGER NOT NULL REFERENCES licenses (id)
        );

        CREATE TABLE IF NOT EXISTS categories (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            slug TEXT NOT NULL UNIQUE,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            icon TEXT NOT NULL,
            sort_order INTEGER NOT NULL DEFAULT 0
        );

        CREATE TABLE IF NOT EXISTS authors (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            name_ar TEXT NOT NULL,
            name_en TEXT NOT NULL,
            biography_ar TEXT NULL,
            biography_en TEXT NULL,
            source_reference TEXT NULL
        );

        CREATE TABLE IF NOT EXISTS quotes (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            original_text TEXT NOT NULL,
            original_language TEXT NOT NULL,
            arabic_translation TEXT NULL,
            english_translation TEXT NULL,
            translation_status TEXT NOT NULL DEFAULT 'reviewed',
            translator_attribution TEXT NULL,
            author_id INTEGER NOT NULL REFERENCES authors (id),
            category_id INTEGER NOT NULL REFERENCES categories (id),
            source_id INTEGER NULL REFERENCES sources (id),
            attribution_status TEXT NOT NULL DEFAULT 'verified',
            license_id INTEGER NOT NULL REFERENCES licenses (id),
            original_work_rights TEXT NOT NULL DEFAULT '',
            translation_rights TEXT NOT NULL DEFAULT '',
            license_evidence TEXT NOT NULL DEFAULT '',
            origin TEXT NOT NULL DEFAULT 'editorial',
            search_text_ar TEXT NOT NULL DEFAULT '',
            search_text_en TEXT NOT NULL DEFAULT '',
            created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
        );

        CREATE INDEX IF NOT EXISTS idx_quotes_original_language ON quotes (original_language);
        CREATE INDEX IF NOT EXISTS idx_quotes_category_id ON quotes (category_id);
        CREATE INDEX IF NOT EXISTS idx_quotes_author_id ON quotes (author_id);
        CREATE INDEX IF NOT EXISTS idx_quotes_origin ON quotes (origin);
        CREATE INDEX IF NOT EXISTS idx_quotes_attribution_status ON quotes (attribution_status);

        CREATE TABLE IF NOT EXISTS favorites (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            quote_id INTEGER NOT NULL UNIQUE REFERENCES quotes (id) ON DELETE CASCADE,
            created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
        );

        CREATE INDEX IF NOT EXISTS idx_favorites_created_at ON favorites (created_at);

        CREATE TABLE IF NOT EXISTS quote_history (
            id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
            quote_id INTEGER NOT NULL REFERENCES quotes (id) ON DELETE CASCADE,
            displayed_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
        );

        CREATE INDEX IF NOT EXISTS idx_quote_history_quote_id ON quote_history (quote_id);
        CREATE INDEX IF NOT EXISTS idx_quote_history_displayed_at ON quote_history (displayed_at);

        CREATE VIRTUAL TABLE IF NOT EXISTS quotes_fts USING fts5(
            quote_id UNINDEXED,
            search_text_ar,
            search_text_en,
            author_search_ar,
            author_search_en,
            category_search_ar,
            category_search_en,
            tokenize = 'unicode61 remove_diacritics 0'
        );

        CREATE TRIGGER IF NOT EXISTS trg_quotes_after_insert_fts
        AFTER INSERT ON quotes
        BEGIN
            DELETE FROM quotes_fts WHERE quote_id = NEW.id;
            INSERT INTO quotes_fts (
                quote_id,
                search_text_ar,
                search_text_en,
                author_search_ar,
                author_search_en,
                category_search_ar,
                category_search_en
            )
            SELECT
                NEW.id,
                CASE WHEN length(trim(NEW.search_text_ar)) > 0 THEN NEW.search_text_ar
                     WHEN NEW.original_language = 'ar' THEN NEW.original_text
                     ELSE coalesce(NEW.arabic_translation, '') END,
                CASE WHEN length(trim(NEW.search_text_en)) > 0 THEN NEW.search_text_en
                     WHEN NEW.original_language = 'en' THEN lower(NEW.original_text)
                     ELSE lower(coalesce(NEW.english_translation, '')) END,
                coalesce((SELECT name_ar FROM authors WHERE id = NEW.author_id), ''),
                lower(coalesce((SELECT name_en FROM authors WHERE id = NEW.author_id), '')),
                coalesce((SELECT name_ar FROM categories WHERE id = NEW.category_id), ''),
                lower(coalesce((SELECT name_en FROM categories WHERE id = NEW.category_id), ''));
        END;

        CREATE TRIGGER IF NOT EXISTS trg_quotes_after_update_fts
        AFTER UPDATE ON quotes
        BEGIN
            DELETE FROM quotes_fts WHERE quote_id = OLD.id;
            INSERT INTO quotes_fts (
                quote_id,
                search_text_ar,
                search_text_en,
                author_search_ar,
                author_search_en,
                category_search_ar,
                category_search_en
            )
            SELECT
                NEW.id,
                CASE WHEN length(trim(NEW.search_text_ar)) > 0 THEN NEW.search_text_ar
                     WHEN NEW.original_language = 'ar' THEN NEW.original_text
                     ELSE coalesce(NEW.arabic_translation, '') END,
                CASE WHEN length(trim(NEW.search_text_en)) > 0 THEN NEW.search_text_en
                     WHEN NEW.original_language = 'en' THEN lower(NEW.original_text)
                     ELSE lower(coalesce(NEW.english_translation, '')) END,
                coalesce((SELECT name_ar FROM authors WHERE id = NEW.author_id), ''),
                lower(coalesce((SELECT name_en FROM authors WHERE id = NEW.author_id), '')),
                coalesce((SELECT name_ar FROM categories WHERE id = NEW.category_id), ''),
                lower(coalesce((SELECT name_en FROM categories WHERE id = NEW.category_id), ''));
        END;

        CREATE TRIGGER IF NOT EXISTS trg_quotes_after_delete_fts
        AFTER DELETE ON quotes
        BEGIN
            DELETE FROM quotes_fts WHERE quote_id = OLD.id;
        END;

        PRAGMA user_version = 1;
        """
    )


def run_pipeline(
    input_path: Path,
    output_path: Path,
    report_path: Path,
    rebuild: bool = True,
) -> dict[str, Any]:
    with input_path.open("r", encoding="utf-8") as f:
        data = json.load(f)

    output_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.parent.mkdir(parents=True, exist_ok=True)

    if rebuild and output_path.exists():
        output_path.unlink()

    conn = sqlite3.connect(str(output_path))
    try:
        init_schema(conn)
        cur = conn.cursor()

        # 1. Upsert licenses
        license_id_by_code: dict[str, int] = {}
        license_allows_redist: dict[str, bool] = {}
        for lic in data.get("licenses", []):
            code = str(lic.get("code", "")).strip()
            name = str(lic.get("name", "")).strip()
            if not code or not name:
                continue
            allows = 1 if lic.get("allows_redistribution", True) else 0
            req_attr = 1 if lic.get("requires_attribution", True) else 0
            url = lic.get("url")
            cur.execute("SELECT id, allows_redistribution FROM licenses WHERE code = ?", (code,))
            row = cur.fetchone()
            if row:
                license_id_by_code[code] = row[0]
                license_allows_redist[code] = bool(row[1])
            else:
                cur.execute(
                    """
                    INSERT INTO licenses (code, name, url, allows_redistribution, requires_attribution)
                    VALUES (?, ?, ?, ?, ?)
                    """,
                    (code, name, url, allows, req_attr),
                )
                license_id_by_code[code] = cur.lastrowid
                license_allows_redist[code] = bool(allows)

        # 2. Upsert sources
        source_id_by_key: dict[str, int] = {}
        for src in data.get("sources", []):
            key = str(src.get("key", "")).strip()
            name = str(src.get("source_name", "")).strip()
            lic_code = str(src.get("license_code", "")).strip()
            lic_id = license_id_by_code.get(lic_code)
            if not key or not name or lic_id is None:
                continue
            cur.execute("SELECT id FROM sources WHERE source_name = ?", (name,))
            row = cur.fetchone()
            if row:
                source_id_by_key[key] = row[0]
            else:
                cur.execute(
                    """
                    INSERT INTO sources (source_name, source_name_ar, source_url, bibliographic_reference, license_id)
                    VALUES (?, ?, ?, ?, ?)
                    """,
                    (
                        name,
                        src.get("source_name_ar"),
                        src.get("source_url"),
                        src.get("bibliographic_reference"),
                        lic_id,
                    ),
                )
                source_id_by_key[key] = cur.lastrowid

        # 3. Upsert categories
        category_id_by_slug: dict[str, int] = {}
        category_names_by_id: dict[int, tuple[str, str]] = {}
        for cat in data.get("categories", []):
            slug = str(cat.get("slug", "")).strip()
            name_ar = str(cat.get("name_ar", "")).strip()
            name_en = str(cat.get("name_en", "")).strip()
            icon = str(cat.get("icon", "format_quote")).strip()
            sort_order = int(cat.get("sort_order", 0))
            if not slug or not name_ar or not name_en:
                continue
            cur.execute("SELECT id FROM categories WHERE slug = ?", (slug,))
            row = cur.fetchone()
            if row:
                cid = row[0]
            else:
                cur.execute(
                    """
                    INSERT INTO categories (slug, name_ar, name_en, icon, sort_order)
                    VALUES (?, ?, ?, ?, ?)
                    """,
                    (slug, name_ar, name_en, icon, sort_order),
                )
                cid = cur.lastrowid
            category_id_by_slug[slug] = cid
            category_names_by_id[cid] = (name_ar, name_en)

        # 4. Upsert authors
        author_id_by_key: dict[str, int] = {}
        author_names_by_id: dict[int, tuple[str, str]] = {}
        for auth in data.get("authors", []):
            key = str(auth.get("key", "")).strip()
            name_ar = str(auth.get("name_ar", "")).strip()
            name_en = str(auth.get("name_en", "")).strip()
            if not key or not name_ar or not name_en:
                continue
            cur.execute("SELECT id FROM authors WHERE name_en = ?", (name_en,))
            row = cur.fetchone()
            if row:
                aid = row[0]
            else:
                cur.execute(
                    """
                    INSERT INTO authors (name_ar, name_en, biography_ar, biography_en, source_reference)
                    VALUES (?, ?, ?, ?, ?)
                    """,
                    (
                        name_ar,
                        name_en,
                        auth.get("biography_ar"),
                        auth.get("biography_en"),
                        auth.get("source_reference"),
                    ),
                )
                aid = cur.lastrowid
            author_id_by_key[key] = aid
            author_names_by_id[aid] = (name_ar, name_en)

        # 5. Load existing fingerprints for idempotent deduplication
        cur.execute("SELECT original_language, original_text FROM quotes")
        seen_fps = {quote_fingerprint(r[0], r[1]) for r in cur.fetchall()}

        # 6. Validate, Deduplicate & Insert quotes
        raw_quotes = data.get("quotes", [])
        accepted = 0
        skipped_duplicates = 0
        rejected_items: list[dict[str, Any]] = []
        by_category: Counter[str] = Counter()
        by_language: Counter[str] = Counter()
        by_attribution: Counter[str] = Counter()

        now_epoch = int(time.time())

        for idx, item in enumerate(raw_quotes):
            if not isinstance(item, dict):
                rejected_items.append(
                    {
                        "index": idx,
                        "preview": "<non-object>",
                        "reasons": ["Quote entry must be a JSON object."],
                    }
                )
                continue

            reasons: list[str] = []
            original_text = str(item.get("original_text") or "").strip()
            original_language = str(item.get("original_language") or "").strip()
            arabic_translation = (item.get("arabic_translation") or "").strip() or None
            english_translation = (item.get("english_translation") or "").strip() or None
            translation_status = str(item.get("translation_status") or "").strip()
            translator_attribution = (item.get("translator_attribution") or "").strip() or None
            author_key = str(item.get("author_key") or "").strip()
            category_slug = str(item.get("category_slug") or "").strip()
            source_key = (item.get("source_key") or "").strip() or None
            attribution_status = str(item.get("attribution_status") or "").strip()
            license_code = str(item.get("license_code") or "").strip()
            original_work_rights = str(item.get("original_work_rights") or "").strip()
            translation_rights = str(item.get("translation_rights") or "").strip()
            license_evidence = str(item.get("license_evidence") or "").strip()
            origin = str(item.get("origin") or "editorial").strip()

            if not original_text:
                reasons.append("Missing or empty original_text.")
            if original_language not in VALID_LANGUAGES:
                reasons.append(f"Invalid original_language: '{original_language}'.")
            if origin not in VALID_ORIGINS:
                reasons.append(f"Invalid origin: '{origin}'.")
            if translation_status not in VALID_TRANSLATION_STATUSES:
                reasons.append(f"Invalid translation_status: '{translation_status}'.")
            if attribution_status not in VALID_ATTRIBUTION_STATUSES:
                reasons.append(f"Invalid attribution_status: '{attribution_status}'.")

            author_id = author_id_by_key.get(author_key)
            if author_id is None:
                reasons.append(f"Unknown or missing author_key: '{author_key}'.")

            category_id = category_id_by_slug.get(category_slug)
            if category_id is None:
                reasons.append(f"Unknown or missing category_slug: '{category_slug}'.")

            license_id = license_id_by_code.get(license_code)
            if license_id is None:
                reasons.append(f"Unknown or missing license_code: '{license_code}'.")
            elif not license_allows_redist.get(license_code, False):
                reasons.append(f"License '{license_code}' does not permit redistribution.")

            source_id = None
            if origin == "editorial":
                if not source_key:
                    reasons.append("Editorial quote requires a valid source_key.")
                else:
                    source_id = source_id_by_key.get(source_key)
                    if source_id is None:
                        reasons.append(f"Unknown source_key: '{source_key}'.")
                if attribution_status == "verified" and source_id is None:
                    reasons.append("Verified attribution requires a linked source.")
            elif source_key:
                source_id = source_id_by_key.get(source_key)

            if translation_status == "reviewed":
                if original_language == "ar" and not english_translation:
                    reasons.append("Arabic quote marked 'reviewed' must include english_translation.")
                if original_language == "en" and not arabic_translation:
                    reasons.append("English quote marked 'reviewed' must include arabic_translation.")

            if reasons:
                preview = original_text[:48] + ("..." if len(original_text) > 48 else "")
                rejected_items.append(
                    {
                        "index": idx,
                        "preview": preview or "<empty>",
                        "reasons": reasons,
                    }
                )
                continue

            fp = quote_fingerprint(original_language, original_text)
            if fp in seen_fps:
                skipped_duplicates += 1
                continue

            ar_raw = original_text if original_language == "ar" else (arabic_translation or "")
            en_raw = original_text if original_language == "en" else (english_translation or "")
            search_ar = normalize_arabic(ar_raw)
            search_en = normalize_english(en_raw)

            cur.execute(
                """
                INSERT INTO quotes (
                    original_text, original_language, arabic_translation, english_translation,
                    translation_status, translator_attribution, author_id, category_id,
                    source_id, attribution_status, license_id,
                    original_work_rights, translation_rights, license_evidence,
                    origin, search_text_ar, search_text_en, created_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    original_text,
                    original_language,
                    arabic_translation,
                    english_translation,
                    translation_status,
                    translator_attribution,
                    author_id,
                    category_id,
                    source_id,
                    attribution_status,
                    license_id,
                    original_work_rights,
                    translation_rights,
                    license_evidence,
                    origin,
                    search_ar,
                    search_en,
                    now_epoch,
                ),
            )
            qid = cur.lastrowid

            # Replace trigger-inserted FTS entry with fully normalized author/category fields
            auth_ar, auth_en = author_names_by_id[author_id]
            cat_ar, cat_en = category_names_by_id[category_id]
            cur.execute("DELETE FROM quotes_fts WHERE quote_id = ?", (qid,))
            cur.execute(
                """
                INSERT INTO quotes_fts (
                    quote_id, search_text_ar, search_text_en,
                    author_search_ar, author_search_en,
                    category_search_ar, category_search_en
                ) VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    qid,
                    search_ar,
                    search_en,
                    normalize_arabic(auth_ar),
                    normalize_english(auth_en),
                    normalize_arabic(cat_ar),
                    normalize_english(cat_en),
                ),
            )

            seen_fps.add(fp)
            accepted += 1
            by_category[category_slug] += 1
            by_language[original_language] += 1
            by_attribution[attribution_status] += 1

        conn.commit()

        cur.execute("SELECT COUNT(*) FROM quotes")
        total_db_quotes = cur.fetchone()[0]
        cur.execute("SELECT COUNT(*) FROM quotes_fts")
        total_fts_rows = cur.fetchone()[0]

        report = {
            "pipeline_version": "1.0.0",
            "input_file": str(input_path.as_posix()),
            "output_db": str(output_path.as_posix()),
            "total_input": len(raw_quotes),
            "accepted": accepted,
            "skipped_duplicates": skipped_duplicates,
            "rejected": len(rejected_items),
            "database_totals": {
                "quotes": total_db_quotes,
                "quotes_fts": total_fts_rows,
                "categories": len(category_id_by_slug),
                "authors": len(author_id_by_key),
                "sources": len(source_id_by_key),
                "licenses": len(license_id_by_code),
            },
            "distribution": {
                "by_category": dict(sorted(by_category.items())),
                "by_original_language": dict(sorted(by_language.items())),
                "by_attribution_status": dict(sorted(by_attribution.items())),
            },
            "rejected_items": rejected_items,
        }

        with report_path.open("w", encoding="utf-8") as rf:
            json.dump(report, rf, ensure_ascii=False, indent=2)

        return report
    finally:
        conn.close()


def main() -> int:
    parser = argparse.ArgumentParser(description="Build Quotely SQLite seed DB from JSON.")
    parser.add_argument(
        "--input",
        default="assets/data/quotes_seed.json",
        help="Path to structured quotes JSON file.",
    )
    parser.add_argument(
        "--output",
        default="assets/db/quotely_seed.db",
        help="Path to output SQLite database.",
    )
    parser.add_argument(
        "--report",
        default="assets/data/import_report.json",
        help="Path to write JSON import report.",
    )
    parser.add_argument(
        "--append",
        action="store_true",
        help="Append idempotently to an existing DB instead of rebuilding from scratch.",
    )
    args = parser.parse_args()

    report = run_pipeline(
        input_path=Path(args.input),
        output_path=Path(args.output),
        report_path=Path(args.report),
        rebuild=not args.append,
    )

    print(
        f"Quotely Pipeline Complete: "
        f"input={report['total_input']}, "
        f"accepted={report['accepted']}, "
        f"duplicates={report['skipped_duplicates']}, "
        f"rejected={report['rejected']}, "
        f"db_quotes={report['database_totals']['quotes']}, "
        f"db_fts={report['database_totals']['quotes_fts']}"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
