#!/usr/bin/env python3
"""
Section 1 v2 — Wikiquote ingestion with MANDATORY per-quote citations (CC BY-SA 4.0).

Rules (see docs/architecture/QUOTES_LIBRARY_AUDIT.md):
  * English: a quote is accepted only if a `**` bibliographic line (title/year) follows it,
    it sits outside Misattributed/Disputed/Unsourced/Attributed/"Quotes about" sections.
  * Hindi: only authors whose OWN language is Hindi/Awadhi/Braj (Devanagari is the original).
    Hindi renderings of Bengali/English/Sanskrit authors are translations -> never stored as
    originals. Couplets (dohas) without a cited work are kept as `attributed`; prose without
    a citation is rejected. Pages tagged {{स्रोतहीन}} (unsourced) are rejected entirely.
  * The 118 audited base quotes are preserved untouched; the 43 quarantined are never added.
  * Every accepted quote gets its own `sources` row carrying the cited work.
Outputs: assets/data/quotes_seed.json (rebuilt), assets/data/quarantined_quotes_v2.json,
         assets/data/quotes_ingest_report_v2.json
"""

from __future__ import annotations

import json
import re
import sys
import urllib.parse
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import quote_targets as T  # noqa: E402
import wikiquote_fetch as wf  # noqa: E402

SEED = Path("assets/data/quotes_seed.json")
QUAR_OLD = Path("assets/data/quarantined_quotes.json")
QUAR_NEW = Path("assets/data/quarantined_quotes_v2.json")
REPORT = Path("assets/data/quotes_ingest_report_v2.json")

EN_BLOCK = (
    "misattributed", "disputed", "unsourced", "attributed", "quotes about", "about ", "see also",
    "external links", "references", "notes", "bibliography", "sources", "cast", "dialogue",
    "contemporaries", "quotes regarding", "regarding", "further reading", "on ", "tributes",
    "praise", "tribute", "comments", "critic", "assessment", "testimon", "eulog", "memoriam", "epitaph",
    "popular culture", "in fiction", "legacy", "reception", "characterization",
)
EN_STOP = {"the", "of", "and", "to", "a", "in", "is", "that", "it", "for", "be", "not", "i", "you", "we", "are", "with", "as", "on", "by", "our", "my", "his", "will", "can", "all", "who", "what", "this", "have", "but", "no", "if", "at", "or", "an", "one", "so", "from", "was"}
WEAK_CITE = ("variant", "misattributed", "disputed", "unsourced", "as quoted", "attributed")


