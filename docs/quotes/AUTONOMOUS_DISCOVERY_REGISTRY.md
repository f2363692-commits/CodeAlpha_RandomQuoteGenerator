# Quotely — Autonomous Discovery Registry

**Date:** 2026-12-12  
**Project:** `E:\CodeAlpha_RandomQuoteGenerator`  
**Architecture:** Hybrid Offline-First (`quotely.db` + `islamic_library.db` + optional online `QuoteSyncService`)

## 1. Discovered & Evaluated Sources Summary

| Category | Source / Name | Origin | Languages | License | Status | Decision |
|---|---|---|---|---|---|---|
| Dataset | `ar_sayd_al_khatir` (Ibn al-Jawzi) | `ar.wikisource.org` | `ar` | Public Domain | `VERIFIED_PRIMARY` (`verified`) | **Integrated (+20)** |
| Dataset | `quotable-io/data` (`quotes.json`) | `github.com/quotable-io/data` | `en` | MIT | `ATTRIBUTED` (`attributed`) | **Integrated (+2,089)** |
| Dataset | `nkilm/hindi-quotes` (`hindiQuotes.js`) | `github.com/nkilm/hindi-quotes` | `hi` | MIT | `UNVERIFIED` (`unverified`) | **Integrated (+535)** |
| Dataset | `ar_adab_kabir` (Ibn al-Muqaffa') | `ar.wikisource.org` | `ar` | Public Domain | `VERIFIED_PRIMARY` (`verified`) | **Previously Integrated (+50)** |
| Dataset | `harbi/short-quotes` | GitHub | `ar`, `en` | None (`null`) | Unlicensed | **Rejected** |
| Dataset | `aeseas/arabic-quotes` | GitHub | `ar` | None (`null`) | Unlicensed | **Rejected** |
| Dataset | `JamesFT/Database-Quotes-JSON` | GitHub | `en` | None (`null`) | Unlicensed | **Rejected** |
| Dataset | `dwyl/quotes` | GitHub | `en` | GPL-2.0 | Copyleft incompatible | **Rejected** |
| Online API | DummyJSON Quotes API | `https://dummyjson.com/quotes/random` | `en` | MIT | HTTP 200 (1,454 quotes) | **Integrated (`DummyJsonQuoteAdapter`)** |
| Online API | Stoic Quotes API | `https://stoic.tekloon.net/stoic-quote` | `en` | Public API | HTTP 200 | **Integrated (`StoicQuoteAdapter`)** |
| Online API | FavQs QOTD | `https://favqs.com/api/qotd` | `en` | Public QOTD | HTTP 200 | **Integrated (`FavQsQotdAdapter`)** |
| Online API | Hindi Quotes API | `https://hindi-quotes.vercel.app/random` | `hi` | MIT | HTTP 200 | **Integrated (`HindiQuotesApiAdapter`)** |
| Online API | Advice Slip API | `https://api.adviceslip.com/advice` | `en` | Public API | HTTP 200 (no authors) | **Evaluated / Deferred** |
| Online API | Wikiquote MediaWiki API | `en/ar/hi.wikiquote.org/w/api.php` | `ar`, `en`, `hi` | CC BY-SA 4.0 | HTTP 200 (batch offline ETL) | **Used in ETL Pipeline** |
| Online API | Quotable API | `https://api.quotable.io/quotes/random` | `en` | MIT | HTTP 502 (expired TLS cert) | **Rejected (Offline Down)** |
| Online API | Quote Garden API | `https://quote-garden.onrender.com/...` | `en` | Unknown | HTTP 503 (Service Suspended) | **Rejected (Suspended)** |
| Online API | They Said So QOD | `https://quotes.rest/qod` | `en` | Commercial | HTTP 401 (Paid key required) | **Rejected (Auth Required)** |
| Online API | API Ninjas Quotes | `https://api.api-ninjas.com/v1/quotes` | `en` | Freemium | HTTP 400 (API key required) | **Rejected (Auth Required)** |
| Online API | ZenQuotes / Forismatic / RealInspire | Various | `en` | Mixed | Timeout / DNS 502 | **Rejected (Unreachable)** |
| Package | `http: ^1.6.0` | `pub.dev` / local pub cache | Dart | BSD-3-Clause | Compatible | **Installed & Integrated** |
| Package | `csv: ^8.1.0` | `pub.dev` | Dart | MIT | Blocked by machine `pub.dev` TLS `PartialChain` | **Replaced by `CsvQuoteDatasetParser`** |
| Package | `quotesy` / `quotes` / `quotable` | `pub.dev` | Dart | GPL-2.0 / Dart 2 | Outdated SDK `<3.0.0` or GPL-2.0 | **Rejected** |
