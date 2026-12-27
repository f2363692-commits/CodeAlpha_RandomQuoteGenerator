#!/usr/bin/env python3
"""
Phase 1 Content Quality & Semantic Audit on `assets/db/quotely_seed.db`.
Checks attribution consistency, source URLs, bibliographic references, license fields,
script-to-language alignment, and near/semantic duplicates.
"""

from __future__ import annotations

import json
import re
import sqlite3
from collections import defaultdict
from pathlib import Path

DB_PATH = Path("assets/db/quotely_seed.db")
OUT_MD = Path("docs/quotes/CONTENT_QUALITY_AUDIT_V9.md")
OUT_JSON = Path("assets/data/content_quality_audit_v9.json")


def tokenize(text: str) -> set[str]:
    t = re.sub(r"[\u064B-\u065F\u0670]", "", text.lower())
    t = re.sub(r"[^\w\u0600-\u06FF\u0900-\u097F]+", " ", t)
    return {w for w in t.split() if len(w) > 2}


def main() -> int:
    conn = sqlite3.connect(str(DB_PATH))
    cur = conn.cursor()

    rows = cur.execute("""
        SELECT q.id, q.original_text, q.original_language, q.attribution_status,
               q.original_work_rights, q.translation_rights, q.license_evidence,
               a.name_en, s.source_name, s.source_url, s.bibliographic_reference, l.code
        FROM quotes q
        JOIN authors a ON a.id = q.author_id
        LEFT JOIN sources s ON s.id = q.source_id
        JOIN licenses l ON l.id = q.license_id
    """).fetchall()

    issues = {
        "p0_critical": [],
        "p1_high": [],
        "p2_medium": [],
        "p3_low": [],
    }

    by_lang_tokens: dict[str, list[tuple[int, str, str, set[str]]]] = defaultdict(list)

    for qid, text, lang, attr, owr, trr, lic_ev, author, sname, surl, sbib, lcode in rows:
        # 1. Script vs original_language check
        has_ar = bool(re.search(r"[\u0600-\u06FF]", text))
        has_hi = bool(re.search(r"[\u0900-\u097F]", text))
        has_lat = bool(re.search(r"[a-zA-Z]", text))
        if lang == "ar" and not has_ar:
            issues["p1_high"].append({"id": qid, "issue": "ar_missing_arabic_script", "preview": text[:60]})
        elif lang == "hi" and not has_hi:
            issues["p1_high"].append({"id": qid, "issue": "hi_missing_devanagari", "preview": text[:60]})
        elif lang == "en" and not has_lat:
            issues["p1_high"].append({"id": qid, "issue": "en_missing_latin", "preview": text[:60]})

        # 2. Source & URL checks
        if not sname or not surl:
            issues["p1_high"].append({"id": qid, "issue": "missing_source_or_url", "author": author})
        if not sbib:
            issues["p2_medium"].append({"id": qid, "issue": "missing_bibliographic_ref", "author": author})
        if not owr.strip() or not trr.strip() or not lic_ev.strip():
            issues["p2_medium"].append({"id": qid, "issue": "missing_rights_metadata", "author": author})

        # 3. Verified without source_url
        if attr == "verified" and (not surl or not lic_ev.strip()):
            issues["p0_critical"].append({"id": qid, "issue": "verified_without_evidence", "author": author})

        toks = tokenize(text)
        if len(toks) >= 5:
            by_lang_tokens[lang].append((qid, author, text, toks))

    # 4. Semantic / high-overlap duplicate detection (Jaccard >= 0.85 within same language)
    semantic_dups = []
    for lang, items in by_lang_tokens.items():
        # Bucket by sorted first-2-longest tokens for O(N) candidate check
        buckets: dict[str, list[tuple[int, str, str, set[str]]]] = defaultdict(list)
        for item in items:
            top = sorted(item[3], key=lambda x: (-len(x), x))[:2]
            for k in top:
                buckets[k].append(item)
        seen_pairs = set()
        for cand_list in buckets.values():
            if len(cand_list) < 2 or len(cand_list) > 40:
                continue
            for i in range(len(cand_list)):
                id1, a1, t1, s1 = cand_list[i]
                for j in range(i + 1, len(cand_list)):
                    id2, a2, t2, s2 = cand_list[j]
                    pair = (min(id1, id2), max(id1, id2))
                    if pair in seen_pairs:
                        continue
                    inter = len(s1 & s2)
                    union = len(s1 | s2)
                    if union > 0 and (inter / union) >= 0.85:
                        seen_pairs.add(pair)
                        semantic_dups.append({
                            "lang": lang,
                            "id1": id1,
                            "id2": id2,
                            "jaccard": round(inter / union, 3),
                            "text1": t1[:80],
                            "text2": t2[:80],
                        })

    summary = {
        "total_audited": len(rows),
        "p0_critical": len(issues["p0_critical"]),
        "p1_high": len(issues["p1_high"]),
        "p2_medium": len(issues["p2_medium"]),
        "semantic_near_duplicates_ge_085": len(semantic_dups),
        "sample_p1": issues["p1_high"][:10],
        "sample_semantic_dups": semantic_dups[:15],
    }

    OUT_JSON.write_text(json.dumps(summary, ensure_ascii=False, indent=2), encoding="utf-8")

    md = [
        "# Quotely — Content Quality & Semantic Audit (v9)",
        "",
        f"- **Total Audited Quotes:** `{len(rows)}`",
        f"- **P0 Critical (verified without evidence):** `{len(issues['p0_critical'])}`",
        f"- **P1 High (script/source/URL issues):** `{len(issues['p1_high'])}`",
        f"- **P2 Medium (missing bib/rights):** `{len(issues['p2_medium'])}`",
        f"- **Semantic Near-Duplicates (Jaccard >= 0.85):** `{len(semantic_dups)}`",
        "",
        "## Sample Semantic Near-Duplicates",
        "",
    ]
    for d in semantic_dups[:15]:
        md.append(f"- `[{d['lang']}]` ({d['id1']} vs {d['id2']}, J={d['jaccard']}): `{d['text1']}` / `{d['text2']}`")
    OUT_MD.write_text("\n".join(md) + "\n", encoding="utf-8")

    print(json.dumps({k: v for k, v in summary.items() if k != "sample_semantic_dups"}, indent=2))
    print(f"Semantic near-duplicates found: {len(semantic_dups)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
