#!/usr/bin/env bash
set -euo pipefail
: "${MUAPI_API_KEY:?Set MUAPI_API_KEY first}"
curl --fail-with-body -sS -X POST https://api.muapi.ai/api/v1/ai-video-effects \
  -H "Content-Type: application/json" \
  -H "x-api-key: $MUAPI_API_KEY" \
  -d '{"image_url": "https://example.com/replace-with-your-image.jpg", "name": "Cakeify", "prompt": "a ceramic mug on a kitchen counter", "aspect_ratio": "9:16", "resolution": "480p", "quality": "medium", "duration": 5}'
