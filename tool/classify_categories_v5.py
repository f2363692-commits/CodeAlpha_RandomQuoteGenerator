#!/usr/bin/env python3
"""
Phase 3 & 4: Hierarchical Multilingual Category Taxonomy & Semantic Multi-Label Classification.
Upgrades `assets/data/quotes_seed.json` with:
  - Parent & Subcategory hierarchy (AR, EN, HI names + descriptions + icons + sort_order)
  - Multi-label `category_links` per quote with confidence, assignment_method, and review_status
  - Zero fabricated quotes or text edits.
"""

from __future__ import annotations

import json
import re
from collections import Counter
from pathlib import Path

SEED_JSON = Path("assets/data/quotes_seed.json")
REPORT_OUT = Path("assets/data/category_classification_report.json")

TAXONOMY = [
    # 7 Parent Categories
    {
        "slug": "wisdom",
        "name_ar": "الحكمة",
        "name_en": "Wisdom",
        "name_hi": "ज्ञान और विवेक",
        "description_ar": "خلاصة التجارب الإنسانية والتبصّر في شؤون الحياة.",
        "description_en": "Timeless insights, discernment, and practical life wisdom.",
        "description_hi": "जीवन के अनुभवों और गहन विवेक से प्राप्त अनमोल विचार।",
        "icon": "auto_awesome",
        "parent_slug": None,
        "sort_order": 1,
    },
    {
        "slug": "philosophy",
        "name_ar": "الفلسفة والفكر",
        "name_en": "Philosophy",
        "name_hi": "दर्शन और विचार",
        "description_ar": "تأملات في الوجود والعقل والحقيقة والقيم الإنسانية.",
        "description_en": "Reflections on existence, reason, truth, and human values.",
        "description_hi": "अस्तित्व, तर्क, सत्य और मानवीय मूल्यों पर दार्शनिक चिंतन।",
        "icon": "psychology",
        "parent_slug": None,
        "sort_order": 2,
    },
    {
        "slug": "life",
        "name_ar": "الحياة",
        "name_en": "Life",
        "name_hi": "जीवन",
        "description_ar": "نظرات في مسيرة الحياة وتقلباتها ومعانيها اليومية.",
        "description_en": "Perspectives on living, resilience, time, and human experience.",
        "description_hi": "जीवन की यात्रा, समय और मानवीय अनुभवों पर विचार।",
        "icon": "spa",
        "parent_slug": None,
        "sort_order": 3,
    },
    {
        "slug": "education",
        "name_ar": "المعرفة والتعليم",
        "name_en": "Knowledge & Education",
        "name_hi": "ज्ञान और शिक्षा",
        "description_ar": "طلب العلم والتعلّم المستمر وبناء العقل.",
        "description_en": "Pursuit of knowledge, study, teaching, and lifelong learning.",
        "description_hi": "विद्या, अध्ययन और निरंतर सीखने की प्रेरणा।",
        "icon": "school",
        "parent_slug": None,
        "sort_order": 4,
    },
    {
        "slug": "literature",
        "name_ar": "الأدب",
        "name_en": "Literature",
        "name_hi": "साहित्य",
        "description_ar": "روائع النثر الأدبي والبلاغة والبيان العربي والعالمي.",
        "description_en": "Classical and modern literary prose, eloquence, and essays.",
        "description_hi": "शास्त्रीय और आधुनिक साहित्य, गद्य और अभिव्यक्ति।",
        "icon": "menu_book",
        "parent_slug": None,
        "sort_order": 5,
    },
    {
        "slug": "success",
        "name_ar": "النجاح والعمل",
        "name_en": "Success & Work",
        "name_hi": "सफलता और कर्म",
        "description_ar": "الاجتهاد والإتقان والقيادة وتحقيق الأهداف.",
        "description_en": "Diligence, mastery, purpose, and meaningful achievement.",
        "description_hi": "परिश्रम, कर्म, उद्देश्य और सार्थक सफलता।",
        "icon": "emoji_events",
        "parent_slug": None,
        "sort_order": 6,
    },
    {
        "slug": "love",
        "name_ar": "المحبة",
        "name_en": "Love & Relationships",
        "name_hi": "प्रेम और संबंध",
        "description_ar": "المودة والرحمة والصداقة والروابط الإنسانية.",
        "description_en": "Compassion, affection, friendship, and human bonds.",
        "description_hi": "प्रेम, करुणा, मित्रता और मानवीय संबंध।",
        "icon": "favorite",
        "parent_slug": None,
        "sort_order": 7,
    },
    # 12 Subcategories
    {
        "slug": "patience",
        "name_ar": "الصبر",
        "name_en": "Patience",
        "name_hi": "धैर्य",
        "description_ar": "الثبات والسكينة والتحمّل عند الشدائد.",
        "description_en": "Perseverance, composure, and endurance through trials.",
        "description_hi": "कठिनाइयों में धैर्य, संयम और स्थिरता।",
        "icon": "hourglass_empty",
        "parent_slug": "wisdom",
        "sort_order": 8,
    },
    {
        "slug": "ethics",
        "name_ar": "الأخلاق",
        "name_en": "Ethics & Virtue",
        "name_hi": "नैतिकता",
        "description_ar": "الصدق والأمانة والعدل ومكارم الأخلاق.",
        "description_en": "Integrity, honesty, justice, and moral character.",
        "description_hi": "ईमानदारी, सत्यनिष्ठा, न्याय और सदाचार।",
        "icon": "balance",
        "parent_slug": "philosophy",
        "sort_order": 9,
    },
    {
        "slug": "spirituality",
        "name_ar": "التأمل والروحانيات",
        "name_en": "Reflection & Spirituality",
        "name_hi": "चिंतन और आध्यात्म",
        "description_ar": "تزكية النفس والتأمل الروحي وصفاء القلب.",
        "description_en": "Inner reflection, spiritual clarity, and tranquility of heart.",
        "description_hi": "आत्मचिंतन, आध्यात्मिक शांति और मन की निर्मलता।",
        "icon": "self_improvement",
        "parent_slug": "philosophy",
        "sort_order": 10,
    },
    {
        "slug": "happiness",
        "name_ar": "السعادة",
        "name_en": "Happiness",
        "name_hi": "सुख और आनंद",
        "description_ar": "الرضا والبهجة والسلام النفسي.",
        "description_en": "Contentment, joy, and inner peace.",
        "description_hi": "संतोष, आनंद और मानसिक शांति।",
        "icon": "wb_sunny",
        "parent_slug": "life",
        "sort_order": 11,
    },
    {
        "slug": "science",
        "name_ar": "العلوم",
        "name_en": "Science",
        "name_hi": "विज्ञान",
        "description_ar": "البحث العلمي والتفكير المنهجي واكتشاف سنن الكون.",
        "description_en": "Scientific inquiry, discovery, and understanding nature.",
        "description_hi": "वैज्ञानिक दृष्टिकोण, खोज और प्रकृति की समझ।",
        "icon": "science",
        "parent_slug": "education",
        "sort_order": 12,
    },
    {
        "slug": "poetry",
        "name_ar": "الشعر",
        "name_en": "Poetry",
        "name_hi": "काव्य",
        "description_ar": "الأبيات الشعرية والدوها الهندية والقصائد الكلاسيكية.",
        "description_en": "Classical verses, Hindi dohas, and Arabic & world poetry.",
        "description_hi": "क्लासिकल कविता, दोहे और काव्य रचनाएँ।",
        "icon": "format_quote",
        "parent_slug": "literature",
        "sort_order": 13,
    },
    {
        "slug": "history",
        "name_ar": "التاريخ",
        "name_en": "History",
        "name_hi": "इतिहास",
        "description_ar": "العبر التاريخية وفلسفة العمران وتجارب الأمم.",
        "description_en": "Historical lessons, civilizations, and heritage.",
        "description_hi": "ऐतिहासिक अनुभव, सभ्यताएँ और विरासत।",
        "icon": "history_edu",
        "parent_slug": "literature",
        "sort_order": 14,
    },
    {
        "slug": "motivation",
        "name_ar": "التحفيز",
        "name_en": "Motivation",
        "name_hi": "प्रेरणा",
        "description_ar": "شحذ الهمة والمبادرة وبعث الأمل.",
        "description_en": "Inspiration, drive, and positive momentum.",
        "description_hi": "उत्साह, सकारात्मकता और आगे बढ़ने की प्रेरणा।",
        "icon": "bolt",
        "parent_slug": "success",
        "sort_order": 15,
    },
    {
        "slug": "leadership",
        "name_ar": "القيادة",
        "name_en": "Leadership",
        "name_hi": "नेतृत्व",
        "description_ar": "الحنكة والعدل والمسؤولية وإدارة الشأن العام.",
        "description_en": "Strategy, responsibility, governance, and guiding others.",
        "description_hi": "नेतृत्व, रणनीति, जिम्मेदारी और मार्गदर्शन।",
        "icon": "flag",
        "parent_slug": "success",
        "sort_order": 16,
    },
    {
        "slug": "courage",
        "name_ar": "الشجاعة",
        "name_en": "Courage",
        "name_hi": "साहस",
        "description_ar": "الإقدام ومواجهة التحديات بثبات.",
        "description_en": "Bravery, resilience, and standing firm against fear.",
        "description_hi": "निडरता, साहस और चुनौतियों का सामना।",
        "icon": "shield",
        "parent_slug": "success",
        "sort_order": 17,
    },
    {
        "slug": "creativity",
        "name_ar": "الإبداع",
        "name_en": "Creativity",
        "name_hi": "रचनात्मकता",
        "description_ar": "الخيال والابتكار والفن وتوليد الأفكار.",
        "description_en": "Imagination, art, originality, and innovation.",
        "description_hi": "कल्पना, कला, मौलिकता और नवाचार।",
        "icon": "palette",
        "parent_slug": "success",
        "sort_order": 18,
    },
    {
        "slug": "friendship",
        "name_ar": "الصداقة",
        "name_en": "Friendship",
        "name_hi": "मित्रता",
        "description_ar": "الوفاء والإخاء واختيار الصديق الصادق.",
        "description_en": "Loyalty, companionship, and true fellowship.",
        "description_hi": "वफादारी, साथ और सच्ची मित्रता।",
        "icon": "group",
        "parent_slug": "love",
        "sort_order": 19,
    },
]

