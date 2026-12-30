#!/usr/bin/env bash
# Guloggratis Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/guloggratis/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.guloggratis.dk/annonce/135c9ca3-cdee-4d2c-a735-dfe16ed02ba4/engwe-n1-pro-carbonstel-centermotor-kun-lidt-brugt
