#!/bin/bash
# Fetch JingTan release calendar from XMeta API
# Usage: ./fetch-calendar.sh [pageSize]
# Output: JSON to stdout

PAGE_SIZE=${1:-20}

env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY \
  curl -s -X POST 'https://api.x-metash.cn/h5/news/launchCalendar/listAppNew' \
  -H 'Content-Type: application/json' \
  -d "{\"pageNum\":1,\"pageSize\":${PAGE_SIZE}}"
