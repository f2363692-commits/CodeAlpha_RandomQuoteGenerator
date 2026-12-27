#!/usr/bin/env python3
"""Parses Tagore's *Stray Birds* (1916, translated by the author; public domain) from the
English Wikisource page transcriptions (cached by wikiquote_fetch) into numbered aphorisms.
Output: assets/raw_sources/tagore_stray_birds.json
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import wikiquote_fetch as wf  # noqa: E402

OUT = Path("assets/raw_sources/tagore_stray_birds.json")


def main() -> int:
    titles = [f"Page:Stray Birds.djvu/{i}" for i in range(13, 125)]
    pages = wf.fetch_pages("en.wikisource.org", titles, batch=25)
    body = ""
    for t in titles:
        txt = pages[t]["text"]
        if not txt:
            continue
        txt = re.sub(r"<noinclude>.*?</noinclude>", "", txt, flags=re.DOTALL)
        body += "\n" + txt
    parts = re.split(r"\{\{ph\|(\d+)\}\}", body)
    items = []
    for i in range(1, len(parts), 2):
        num = int(parts[i])
        raw = parts[i + 1]
        if "ppoem" in raw or "poem" in raw:
            continue  # dialogue/verse forms are skipped (kept intact in the source)
        t = re.sub(r"\{\{smallcaps\|([^}]*)\}\}", r"\1", raw)
        t = re.sub(r"\{\{[^{}]*\}\}", "", t)
        t = re.sub(r"<[^>]+>", "", t)
        t = re.sub(r"\s+", " ", t).strip()
        if t:
            items.append({"number": num, "text": t})
    OUT.write_text(json.dumps({"work": "Stray Birds (1916)", "count": len(items), "items": items}, ensure_ascii=False, indent=1), encoding="utf-8")
    print("aphorisms:", len(items), "max no:", max(i["number"] for i in items))
    return 0


if __name__ == "__main__":
    sys.exit(main())