SEMANTIC_RULES: list[tuple[str, tuple[str, ...], float]] = [
    ("patience", ("صبر", "صابر", "تأن", "حلم", "ذैर्य", "धैर्य", "सहन", "patience", "patient", "persevere", "endure", "wait"), 0.90),
    ("ethics", ("أخلاق", "خلق", "صدق", "أمانة", "عدل", "ظلم", "كذب", "नैतिक", "सत्य", "ईमान", "न्याय", "virtue", "honest", "integrity", "justice", "moral", "character", "ethics"), 0.88),
    ("spirituality", ("روح", "نفس", "تزكية", "قلب", "عبادة", "تقوى", "तप", "आत्मा", "भक्ति", "गुरु", "हरि", "प्रभु", "soul", "spirit", "meditation", "prayer", "peace within"), 0.86),
    ("science", ("علم", "علماء", "تجربة", "كون", "طبيعة", "فيزياء", "رياضيات", "विज्ञान", "खोज", "science", "scientific", "experiment", "universe", "physics", "theory", "research", "technology"), 0.90),
    ("education", ("تعلم", "تعليم", "مدرسة", "كتاب", "قراءة", "معلم", "دراسة", "विद्या", "शिक्षा", "ज्ञान", "पढ़", "learn", "education", "study", "teach", "student", "school", "book", "knowledge"), 0.88),
    ("history", ("تاريخ", "عمران", "أمم", "دولة", "حضارة", "قرون", "बदलाव", "इतिहास", "history", "civilization", "empire", "century", "ancient", "heritage"), 0.88),
    ("poetry", ("شعر", "قصيدة", "قافية", "بيت", "दोहा", "कविता", "poem", "poetry", "verse", "poet"), 0.92),
    ("leadership", ("قيادة", "قائد", "ملك", "سلطان", "سياسة", "حكم", "नीति", "नेतृत्व", "राजा", "lead", "leader", "leadership", "govern", "strategy", "command", "authority"), 0.88),
    ("courage", ("شجاع", "شجاعة", "خوف", "جرأة", "إقدام", "साहस", "निर्भय", "डर", "courage", "brave", "bravery", "fear", "fearless", "bold", "strength"), 0.88),
    ("creativity", ("إبداع", "ابتكار", "خيال", "فن", "جمال", "रचना", "कला", "कल्पना", "create", "creative", "creativity", "imagination", "art", "invent", "design", "original"), 0.88),
    ("friendship", ("صديق", "صداقة", "رفيق", "أخوة", "وفاء", "मित्र", "दोस्त", "मित्रता", "friend", "friendship", "companion", "ally", "brotherhood"), 0.90),
    ("love", ("حب", "محبة", "عشق", "ود", "رحمة", "प्रेम", "प्रीत", "करुणा", "दया", "love", "compassion", "kindness", "affection", "empathy"), 0.88),
    ("happiness", ("سعادة", "سعيد", "فرح", "سرور", "بهجة", "सुख", "आनंद", "खुशी", "happy", "happiness", "joy", "smile", "cheer", "contentment"), 0.88),
    ("success", ("نجاح", "ناجح", "عمل", "جهد", "إتقان", "هدف", "سعي", "सफलता", "कर्म", "परिश्रम", "लक्ष्य", "success", "succeed", "achieve", "work", "effort", "goal", "excellence"), 0.86),
    ("motivation", ("أمل", "همة", "عزيمة", "تفاؤل", "طموح", "प्रेरणा", "उत्साह", "हौसला", "hope", "inspire", "motivate", "dream", "ambition", "believe"), 0.84),
    ("philosophy", ("فلسفة", "فكر", "عقل", "وجود", "حقيقة", "منطق", "मन", "सत्य", "विचार", "philosophy", "reason", "truth", "thought", "mind", "existence", "meaning"), 0.84),
    ("literature", ("أدب", "بيان", "بلاغة", "كلمة", "كتابة", "साहित्य", "शब्द", "लेखन", "literature", "writing", "prose", "eloquence", "story"), 0.85),
    ("life", ("حياة", "دنيا", "عمر", "زمان", "يوم", "إنسان", "जीवन", "संसार", "समय", "ज़िंदगी", "life", "live", "living", "world", "time", "human"), 0.82),
]


