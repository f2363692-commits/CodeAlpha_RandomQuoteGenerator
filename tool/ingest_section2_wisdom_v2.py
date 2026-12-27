#!/usr/bin/env python3
"""
Section 2 v2 — Classical Islamic sayings with MANDATORY citation (ar.wikiquote.org, CC BY-SA 4.0).

A saying is accepted into production ONLY if the Wikiquote page cites a concrete work for it
(<ref>…</ref> after a {{اقتباس|…}} template, or a `**` source line after a bullet). The cited
work (and volume/page when present) is stored in `book_title_ar` / `volume_page`.
Everything else is isolated in `assets/data/quarantined_wisdom.json` and never reaches the app.

Accepted records keep `attribution_status = 'attributed'`: the citation is recorded but the
primary text was NOT independently re-checked offline — the UI labels them «منسوب» (never
«موثّق»). Only the 15 hand-curated primary-book sayings are 'verified'.
"""

from __future__ import annotations

import json
import re
import sys
import urllib.parse
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import wikiquote_fetch as wf  # noqa: E402
from ingest_section2_wisdom_targets import SCHOLARS  # noqa: E402

OUT_FILE = Path("assets/raw_sources/wikiquote_islamic_wisdom_ar.json")
QUARANTINE = Path("assets/data/quarantined_wisdom.json")
BLOCKED = ("انظر أيضاً", "انظر أيضا", "مراجع", "وصلات خارجية", "مصادر", "منسوب", "مختلف", "عنه", "عن ", "حول")


def clean(raw: str) -> str:
    t = re.sub(r"<ref[^>]*>.*?</ref>", "", raw, flags=re.DOTALL | re.IGNORECASE)
    t = re.sub(r"<[^>]+>", "", t)
    for _ in range(3):
        t = re.sub(r"\{\{[^{}]*\}\}", "", t)
    t = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", t)
    t = re.sub(r"\[\[([^\]]+)\]\]", r"\1", t)
    t = t.replace("'''", "").replace("''", "")
    return re.sub(r"\s+", " ", t).strip().strip('"“”«»\' ')


def arabic_letters(s: str) -> int:
    return sum(1 for c in s if "\u0600" <= c <= "\u06FF")


def split_citation(cite: str) -> tuple[str, str | None]:
    """Returns (book_title, volume_page). Citation must name a work (>= 6 Arabic letters, no bare URL)."""
    c = clean(cite)
    c = re.sub(r"https?://\S+", "", c).strip(" -–—()[]")
    if arabic_letters(c) < 6:
        return "", None
    m = re.search(r"(\d+|[٠-٩]+)\s*[/:،,]\s*(\d+|[٠-٩]+)|(ج|جـ|صفحة|ص)\s*[\d٠-٩]+", c)
    return c, (m.group(0) if m else None)


def candidates(text: str):
    """Yield (quote_raw, citation_raw|None, section) for every quote on the page."""
    lines = text.splitlines()
    section, blocked = "", False
    i = 0
    n = len(lines)
    while i < n:
        s = lines[i].strip()
        if s.startswith("=="):
            section = s.strip("= ").strip()
            blocked = any(b in section for b in BLOCKED)
            i += 1
            continue
        if blocked:
            i += 1
            continue
        m = re.match(r"\{\{اقتباس\s*\|(.*?)\}\}(.*)$", s)
        if m:
            q, rest = m.group(1), m.group(2)
            cite = None
            blob = rest
            j = i + 1
            if "<ref" in rest:
                while "</ref>" not in blob and j < n:
                    blob += " " + lines[j]
                    j += 1
            elif j < n and lines[j].strip().startswith("<ref"):
                blob = lines[j]
                while "</ref>" not in blob and j + 1 < n:
                    j += 1
                    blob += " " + lines[j]
                j += 1
            rm = re.search(r"<ref[^>]*>(.*?)</ref>", blob, flags=re.DOTALL | re.IGNORECASE)
            if rm:
                cite = rm.group(1)
            yield q, cite, section
            i = max(j, i + 1)
            continue
        if s.startswith("* ") and not s.startswith("**"):
            cite = None
            rm = re.search(r"<ref[^>]*>(.*?)</ref>", s, flags=re.DOTALL | re.IGNORECASE)
            if rm:
                cite = rm.group(1)
            elif i + 1 < n and lines[i + 1].strip().startswith("**"):
                cite = lines[i + 1].strip().lstrip("*").strip()
            yield s[2:], cite, section
        i += 1


def main() -> int:
    seed = json.loads(Path("assets/data/islamic_seed.json").read_text(encoding="utf-8"))
    seen = {re.sub(r"[^\w]", "", s["saying_text_ar"]) for s in seed.get("islamic_sayings", [])}
    pages = wf.fetch_pages("ar.wikiquote.org", [s[0] for s in SCHOLARS])

    accepted, rejected = [], []
    next_id = 500101
    per_scholar: dict[str, int] = {}
    for title, sp_ar, sp_en, cat in SCHOLARS:
        page = pages[title]
        resolved = page["title"]
        url = f"https://ar.wikiquote.org/wiki/{urllib.parse.quote(resolved.replace(' ', '_'))}"
        if "{{مصدر" in page["text"][:400]:
            pass
        for q_raw, cite_raw, section in candidates(page["text"]):
            q = clean(q_raw)
            if len(q) < 20 or len(q) > 300 or arabic_letters(q) < 12 or any(b in q for b in ("http", "ويكي", "تصنيف:", "ملف:")):
                continue
            nk = re.sub(r"[^\w]", "", q)
            if nk in seen:
                continue
            seen.add(nk)
            book, vp = split_citation(cite_raw) if cite_raw else ("", None)
            rec = {
                "category_slug": cat, "saying_text_ar": q, "speaker_ar": sp_ar, "speaker_en": sp_en,
                "section": section, "wikiquote_page": url,
            }
            if not book:
                rec["reject_reason"] = "no_cited_work"
                rejected.append(rec)
                continue
            rec.update(
                id=next_id,
                book_title_ar=f"{book} — نقلًا عن ويكي الاقتباس العربية: {resolved} (CC BY-SA 4.0)",
                volume_page=vp or url,
                attribution_status="attributed",
                source_code="islamic_wisdom_classical_pd",
            )
            next_id += 1
            per_scholar[sp_en] = per_scholar.get(sp_en, 0) + 1
            accepted.append(rec)

    OUT_FILE.write_text(
        json.dumps(
            {"source": "ar.wikiquote.org (CC BY-SA 4.0) — cited sayings only", "count": len(accepted),
             "rejected_uncited": len(rejected), "sayings": accepted},
            ensure_ascii=False, indent=2,
        ),
        encoding="utf-8",
    )
    QUARANTINE.write_text(
        json.dumps(
            {"reason": "No cited work on the source page; attribution cannot be evidenced. Not shipped.",
             "count": len(rejected), "items": rejected},
            ensure_ascii=False, indent=2,
        ),
        encoding="utf-8",
    )
    print(f"accepted(cited)={len(accepted)} quarantined(uncited)={len(rejected)} per_scholar={per_scholar}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
