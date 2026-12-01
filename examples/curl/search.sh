#!/usr/bin/env bash
# Guloggratis Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/guloggratis/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=cykel
