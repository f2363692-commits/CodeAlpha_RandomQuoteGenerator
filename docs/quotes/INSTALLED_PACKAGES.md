# Quotely — Installed & Evaluated Flutter/Dart Packages

**Date:** 2026-12-12  
**Dart SDK Constraint:** `^3.11.5`

## 1. Installed Package

| Package | Version | License | Source | Purpose in Quotely |
|---|---|---|---|---|
| `http` | `^1.6.0` | BSD-3-Clause | `E:\.pub-cache` (official Dart team package) | Powers `DummyJsonQuoteAdapter`, `StoicQuoteAdapter`, `FavQsQotdAdapter`, and `HindiQuotesApiAdapter` in `lib/features/quotes/acquisition/online_quote_adapters.dart`. |

## 2. Evaluated & Not Installed Packages

| Package | Latest Version | SDK / License | Reason |
|---|---|---|---|
| `csv` | `8.1.0` | `^3.10.1` / MIT | Network `pub.dev` fetch blocked in this environment by TLS `PartialChain`; implemented pure-Dart `CsvQuoteDatasetParser` (RFC-4180) directly in `online_quote_adapters.dart` and verified via unit tests. |
| `awesome_quotes` | `0.0.3` | `^3.0.0` / MIT | Static English-only quotes without citations; unreachable via `dart pub` due to `pub.dev` TLS `PartialChain`; superseded by `quotable-io/data` (2,127 quotes) + live APIs. |
| `quotes_provider` | `1.0.2` | `>=3.1.0 <4.0.0` / NOASSERTION | Depends on `http` + suspended/unreliable APIs (`quotable.io`); replaced by our own `QuoteSourceAdapter` layer. |
| `simple_quotes_plus` | `1.0.1` | `^3.6.1` | Small hardcoded motivational/love list without attribution metadata. |
| `daily_quotes` | `0.0.1` | `>=3.0.0 <4.0.0` / MIT | Minimal hardcoded list without author/source provenance. |
| `sayings` | `0.0.6` | `^3.7.2` | GitHub repository `shichen437/sayings` returned HTTP 404; source uninspectable. |
| `quotesy` | `1.0.10` | `<3.0.0` / GPL-2.0 | Incompatible Dart 2 SDK constraint + GPL-2.0 copyleft license. |
| `quotes` / `quotable` / `quotable_flutter` / `quoter` | `0.0.1`–`0.0.2` | `<3.0.0` | Incompatible Dart 2 SDK constraints (`>=2.1.0 <3.0.0`, `>=2.12.0 <3.0.0`). |
