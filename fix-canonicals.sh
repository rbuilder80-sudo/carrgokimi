#!/usr/bin/env bash
# Run from the repo root. Fixes canonical tags to use trailing-slash URLs
# (GitHub Pages 301s /page -> /page/ — canonicals must match the final URL).
set -e
find . -name "*.html" -not -path "./redirects/*" -print0 | while IFS= read -r -d "" f; do
  # add trailing slash to canonical hrefs that end in a path segment (skip root "/")
  sed -i -E 's#(<link rel="canonical" href="https://www\.carrgo\.co\.uk/[^"?#]*[^/"])(" */?>)#\1/\2#g' "$f"
done
echo "Canonicals updated."
