#!/usr/bin/env bash
# Guloggratis Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/guloggratis/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.guloggratis.dk/annonce/725ecc01-5d7b-4020-b9fb-c3c0de7126f7/dame-cykel
