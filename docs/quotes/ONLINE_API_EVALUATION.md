# Quotely — Online Quote API Evaluation

**Date:** 2026-12-12  
**Verification Method:** Live HTTP requests from Python `requests` (`User-Agent: QuotelyApp/1.0`)

## 1. Live Test Results

| API | Endpoint Tested | Auth | Live Status | Languages | Attribution / Limits | Decision |
|---|---|---|---|---|---|---|
| **DummyJSON Quotes** | `https://dummyjson.com/quotes/random` & `?limit=3` | None | **HTTP 200 OK** | `en` (1,454 quotes) | Author + ID; MIT repo | **Integrated (`DummyJsonQuoteAdapter`)** |
| **Stoic Quotes API** | `https://stoic.tekloon.net/stoic-quote` | None | **HTTP 200 OK** | `en` | Author + quote | **Integrated (`StoicQuoteAdapter`)** |
| **FavQs QOTD** | `https://favqs.com/api/qotd` | None (for QOTD) | **HTTP 200 OK** | `en` | Author + tags + canonical URL | **Integrated (`FavQsQotdAdapter`)** |
| **Hindi Quotes API** | `https://hindi-quotes.vercel.app/random` | None | **HTTP 200 OK** | `hi` | Type + quote (no author; MIT `nkilm/hindi-quotes`) | **Integrated (`HindiQuotesApiAdapter`)** |
| **Advice Slip API** | `https://api.adviceslip.com/advice` | None | **HTTP 200 OK** | `en` | No author field | **Deferred** |
| **Wikiquote MediaWiki API** | `https://{ar,en,hi}.wikiquote.org/w/api.php` | None | **HTTP 200 OK** | `ar`, `en`, `hi` | CC BY-SA 4.0; used for batch ETL | **Used in Offline ETL** |
| **Quotable API** | `https://api.quotable.io/quotes/random` | None | **HTTP 502** (`x509: certificate has expired`) | `en` | Live API down | **Rejected (Use `quotable-io/data` offline instead)** |
| **Quote Garden** | `https://quote-garden.onrender.com/api/v3/quotes/random` | None | **HTTP 503** (`Service Suspended`) | `en` | Hosted service suspended | **Rejected** |
| **They Said So QOD** | `https://quotes.rest/qod?language=en` | API Key | **HTTP 401** (`Not authenticated`) | `en` | Paid key required | **Rejected** |
| **API Ninjas Quotes** | `https://api.api-ninjas.com/v1/quotes` | API Key | **HTTP 400** (`Missing API Key`) | `en` | Auth required | **Rejected** |
| **Quoterism** | `https://www.quoterism.com/api/quotes/random` | API Key | **HTTP 401** (`API key required`) | `en` | Auth required | **Rejected** |
| **ZenQuotes / Forismatic** | `zenquotes.io`, `api.forismatic.com` | None | **ReadTimeout** (8s–15s) | `en` | Unreachable in test window | **Rejected** |
| **RealInspire / ProgrammingQuotes / QAPI** | Various | None | **502 / 429 / 404** | `en` | Unstable/rate-limited/not found | **Rejected** |

## 2. Hybrid Offline-First Guarantee

- All 4 integrated adapters are **strictly optional** and invoked manually via `SettingsScreen` (`hybrid_quote_sync_tile`).
- Each synced quote is validated, deduplicated against normalized existing texts, and persisted locally in `quotely.db` (`quotes` + `quotes_fts` trigger sync) for full offline reading and search.
- If the device is offline or any API fails, `QuoteSyncService` retains partial successes and leaves all existing offline features completely unaffected.
