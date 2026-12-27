#!/usr/bin/env python3
"""
Acquires VERIFIED_PRIMARY classical Arabic wisdom aphorisms from Ibn al-Muqaffa's
*Al-Adab al-Kabir* (الأدب الكبير، ت 142 هـ / 759م) via Arabic Wikisource (Public Domain).
Output: assets/raw_sources/ar_adab_kabir.json
"""

from __future__ import annotations

import html
import json
import re
import sys
import urllib.parse
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import wikiquote_fetch as wf  # noqa: E402

OUT = Path("assets/raw_sources/ar_adab_kabir.json")
CHAPTERS = [
    ("الأدب الكبير/القسم الثاني/في معاملة الأصدقاء", "في معاملة الأصدقاء", "friendship"),
    ("الأدب الكبير/القسم الأول/صحبة السلطان", "صحبة السلطان", "leadership"),
    ("الأدب الكبير/القسم الأول/آداب السلطان", "آداب السلطان", "wisdom"),
]


def parse_chapter(page: str) -> list[str]:
    d = wf._api(
        "ar.wikisource.org",
        {"action": "parse", "page": page, "prop": "text", "disablelimitreport": "1"},
    )
    raw = d.get("parse", {}).get("text", {}).get("*", "")
    txt = html.unescape(re.sub(r"<[^>]+>", "\n", raw))
    out: list[str] = []
    for ln in txt.splitlines():
        s = re.sub(r"\s+", " ", ln).strip()
        s = re.sub(r"\[\s*\d+\s*\]", "", s).strip()
        if len(s) < 48 or len(s) > 260:
            continue
        if any(bad in s for bad in ("تصويبات", "مؤلف", "الأدب الكبير", "http", "ملاحظات", "←", "→")):
            continue
        if not s.endswith((".", "؟", "!")):
            continue
        # Must start cleanly (not mid-sentence continuation)
        if s[0] in ("و", "ف") and len(s) < 60:
            continue
        if sum(1 for c in s if "\u0600" <= c <= "\u06FF") < 25:
            continue
        out.append(s)
    return out


def main() -> int:
    records: list[dict] = []
    seen: set[str] = set()
    for page, chap, cat in CHAPTERS:
        url = "https://ar.wikisource.org/wiki/" + urllib.parse.quote(page.replace(" ", "_"))
        sents = parse_chapter(page)
        count_chap = 0
        for s in sents:
            k = re.sub(r"[^\w]", "", s)
            if k in seen:
                continue
            seen.add(k)
            records.append({
                "text": s,
                "chapter": chap,
                "category": cat,
                "source": f"الأدب الكبير لابن المقفع — {chap}",
                "source_en": f"Al-Adab al-Kabir (Ibn al-Muqaffa') — {chap}",
                "url": url,
            })
            count_chap += 1
            if count_chap >= 20:
                break
    OUT.write_text(
        json.dumps(
            {
                "work": "Al-Adab al-Kabir (Ibn al-Muqaffa', d. 759 CE)",
                "license": "Public Domain",
                "classification": "VERIFIED_PRIMARY",
                "count": len(records),
                "items": records,
            },
            ensure_ascii=False,
            indent=1,
        ),
        encoding="utf-8",
    )
    print(f"ADAB KABIR EXTRACTED: {len(records)} verified primary Arabic sayings")
    return 0


if __name__ == "__main__":
    sys.exit(main())
