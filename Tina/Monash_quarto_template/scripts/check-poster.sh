#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
quarto render template.qmd
if command -v pdfinfo >/dev/null 2>&1; then
  pages=$(pdfinfo template.pdf | awk '/^Pages:/ {print $2}')
  echo "Poster PDF pages: $pages"
  if [[ "$pages" != "1" ]]; then
    echo "WARNING: Expected one poster page; review content overflow." >&2
    exit 1
  fi
fi
