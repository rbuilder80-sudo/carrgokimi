# Carrgo SEO Indexing Fix — 2026-08-17

## What was wrong (from Google Search Console)

| Issue | apex property | www property | Root cause |
|---|---|---|---|
| Page with redirect | 23 | 62 | Sitemap + canonicals use non-trailing-slash URLs; GitHub Pages 301s /page -> /page/ |
| Not found (404) | 312 | 169 | Old site URLs (ports/, route-support/, *.html etc.) no longer exist, no redirects |
| Blocked 403 | 1 | 14 | Same old URLs (now return 404) |
| Excluded by noindex | 1 | 3 | /privacy, /terms — intentional; optional cleanup below |

## This package

1. `redirects/` — 367 folders, one per legacy URL, each an index.html with an
   instant meta-refresh + canonical + JS redirect to the closest matching new page.
   Deploy by copying the CONTENTS of `redirects/` into the repo root.
2. `sitemap.xml` — rebuilt with trailing-slash URLs (replace the repo's sitemap.xml).
3. `fix-canonicals.sh` — run once from the repo root to rewrite all canonical tags
   to trailing-slash form. Commit the result.
4. `redirect-map.csv` — the full old -> new mapping for review.

## Optional (recommended)
- Remove /privacy/ and /terms/ from the sitemap (they are noindex), OR remove their
  noindex meta tags — pick one, don't signal both.
- Add internal links with trailing slashes where convenient (low priority).

## After deploying
1. In Search Console (www property) -> Pages -> "Page with redirect" -> VALIDATE FIX
2. Same for "Not found (404)" and "Blocked due to access forbidden (403)"
3. Resubmit sitemap.xml (Sitemaps section)
4. URL Inspection -> Request indexing for the homepage and top service pages

Expect indexing to recover over 1-4 weeks.