def main() -> int:
    data = json.loads(SEED_JSON.read_text(encoding="utf-8"))
    data["categories"] = TAXONOMY

    valid_slugs = {c["slug"] for c in TAXONOMY}
    method_counts = Counter()
    review_counts = Counter()
    cat_counts = Counter()
    multi_label_count = 0

    for q in data["quotes"]:
        txt = q["original_text"]
        low = txt.lower()
        skey = q.get("source_key", "")
        orig_cat = q.get("category_slug", "wisdom")
        if orig_cat not in valid_slugs:
            orig_cat = "wisdom"

        links: dict[str, tuple[float, str]] = {}

        # 1. Author / Work contextual signals
        if "muqaddimah" in skey or "khaldun" in skey:
            links["history"] = (0.95, "author_work_context")
            links["philosophy"] = (0.88, "author_work_context")
        elif "tawq" in skey or "hazm" in skey:
            links["love"] = (0.95, "author_work_context")
            links["literature"] = (0.88, "author_work_context")
        elif "kabir" in skey or "poetrydb" in skey or "mutanabbi" in skey or "shawqi" in skey or "qabbani" in skey or "buhturi" in skey or "tammam" in skey or "imru" in skey:
            links["poetry"] = (0.94, "author_work_context")
            links["literature"] = (0.86, "author_work_context")
        elif "art_of_war" in skey or "sun_tzu" in skey:
            links["leadership"] = (0.95, "author_work_context")
            links["courage"] = (0.85, "author_work_context")
        elif "bacon" in skey or "emerson" in skey:
            links["philosophy"] = (0.90, "author_work_context")
            links["literature"] = (0.86, "author_work_context")
        elif "sayd" in skey or "adab" in skey or "kalila" in skey or "basri" in skey or "qayyim" in skey:
            links["wisdom"] = (0.92, "author_work_context")
            links["ethics"] = (0.84, "author_work_context")

        # 2. Semantic keyword/phrase rules
        for slug, kws, conf in SEMANTIC_RULES:
            if any(k in low for k in kws):
                prev = links.get(slug)
                if prev is None or conf > prev[0]:
                    links[slug] = (conf, "semantic_rules")

        # 3. Preserve existing editorial primary category if confident, else fallback
        if not links:
            links[orig_cat] = (0.72, "editorial_fallback")
        elif orig_cat != "wisdom" and orig_cat not in links:
            links[orig_cat] = (0.80, "editorial_primary")

        # Sort by confidence descending, keep top 3 distinct labels
        sorted_links = sorted(links.items(), key=lambda kv: (-kv[1][0], kv[0]))[:3]
        primary_slug = sorted_links[0][0]
        q["category_slug"] = primary_slug

        q_links = []
        for slug, (conf, method) in sorted_links:
            review_status = "approved" if conf >= 0.75 else "needs_review"
            q_links.append({
                "category_slug": slug,
                "confidence": round(conf, 2),
                "assignment_method": method,
                "review_status": review_status,
            })
            method_counts[method] += 1
            review_counts[review_status] += 1
            cat_counts[slug] += 1

        if len(q_links) > 1:
            multi_label_count += 1
        q["category_links"] = q_links

    # Verify no empty categories
    empty_cats = [c["slug"] for c in TAXONOMY if cat_counts[c["slug"]] == 0]
    SEED_JSON.write_text(json.dumps(data, ensure_ascii=False, indent=2), encoding="utf-8")

    report = {
        "total_quotes": len(data["quotes"]),
        "total_categories": len(TAXONOMY),
        "multi_label_quotes": multi_label_count,
        "empty_categories": empty_cats,
        "assignment_methods": dict(method_counts),
        "review_statuses": dict(review_counts),
        "category_link_counts": dict(cat_counts.most_common()),
    }
    REPORT_OUT.write_text(json.dumps(report, ensure_ascii=False, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
