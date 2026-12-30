#!/usr/bin/env bash
# GoCar Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/gocar/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://gocar.be/fr/voitures/seat/leon/st-20-tdi-121000km-2023-garantie/id/5411927