def looks_english(q: str) -> bool:
    words = re.findall(r"[a-z']+", q.lower())
    if not words:
        return False
    hits = sum(1 for w in words if w in EN_STOP)
    return hits >= max(2, len(words) // 8)
HI_ALLOW = ("दोहे", "उक्ति", "सुभाषित", "विचार", "वचन", "कविता", "अनमोल", "उद्धरण", "कथन", "सूक्ति", "quotes", "पंक्ति", "पंक्तियाँ")
HI_DENY = ("जीवन", "परिचय", "बारे", "आलोचना", "विवाद", "कृतियाँ", "रचनाएँ", "सन्दर्भ", "बाहरी", "इन्हें भी", "स्रोत")

CAT_KW = {
    "science": ("science", "scientific", "experiment", "physics", "universe", "math", "research", "technology", "computer", "विज्ञान"),
    "education": ("learn", "education", "knowledge", "study", "teach", "student", "school", "book", "read", "शिक्षा", "ज्ञान", "विद्या"),
    "leadership": ("lead", "leader", "nation", "freedom", "justice", "duty", "service", "manage", "organization", "नेतृत्व", "कर्तव्य"),
    "success": ("success", "achieve", "goal", "dream", "work", "effort", "excellence", "discipline", "सफलता", "लक्ष्य", "कर्म", "परिश्रम"),
    "creativity": ("create", "creative", "imagination", "art", "design", "invent", "innovation", "beauty", "रचना", "कल्पना"),
    "courage": ("courage", "brave", "fear", "strength", "strong", "साहस", "निर्भय", "शक्ति"),
    "patience": ("patience", "patient", "persevere", "endure", "calm", "wait", "धैर्य", "सहनशीलता"),
    "happiness": ("happy", "happiness", "joy", "smile", "peace", "content", "सुख", "आनंद", "शांति"),
    "friendship": ("friend", "friendship", "companion", "trust", "मित्र", "दोस्त"),
    "love": ("love", "compassion", "kindness", "heart", "प्रेम", "करुणा"),
    "philosophy": ("truth", "mind", "soul", "thought", "reason", "virtue", "सत्य", "मन", "आत्मा"),
    "life": ("life", "live", "world", "time", "human", "जीवन", "संसार", "समय"),
}


def classify(text: str, default: str) -> str:
    low = text.lower()
    for cat, kws in CAT_KW.items():
        if any(k in low for k in kws):
            return cat
    return default


def clean(raw: str, keep_newlines: bool = False) -> str:
    t = re.sub(r"<ref[^>]*>.*?</ref>", "", raw, flags=re.DOTALL | re.IGNORECASE)
    t = re.sub(r"<ref[^/>]*/>", "", t, flags=re.IGNORECASE)
    t = re.sub(r"<br\s*/?>", "\n" if keep_newlines else " ", t, flags=re.IGNORECASE)
    t = re.sub(r"<[^>]+>", "", t)
    for _ in range(3):
        t = re.sub(r"\{\{[^{}]*\}\}", "", t)
    t = re.sub(r"\[\[[^\]|]+\|([^\]]+)\]\]", r"\1", t)
    t = re.sub(r"\[\[([^\]]+)\]\]", r"\1", t)
    t = re.sub(r"\[https?://[^\s\]]+\s+([^\]]+)\]", r"\1", t)
    t = re.sub(r"\[https?://[^\]]+\]", "", t)
    t = t.replace("'''", "").replace("''", "")
    if keep_newlines:
        t = "\n".join(re.sub(r"[ \t]+", " ", ln).strip() for ln in t.splitlines())
        t = re.sub(r"\n{2,}", "\n", t).strip()
    else:
        t = re.sub(r"\s+", " ", t).strip()
    return t.strip('"“”«»\' ')


def is_deva(s: str) -> bool:
    return sum(1 for c in s if "\u0900" <= c <= "\u097F") >= max(8, len(s) // 3)


def norm_key(s: str) -> str:
    return re.sub(r"[^\w]", "", s.lower())


def en_candidates(text: str):
    """Yield (quote, citation|None, heading) for English pages."""
    lines = text.splitlines()
    heading, blocked = "", False
    for i, line in enumerate(lines):
        s = line.strip()
        if s.startswith("=="):
            heading = s.strip("= ").strip()
            blocked = any(b in heading.lower() for b in EN_BLOCK)
            continue
        if blocked or not s.startswith("* ") or s.startswith("**"):
            continue
        cite = None
        j = i + 1
        while j < len(lines) and lines[j].strip().startswith("**"):
            raw = lines[j].strip().lstrip("*").strip()
            # a real bibliographic line: italic title or year, not a translation/comment
            if ("''" in raw or re.search(r"\b(1[5-9]\d\d|20[0-2]\d)\b", raw)) and not raw.lower().startswith(("as quoted", "attributed")):
                cite = clean(raw)
                break
            j += 1
        yield s[2:], cite, heading


def hi_candidates(text: str):
    """Yield (quote_with_newlines, citation|None, heading) for Hindi pages."""
    if "{{स्रोतहीन}}" in text[:300] or "{{सन्दर्भ रहित" in text[:300]:
        return
    heading, ok = "", False
    block: list[str] = []

    def flush():
        nonlocal block
        if block and ok:
            raw = "\n".join(block)
            cite = None
            m = re.search(r"<ref[^>]*>(.*?)</ref>", raw, flags=re.DOTALL | re.IGNORECASE)
            if m:
                cite = clean(m.group(1))
            lines = []
            for ln in block:
                ln = ln.strip()
                if ln.startswith("**"):
                    cite = cite or clean(ln.lstrip("*"))
                    continue
                ln = re.sub(r"^[*:#]+\s*", "", ln)
                lines.append(ln)
            q = clean("\n".join(lines), keep_newlines=True)
            q = "\n".join(l for l in q.splitlines() if not l.startswith("("))
            q = q.lstrip("; \n")
            m2 = re.search(r"\s*(?:--|—|–)\s*([^\n]{2,40})$", q)
            if m2:
                cite = cite or m2.group(1).strip()
                q = q[: m2.start()].rstrip()
            if q:
                yield_buf.append((q, cite, heading))
        block = []

    yield_buf: list[tuple[str, str | None, str]] = []
    for line in text.splitlines():
        s = line.strip()
        if s.startswith("=="):
            flush()
            heading = s.strip("= ").strip()
            ok = any(a in heading for a in HI_ALLOW) and not any(d in heading for d in HI_DENY)
            continue
        if not s:
            flush()
            continue
        if s.startswith(("{{", "[[चित्र", "[[श्रेणी", "<div", "</div", "__")):
            continue
        block.append(s)
    flush()
    yield from yield_buf


def main() -> int:
    seed = json.loads(SEED.read_text(encoding="utf-8"))
    base = [
        q for q in seed["quotes"]
        if not str(q.get("source_code", "")).startswith("wikiquote_")
        and not str(q.get("source_key", "")).startswith("wqsrc_")
    ]
    base_author_keys = {q.get("author_key") for q in base}
    quarantined = json.loads(QUAR_OLD.read_text(encoding="utf-8"))
    qlist = quarantined if isinstance(quarantined, list) else quarantined.get("quotes", [])
    quarantined_keys = {norm_key(q["original_text"]) for q in qlist if isinstance(q, dict) and q.get("original_text")}
    seen = {norm_key(q["original_text"]) for q in base}

    en_titles = [t[0] for t in T.EN_INDIAN + T.EN_INTL]
    hi_titles = [x for h in T.HI_ORIGINAL for x in h[0]]
    en_pages = wf.fetch_pages("en.wikiquote.org", en_titles)
    hi_pages = wf.fetch_pages("hi.wikiquote.org", hi_titles)

    stats: Counter[str] = Counter()
    rejected: list[dict] = []
    new_quotes: list[dict] = []
    new_sources: dict[str, dict] = {}
    authors: dict[str, dict] = {}
    base_by_name = {a["name_en"]: a for a in seed["authors"] if a.get("key") in base_author_keys}
    per_author: Counter[str] = Counter()
    CAP = 50

    def add(author, lang, text, cite, heading, host, page_title, status, cat, lic="cc_by_sa_4_0", url_override=None, rights=None):
        a_en, a_ar, a_hi, nat, def_cat = author
        nk = norm_key(text)
        if nk in quarantined_keys:
            stats["rejected_quarantined_match"] += 1
            return
        if nk in seen:
            stats["rejected_duplicate"] += 1
            return
        if per_author[a_en] >= CAP:
            stats["rejected_cap"] += 1
            return
        seen.add(nk)
        per_author[a_en] += 1
        url = url_override or f"https://{host}/wiki/{urllib.parse.quote(page_title.replace(' ', '_'))}"
        if a_en in base_by_name:
            ba = base_by_name[a_en]
            if not ba.get("nationality"):
                ba["nationality"] = nat
            if a_hi and not ba.get("name_hi"):
                ba["name_hi"] = a_hi
            authors.setdefault(a_en, {"key": ba["key"], "_existing": True})
        authors.setdefault(a_en, {
            "key": "wq_" + re.sub(r"[^a-z0-9]+", "_", a_en.lower()).strip("_"),
            "name_ar": a_ar, "name_en": a_en, "name_hi": a_hi, "nationality": nat,
            "source_reference": url,
        })
        src_name = cite if cite else f"{page_title} (Wikiquote {lang.upper()}) — traditional attribution"
        skey = "wqsrc_" + re.sub(r"[^a-z0-9]+", "_", (a_en + lang + src_name).lower())[:90] + f"_{len(new_sources)}"
        new_sources[skey] = {
            "key": skey,
            "source_name": f"{a_en}: {src_name}"[:240],
            "source_name_ar": f"{a_ar}: {src_name}"[:240],
            "source_url": url,
            "bibliographic_reference": (f"Cited on Wikiquote ({host}), page '{page_title}'. CC BY-SA 4.0. " if lic == "cc_by_sa_4_0" else f"{page_title}. ")
            + ("Cited work: " + cite if cite else "No cited work on page; traditional attribution."),
            "license_code": lic,
        }
        new_quotes.append({
            "original_text": text,
            "original_language": lang,
            "arabic_translation": None,
            "english_translation": None,
            "hindi_text": text if lang == "hi" else None,
            "translation_status": "native",
            "translator_attribution": None,
            "author_key": authors[a_en]["key"],
            "category_slug": cat,
            "source_key": skey,
            "attribution_status": status,
            "license_code": lic,
            "origin": "editorial",
            "original_work_rights": rights or "Quote text © its original author/PD per Wikiquote; page text CC BY-SA 4.0",
            "translation_rights": "N/A (original language)",
            "license_evidence": url,
            "has_citation": bool(cite),
            "author_nationality": nat,
        })
        stats[f"accepted_{lang}_{status}"] += 1

    # ---- English ----
    for t in T.EN_INDIAN + T.EN_INTL:
        title, a_en, a_ar, a_hi, nat, dcat = t
        page = en_pages[title]
        if not page["text"]:
            stats["en_pages_missing"] += 1
            rejected.append({"page": title, "reason": "page_missing_on_wikiquote"})
            continue
        for q_raw, cite, heading in en_candidates(page["text"]):
            q = clean(q_raw)
            if len(q) < 28 or len(q) > 300:
                stats["rejected_length"] += 1
                continue
            if is_deva(q) or sum(c.isascii() for c in q) < len(q) * 0.85 or any(b in q.lower() for b in ("isbn", "http", "category:", "file:", "wikiquote")):
                stats["rejected_script_or_noise"] += 1
                continue
            if not looks_english(q):
                stats["rejected_not_english_original"] += 1
                rejected.append({"author": a_en, "text": q, "reason": "not_english_text", "page": title})
                continue
            surname = a_en.replace("Jr.", "").split()[-1].lower() if " " in a_en else a_en.lower()
            if len(surname) > 3 and re.search(r"\b" + re.escape(surname) + r"\b", q.lower()):
                stats["rejected_mentions_author_third_person"] += 1
                rejected.append({"author": a_en, "text": q, "reason": "mentions_author_name", "page": title})
                continue
            if not cite or cite.lower().split(": ", 1)[-1].startswith(WEAK_CITE):
                stats["rejected_no_citation"] += 1
                rejected.append({"author": a_en, "text": q, "reason": "no_citation", "page": title})
                continue
            add((a_en, a_ar, a_hi, nat, dcat), "en", q, cite, heading, "en.wikiquote.org", page["title"], "verified", classify(q, dcat))

    # ---- Tagore: Stray Birds (1916, PD, translated by the author) ----
    sb = json.loads(Path("assets/raw_sources/tagore_stray_birds.json").read_text(encoding="utf-8"))
    sb_items = [i for i in sb["items"] if 30 <= len(i["text"]) <= 200]
    step = max(1, len(sb_items) // 50)
    tag = [t for t in T.EN_INDIAN if t[1] == "Rabindranath Tagore"][0]
    for it in sb_items[::step][:50]:
        add((tag[1], tag[2], tag[3], tag[4], tag[5]), "en", it["text"],
            f"Stray Birds (1916), aphorism {it['number']}", "Stray Birds", "en.wikisource.org", "Stray Birds",
            "verified", classify(it["text"], "literature"), lic="public_domain",
            url_override="https://en.wikisource.org/wiki/Stray_Birds",
            rights="Public Domain — Rabindranath Tagore (d. 1941); English text by the author, 1916")

    # ---- Vivekananda: Inspired Talks (1895, PD) ----
    viv = json.loads(Path("assets/raw_sources/vivekananda_inspired_talks.json").read_text(encoding="utf-8"))
    viv_items = [i for i in viv["items"] if not i["text"].endswith(". . .") and len(i["text"]) <= 210]
    viv_t = [t for t in T.EN_INDIAN if t[1] == "Swami Vivekananda"][0]
    for it in viv_items[:35]:
        add((viv_t[1], viv_t[2], viv_t[3], viv_t[4], viv_t[5]), "en", it["text"],
            it["source"], "Inspired Talks", "en.wikisource.org", "The Complete Works of Swami Vivekananda",
            "verified", classify(it["text"], "wisdom"), lic="public_domain",
            url_override=it["url"],
            rights="Public Domain — Swami Vivekananda (d. 1902); Complete Works Vol. 7")

    # ---- Arabic Primary PD Book (ar.wikisource.org: Al-Adab al-Kabir, Ibn al-Muqaffa') ----
    ak_path = Path("assets/raw_sources/ar_adab_kabir.json")
    if ak_path.exists():
        ak = json.loads(ak_path.read_text(encoding="utf-8"))
        for it in ak.get("items", []):
            add(("Ibn al-Muqaffa'", "عبد الله بن المقفع", None, "Arab Classical", it["category"]), "ar", it["text"],
                it["source_en"], "Wikisource PD", "ar.wikisource.org", it["source"],
                "verified", it["category"], lic="public_domain",
                url_override=it["url"],
                rights="Public Domain — Ibn al-Muqaffa' (d. 759 CE), Al-Adab al-Kabir (ar.wikisource.org)")

    # ---- Hindi Primary PD Books (hi.wikisource.org: Rahim 1926, Kabir 1918) ----
    hi_ws = json.loads(Path("assets/raw_sources/hi_wikisource_dohas.json").read_text(encoding="utf-8"))
    by_auth: dict[str, list[dict]] = {}
    for it in hi_ws["items"]:
        by_auth.setdefault(it["author_en"], []).append(it)
    for auth_name, items in by_auth.items():
        step = max(1, len(items) // 35)
        for it in items[::step][:35]:
            add((it["author_en"], it["author_ar"], it["author_hi"], "Indian", "wisdom"), "hi", it["text"],
                it["source"], "Wikisource PD", "hi.wikisource.org", it["source"],
                "verified", classify(it["text"], "wisdom"), lic="public_domain",
                url_override=it["url"],
                rights="Public Domain — Classical Hindi work (published 1918/1926 on hi.wikisource.org)")

    # ---- Hindi (authors writing in Hindi only) ----
    for titles, a_en, a_ar, a_hi, nat, dcat in T.HI_ORIGINAL:
        seen_pages = set()
        for title in titles:
            page = hi_pages[title]
            if not page["text"] or page["title"] in seen_pages:
                continue
            seen_pages.add(page["title"])
            if "{{स्रोतहीन}}" in page["text"][:300]:
                stats["hi_pages_unsourced_template"] += 1
                rejected.append({"page": page["title"], "reason": "hi_page_tagged_unsourced"})
                continue
            for q, cite, heading in hi_candidates(page["text"]):
                flat = q.replace("\n", " ")
                if len(flat) < 25 or len(flat) > 320 or not is_deva(flat):
                    stats["rejected_length_or_script"] += 1
                    continue
                first_tok = a_hi.split()[0] if a_hi else ""
                couplet = "\n" in q and bool(re.search(r"[।॥|]", q))
                about = first_tok and first_tok in flat and not couplet
                if about:
                    stats["rejected_about_author"] += 1
                    rejected.append({"author": a_en, "text": q, "reason": "text_is_about_the_author", "page": page["title"]})
                    continue
                if cite:
                    status = "verified"
                elif couplet:
                    status = "attributed"
                else:
                    stats["rejected_no_citation"] += 1
                    rejected.append({"author": a_en, "text": q, "reason": "prose_without_citation", "page": page["title"]})
                    continue
                add((a_en, a_ar, a_hi, nat, dcat), "hi", q, cite, heading, "hi.wikiquote.org", page["title"], status, classify(q, dcat))

    # ---- assemble seed ----
    used_author_keys = base_author_keys | {a["key"] for a in authors.values()}
    kept_authors = [a for a in seed["authors"] if a.get("key") in base_author_keys]
    kept_authors += [a for a in authors.values() if not a.get("_existing")]
    kept_sources = [s for s in seed["sources"] if not str(s.get("code", s.get("key", ""))).startswith(("wikiquote_", "wqsrc_"))]
    base_src_keys = {q.get("source_key") for q in base}
    kept_sources = [s for s in kept_sources if s.get("key") in base_src_keys or s.get("key") is None and not str(s.get("code", "")).startswith("wikiquote_")]
    kept_sources += list(new_sources.values())
    lic = list(seed["licenses"])
    if not any(l["code"] == "cc_by_sa_4_0" for l in lic):
        lic.append({"code": "cc_by_sa_4_0", "name": "Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)",
                    "url": "https://creativecommons.org/licenses/by-sa/4.0/", "allows_redistribution": True, "requires_attribution": True})
    seed["licenses"] = lic
    seed["authors"] = kept_authors
    seed["sources"] = kept_sources
    seed["quotes"] = base + new_quotes
    seed["dataset_version"] = "3.1-wikiquote-cited"
    SEED.write_text(json.dumps(seed, ensure_ascii=False, indent=2), encoding="utf-8")

    QUAR_NEW.write_text(json.dumps({"count": len(rejected), "items": rejected}, ensure_ascii=False, indent=2), encoding="utf-8")
    rep = {
        "base_preserved": len(base),
        "new_accepted": len(new_quotes),
        "total": len(base) + len(new_quotes),
        "stats": dict(sorted(stats.items())),
        "per_author": dict(per_author.most_common()),
    }
    REPORT.write_text(json.dumps(rep, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(rep, ensure_ascii=False)[:3000])
    return 0


if __name__ == "__main__":
    sys.exit(main())
