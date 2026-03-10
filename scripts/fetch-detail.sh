#!/bin/bash
# Fetch detail for a specific JingTan collectible
# Usage: ./fetch-detail.sh <item_id>
# Output: JSON to stdout

if [ -z "$1" ]; then
  echo "Usage: $0 <item_id>" >&2
  exit 1
fi

env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY \
  curl -s -X POST 'https://api.x-metash.cn/h5/news/launchCalendar/detailed' \
  -H 'Content-Type: application/json' \
  -d "{\"id\":$1}"
