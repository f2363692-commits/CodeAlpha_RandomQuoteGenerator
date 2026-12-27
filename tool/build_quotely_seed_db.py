#!/usr/bin/env python3
"""
Compiles `assets/data/quotes_seed.json` (319 verified AR + EN + HI quotes,
including Indian authors) into `assets/db/quotely_seed.db` (`user_version = 3`)
with full FTS5 indexing across Arabic, English, and Hindi (Devanagari).
"""

from __future__ import annotations

import json
import re
import sqlite3
import sys
from pathlib import Path

from build_islamic_db import normalize_arabic

SEED_JSON = Path("assets/data/quotes_seed.json")
OUT_DB = Path("assets/db/quotely_seed.db")


def normalize_en(text: str) -> str:
    if not text or not text.strip():
        return ""
    res = re.sub(r"[^a-zA-Z0-9\s]", " ", text.lower())
    return re.sub(r"\s+", " ", res).strip()


def normalize_hi(text: str) -> str:
    if not text or not text.strip():
        return ""
    # Preserve Devanagari Unicode range (\u0900-\u097F) + spaces
    res = re.sub(r"[^\u0900-\u097F\s]", " ", text)
    return re.sub(r"\s+", " ", res).strip()


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    if OUT_DB.exists():
        OUT_DB.unlink()

    conn = sqlite3.connect(str(OUT_DB))
    cur = conn.cursor()
    try:
        cur.execute("PRAGMA foreign_keys = ON;")
        cur.executescript(
            """
            CREATE TABLE licenses (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                code TEXT NOT NULL UNIQUE,
                name TEXT NOT NULL,
                url TEXT NULL,
                allows_redistribution INTEGER NOT NULL DEFAULT 1 CHECK (allows_redistribution IN (0, 1)),
                requires_attribution INTEGER NOT NULL DEFAULT 1 CHECK (requires_attribution IN (0, 1))
            );
            CREATE TABLE sources (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                source_name TEXT NOT NULL,
                source_name_ar TEXT NULL,
                source_url TEXT NULL,
                bibliographic_reference TEXT NULL,
                license_id INTEGER NOT NULL REFERENCES licenses (id)
            );
            CREATE TABLE categories (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                slug TEXT NOT NULL UNIQUE,
                name_ar TEXT NOT NULL,
                name_en TEXT NOT NULL,
                name_hi TEXT NULL,
                description_ar TEXT NULL,
                description_en TEXT NULL,
                description_hi TEXT NULL,
                icon TEXT NOT NULL,
                parent_id INTEGER NULL,
                is_active INTEGER NOT NULL DEFAULT 1,
                sort_order INTEGER NOT NULL DEFAULT 0
            );
            CREATE TABLE quote_categories (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                quote_id INTEGER NOT NULL REFERENCES quotes (id) ON DELETE CASCADE,
                category_id INTEGER NOT NULL REFERENCES categories (id) ON DELETE CASCADE,
                confidence REAL NOT NULL DEFAULT 1.0,
                assignment_method TEXT NOT NULL DEFAULT 'semantic_rules',
                review_status TEXT NOT NULL DEFAULT 'approved',
                UNIQUE (quote_id, category_id)
            );
            CREATE INDEX idx_quote_categories_quote_id ON quote_categories (quote_id);
            CREATE INDEX idx_quote_categories_category_id ON quote_categories (category_id);
            CREATE TABLE authors (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                name_ar TEXT NOT NULL,
                name_en TEXT NOT NULL,
                name_hi TEXT NULL,
                nationality TEXT NULL,
                biography_ar TEXT NULL,
                biography_en TEXT NULL,
                source_reference TEXT NULL
            );
            CREATE TABLE quotes (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                original_text TEXT NOT NULL,
                original_language TEXT NOT NULL,
                arabic_translation TEXT NULL,
                english_translation TEXT NULL,
                hindi_text TEXT NULL,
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
                search_text_hi TEXT NOT NULL DEFAULT '',
                created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
            );
            CREATE INDEX idx_quotes_original_language ON quotes (original_language);
            CREATE INDEX idx_quotes_category_id ON quotes (category_id);
            CREATE INDEX idx_quotes_author_id ON quotes (author_id);
            CREATE INDEX idx_quotes_origin ON quotes (origin);
            CREATE INDEX idx_quotes_attribution_status ON quotes (attribution_status);

            CREATE TABLE favorites (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                quote_id INTEGER NOT NULL UNIQUE REFERENCES quotes (id) ON DELETE CASCADE,
                created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
            );
            CREATE INDEX idx_favorites_created_at ON favorites (created_at);

            CREATE TABLE quote_history (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                quote_id INTEGER NOT NULL REFERENCES quotes (id) ON DELETE CASCADE,
                displayed_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
            );
            CREATE INDEX idx_quote_history_quote_id ON quote_history (quote_id);
            CREATE INDEX idx_quote_history_displayed_at ON quote_history (displayed_at);

            CREATE TABLE content_favorites (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                content_type TEXT NOT NULL,
                content_id INTEGER NOT NULL,
                created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER)),
                UNIQUE (content_type, content_id)
            );
            CREATE INDEX idx_content_favorites_type ON content_favorites (content_type);
            CREATE INDEX idx_content_favorites_created_at ON content_favorites (created_at);

            CREATE TABLE content_reading_history (
                id INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
                content_type TEXT NOT NULL,
                content_id INTEGER NOT NULL,
                title_snapshot TEXT NOT NULL DEFAULT '',
                displayed_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s', CURRENT_TIMESTAMP) AS INTEGER))
            );
            CREATE INDEX idx_content_history_type_id ON content_reading_history (content_type, content_id);
            CREATE INDEX idx_content_history_displayed_at ON content_reading_history (displayed_at);

            CREATE VIRTUAL TABLE quotes_fts USING fts5(
                quote_id UNINDEXED,
                search_text_ar,
                search_text_en,
                author_search_ar,
                author_search_en,
                category_search_ar,
                category_search_en,
                tokenize = 'unicode61 remove_diacritics 0'
            );

            PRAGMA user_version = 3;
            """
        )

        # 1. Licenses
        lic_by_code: dict[str, int] = {}
        for lic in data.get("licenses", []):
            cur.execute(
                "INSERT INTO licenses (code, name, url, allows_redistribution, requires_attribution) VALUES (?, ?, ?, ?, ?)",
                (
                    lic["code"], lic["name"], lic.get("url"),
                    1 if lic.get("allows_redistribution", True) else 0,
                    1 if lic.get("requires_attribution", True) else 0,
                ),
            )
            lic_by_code[lic["code"]] = cur.lastrowid

        # 2. Categories (with multilingual descriptions & parent_id hierarchy)
        cat_by_slug: dict[str, tuple[int, str, str]] = {}
        for idx, c in enumerate(data.get("categories", []), start=1):
            cur.execute(
                """
                INSERT INTO categories (
                    slug, name_ar, name_en, name_hi, description_ar, description_en, description_hi,
                    icon, is_active, sort_order
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    c["slug"], c["name_ar"], c["name_en"], c.get("name_hi"),
                    c.get("description_ar"), c.get("description_en"), c.get("description_hi"),
                    c["icon"], 1 if c.get("is_active", True) else 0, int(c.get("sort_order", idx)),
                ),
            )
            cat_by_slug[c["slug"]] = (cur.lastrowid, c["name_ar"], c["name_en"])

        for c in data.get("categories", []):
            p_slug = c.get("parent_slug")
            if p_slug and p_slug in cat_by_slug and c["slug"] in cat_by_slug:
                cur.execute(
                    "UPDATE categories SET parent_id = ? WHERE id = ?",
                    (cat_by_slug[p_slug][0], cat_by_slug[c["slug"]][0]),
                )

        # 3. Authors (indexed by both `key` and `name_en`)
        author_by_lookup: dict[str, tuple[int, str, str, str]] = {}
        for a in data.get("authors", []):
            cur.execute(
                """
                INSERT INTO authors (name_ar, name_en, name_hi, nationality, biography_ar, biography_en, source_reference)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    a["name_ar"], a["name_en"], a.get("name_hi"), a.get("nationality"),
                    a.get("biography_ar"), a.get("biography_en"), a.get("source_reference"),
                ),
            )
            tup = (cur.lastrowid, a["name_ar"], a["name_en"], a.get("name_hi") or "")
            if a.get("key"):
                author_by_lookup[a["key"]] = tup
            author_by_lookup[a["name_en"]] = tup

        # 4. Sources (indexed by `key`, `code`, and `source_name`)
        src_by_key: dict[str, int] = {}
        for s in data.get("sources", []):
            lcode = s.get("license_code", "public_domain")
            cur.execute(
                """
                INSERT INTO sources (source_name, source_name_ar, source_url, bibliographic_reference, license_id)
                VALUES (?, ?, ?, ?, ?)
                """,
                (
                    s["source_name"], s.get("source_name_ar"), s.get("source_url"),
                    s.get("bibliographic_reference"), lic_by_code[lcode],
                ),
            )
            sid = cur.lastrowid
            if s.get("key"):
                src_by_key[s["key"]] = sid
            if s.get("code"):
                src_by_key[s["code"]] = sid
            src_by_key[s["source_name"]] = sid

        # 5. Quotes + FTS5 (AR + EN + HI)
        inserted = 0
        for q in data.get("quotes", []):
            lang = q["original_language"]
            orig = q["original_text"]
            ar_tr = q.get("arabic_translation")
            en_tr = q.get("english_translation")
            hi_txt = q.get("hindi_text") or (orig if lang == "hi" else None)

            a_ref = q.get("author_key") or q.get("author_name_en") or q.get("author_en") or q.get("author")
            if a_ref not in author_by_lookup:
                continue
            aid, a_ar, a_en_val, a_hi = author_by_lookup[a_ref]

            c_slug = q["category_slug"]
            if c_slug not in cat_by_slug:
                continue
            cid, c_ar, c_en = cat_by_slug[c_slug]

            src_key = q.get("source_key") or q.get("source_code") or q.get("source_name")
            sid = src_by_key.get(src_key)
            lid = lic_by_code.get(q.get("license_code", "public_domain"), next(iter(lic_by_code.values())))

            s_ar = normalize_arabic(orig if lang == "ar" else (ar_tr or ""))
            s_en = normalize_en(orig if lang == "en" else (en_tr or ""))
            s_hi = normalize_hi(hi_txt or "")
            # Index Hindi alongside English in search_text_en so unicode61 FTS5 matches Devanagari seamlessly
            fts_en_hi = f"{s_en} {s_hi}".strip()

            cur.execute(
                """
                INSERT INTO quotes (
                    original_text, original_language, arabic_translation, english_translation, hindi_text,
                    translation_status, translator_attribution, author_id, category_id, source_id,
                    attribution_status, license_id, original_work_rights, translation_rights,
                    license_evidence, origin, search_text_ar, search_text_en, search_text_hi
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    orig, lang, ar_tr, en_tr, hi_txt,
                    q.get("translation_status", "reviewed"), q.get("translator_attribution"),
                    aid, cid, sid, q.get("attribution_status", "verified"), lid,
                    q.get("original_work_rights", ""), q.get("translation_rights", ""),
                    q.get("license_evidence", ""), q.get("origin", "editorial"),
                    s_ar, s_en, s_hi,
                ),
            )
            qid = cur.lastrowid
            links = q.get("category_links") or [
                {"category_slug": c_slug, "confidence": 1.0, "assignment_method": "editorial", "review_status": "approved"}
            ]
            for link in links:
                lslug = link.get("category_slug", c_slug)
                if lslug in cat_by_slug:
                    cur.execute(
                        """
                        INSERT OR IGNORE INTO quote_categories (
                            quote_id, category_id, confidence, assignment_method, review_status
                        ) VALUES (?, ?, ?, ?, ?)
                        """,
                        (
                            qid,
                            cat_by_slug[lslug][0],
                            float(link.get("confidence", 1.0)),
                            link.get("assignment_method", "semantic_rules"),
                            link.get("review_status", "approved"),
                        ),
                    )
            cur.execute(
                """
                INSERT INTO quotes_fts (
                    quote_id, search_text_ar, search_text_en,
                    author_search_ar, author_search_en, category_search_ar, category_search_en
                ) VALUES (?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    qid, s_ar, fts_en_hi,
                    normalize_arabic(a_ar), f"{normalize_en(a_en_val)} {normalize_hi(a_hi)}".strip(),
                    normalize_arabic(c_ar), normalize_en(c_en),
                ),
            )
            inserted += 1

        # Create FTS5 synchronization triggers matching AppDatabase._createFtsInfrastructure()
        cur.executescript(
            """
            CREATE TRIGGER IF NOT EXISTS trg_quotes_after_insert_fts
            AFTER INSERT ON quotes
            BEGIN
                DELETE FROM quotes_fts WHERE quote_id = NEW.id;
                INSERT INTO quotes_fts (
                    quote_id, search_text_ar, search_text_en,
                    author_search_ar, author_search_en,
                    category_search_ar, category_search_en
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
                DELETE FROM quotes_fts WHERE quote_id = NEW.id;
                INSERT INTO quotes_fts (
                    quote_id, search_text_ar, search_text_en,
                    author_search_ar, author_search_en,
                    category_search_ar, category_search_en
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
            """
        )

        cur.execute("PRAGMA user_version = 4;")
        conn.commit()
        integrity = [r[0] for r in cur.execute("PRAGMA integrity_check").fetchall()]
        fk_err = len(cur.execute("PRAGMA foreign_key_check").fetchall())
        ar_cnt = cur.execute("SELECT COUNT(*) FROM quotes WHERE original_language='ar' OR arabic_translation IS NOT NULL").fetchone()[0]
        en_cnt = cur.execute("SELECT COUNT(*) FROM quotes WHERE original_language='en' OR english_translation IS NOT NULL").fetchone()[0]
        hi_cnt = cur.execute("SELECT COUNT(*) FROM quotes WHERE original_language='hi' OR hindi_text IS NOT NULL").fetchone()[0]
        ind_cnt = cur.execute("SELECT COUNT(*) FROM quotes q JOIN authors a ON a.id=q.author_id WHERE a.nationality='Indian'").fetchone()[0]
        print(f"quotely_seed.db v3 BUILT: total={inserted}, AR={ar_cnt}, EN={en_cnt}, HI={hi_cnt}, IndianAuthors={ind_cnt}, integrity={integrity}, fk_errors={fk_err}")
    finally:
        conn.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
