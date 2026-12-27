#!/usr/bin/env python3
"""Extracts public-domain works from Wikimedia Wikisource (cacheable, reproducible):
1. hi.wikisource.org: *Rahim Kavitavali — Dohe* (1926, PD) & *Kavita Kaumudi: Kabir* (1918, PD)
   -> saved to assets/raw_sources/hi_wikisource_dohas.json
2. en.wikisource.org: Swami Vivekananda *Inspired Talks* (1895/1908, PD)
   -> saved to assets/raw_sources/vivekananda_inspired_talks.json
"""

from __future__ import annotations

import html
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import wikiquote_fetch as wf  # noqa: E402

HI_OUT = Path("assets/raw_sources/hi_wikisource_dohas.json")
EN_OUT = Path("assets/raw_sources/vivekananda_inspired_talks.json")


def fetch_parsed_lines(host: str, title: str) -> list[str]:
    d = wf._api(host, {"action": "parse", "page": title, "prop": "text", "disablelimitreport": "1"})
    raw_html = d.get("parse", {}).get("text", {}).get("*", "")
    txt = html.unescape(re.sub(r"<[^>]+>", "\n", raw_html))
    return [re.sub(r"\s+", " ", ln).strip() for ln in txt.splitlines() if ln.strip()]


def extract_rahim() -> list[dict]:
    lines = fetch_parsed_lines("hi.wikisource.org", "रहीम-कवितावली/दोहे")
    out: list[dict] = []
    # Pair consecutive lines ending in ॥<digits>॥ (or । followed by ॥<digits>॥)
    i = 0
    while i < len(lines):
        ln = lines[i]
        m_end = re.search(r"॥\s*([०-९\d]+)\s*॥\s*$", ln)
        if m_end and i > 0 and ("।" in lines[i - 1] or "," in lines[i - 1]) and len(lines[i - 1]) >= 12:
            l1 = lines[i - 1]
            l2 = ln[: m_end.start()].strip() + "॥"
            num = m_end.group(1)
            text = f"{l1}\n{l2}"
            if 28 <= len(text) <= 220 and not any(x in text for x in ("[", "]", "Layout", "रहीम-कवितावली")):
                out.append({
                    "author_en": "Rahim",
                    "author_ar": "عبد الرحيم خان خانان",
                    "author_hi": "रहीम",
                    "text": text,
                    "source": f"Rahim Kavitavali (1926), Dohe, #{num}",
                    "url": "https://hi.wikisource.org/wiki/%E0%A4%B0%E0%A4%B9%E0%A5%80%E0%A4%AE-%E0%A4%95%E0%A4%B5%E0%A4%BF%E0%A4%A4%E0%A4%BE%E0%A4%B5%E0%A4%B2%E0%A5%80/%E0%A4%A6%E0%A5%8B%E0%A4%B9%E0%A5%87",
                })
        i += 1
    return out


def extract_kabir() -> list[dict]:
    lines = fetch_parsed_lines("hi.wikisource.org", "कविता-कौमुदी १/३ कबीर साहब")
    out: list[dict] = []
    # Numbered sakhi couplets look like "line1 ।\n line2 ॥ 12 ॥" or "line1 । line2 ॥"
    for i, ln in enumerate(lines):
        if "साखियाँ" in ln or len(out) >= 60:
            pass
        if ("।" in ln or "," in ln) and i + 1 < len(lines) and "॥" in lines[i + 1]:
            l1 = re.sub(r"^[\(\)\d०-९\s\.]+", "", ln).strip()
            l2 = re.sub(r"॥.*$", "॥", lines[i + 1]).strip()
            if 15 <= len(l1) <= 95 and 15 <= len(l2) <= 95 and not re.search(r"[a-zA-Z\[\]]", l1 + l2):
                out.append({
                    "author_en": "Kabir",
                    "author_ar": "كبير داس",
                    "author_hi": "कबीर",
                    "text": f"{l1}\n{l2}",
                    "source": "Kavita Kaumudi Vol. 1 (1918), Kabir Sakhiyan",
                    "url": "https://hi.wikisource.org/wiki/%E0%A4%95%E0%A4%B5%E0%A4%BF%E0%A4%A4%E0%A4%BE-%E0%A4%95%E0%A5%8C%E0%A4%AE%E0%A5%81%E0%A4%A6%E0%A5%80_%E0%A5%A7/%E0%A5%A9_%E0%A4%95%E0%A4%AC%E0%A5%80%E0%A4%B0_%E0%A4%B8%E0%A4%BE%E0%A4%B9%E0%A4%AC",
                })
    return out


def extract_vivekananda() -> list[dict]:
    d = wf._api(
        "en.wikisource.org",
        {
            "action": "query",
            "list": "allpages",
            "apprefix": "The Complete Works of Swami Vivekananda/Volume 7/Inspired Talks/",
            "aplimit": "50",
            "apnamespace": "0",
        },
    )
    titles = [x["title"] for x in d.get("query", {}).get("allpages", []) if x["title"].count("/") == 3]
    pages = wf.fetch_pages("en.wikisource.org", titles, batch=15)
    out: list[dict] = []
    for t in titles:
        wt = pages[t]["text"]
        # Strip header template & formatting
        body = re.sub(r"\{\{header[\s\S]*?\n\}\}", "", wt)
        body = re.sub(r"\{\{[^{}]*\}\}", "", body)
        body = re.sub(r"<[^>]+>", " ", body)
        body = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", body)
        body = re.sub(r"\[\[([^\]]+)\]\]", r"\1", body)
        body = body.replace("'''", "").replace("''", "")
        day = t.rsplit("/", 1)[-1]
        for para in body.split("\n\n"):
            p = re.sub(r"\s+", " ", para).strip()
            if p.startswith("(") or "1895" in p[:40] or p.isupper():
                continue
            # Clean standalone aphoristic paragraphs
            if 55 <= len(p) <= 230 and p[0].isupper() and p.endswith(".") and "Shankara" not in p and "Sanskrit" not in p:
                out.append({
                    "text": p,
                    "source": f"Complete Works of Swami Vivekananda, Vol. 7: Inspired Talks ({day}, 1895)",
                    "url": "https://en.wikisource.org/wiki/" + t.replace(" ", "_"),
                })
    return out


def main() -> int:
    rahim = extract_rahim()
    kabir = extract_kabir()
    hi_items = rahim + kabir
    HI_OUT.write_text(json.dumps({"count": len(hi_items), "rahim": len(rahim), "kabir": len(kabir), "items": hi_items}, ensure_ascii=False, indent=1), encoding="utf-8")
    viv = extract_vivekananda()
    EN_OUT.write_text(json.dumps({"count": len(viv), "items": viv}, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"HI WS: rahim={len(rahim)} kabir={len(kabir)} | EN WS Vivekananda={len(viv)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
