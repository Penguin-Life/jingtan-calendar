---
name: jingtan-calendar
description: "Fetch and analyze 鲸探 (JingTan/Whale Explorer) NFT release calendar with ROI prediction. Use when: (1) checking upcoming 鲸探 digital collectible releases, (2) analyzing expected return on new NFT drops by comparing issue price vs secondary market floor price, (3) building a daily NFT release digest with buy/skip recommendations. Triggers: 鲸探, jingtan, whale explorer, NFT calendar, digital collectible releases, 发售日历, 新品发售, 藏品分析."
---

# JingTan Calendar — 鲸探新品发售日历与回报分析

Fetch upcoming 鲸探 (Whale Explorer) digital collectible releases, calculate expected ROI
by comparing issue price against secondary market floor prices, and generate actionable
buy/skip recommendations.

## Data Source

All data comes from the XMeta API (public, no auth required):
- Base URL: `https://api.x-metash.cn`
- Protocol: POST with JSON body
- **Proxy bypass required**: All curl commands MUST use `env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY` prefix

## Workflow

### Step 1: Fetch Release Calendar

```bash
env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY \
  curl -s -X POST 'https://api.x-metash.cn/h5/news/launchCalendar/listAppNew' \
  -H 'Content-Type: application/json' \
  -d '{"pageNum":1,"pageSize":20}'
```

Response structure: see `references/api-schema.md` for full field definitions.

Key fields from each item in `data.list`:
- `id` — used for detail lookup
- `name` — collectible name
- `platformName` — filter for "鲸探" only
- `amount` — issue price (CNY)
- `publishNum` — total supply
- `sellTime` — sale datetime string
- `containArchiveList` — sub-collectible breakdown (may be partial; use detail API for full data)

### Step 2: Fetch Detail for Each Item

For each item with `platformName === "鲸探"`, fetch details:

```bash
env -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY \
  curl -s -X POST 'https://api.x-metash.cn/h5/news/launchCalendar/detailed' \
  -H 'Content-Type: application/json' \
  -d '{"id":ITEM_ID}'
```

Key fields from detail response `data`:
- `containArchiveList[]` — sub-collectibles with:
  - `archiveName` — sub-collectible name
  - `percentage` — probability % (integer, e.g. 50 means 50%)
  - `goodsMinPrice` — current floor price on secondary market (CNY)
  - `goodsSellNum` — number of listings
  - `goodsSoldNum` — number sold on secondary market
- `priorityPurchaseDesc` — priority purchase conditions
- `lotteryPurchaseDesc` — lottery purchase conditions

### Step 3: Calculate Expected ROI

For each collectible:

```
expected_value = Σ (percentage/100 × goodsMinPrice) for each sub-collectible
roi_multiplier = expected_value / issue_price
```

### Step 4: Generate Report

Format the output as a structured daily digest. See `references/output-format.md` for the template.

Classification:
- 🔥🔥🔥 ROI ≥ 3.0x — "强烈推荐，必抢"
- 🔥 ROI ≥ 1.5x — "推荐参与"
- ⏭️ ROI under 1.5x — "建议跳过"

Include in each entry:
1. Name, IP/brand, date & time
2. Issue price, supply
3. Priority/lottery purchase conditions
4. Sub-collectible floor prices with probabilities
5. Expected value calculation
6. ROI multiplier and recommendation

End with a summary table: name | issue price | floor price | ROI | recommendation.

## OpenClaw Cron Integration

To set up as a daily automated job in OpenClaw:

```json
{
  "name": "鲸探新品发售日历",
  "schedule": { "kind": "cron", "expr": "10 0 * * *", "tz": "Asia/Shanghai" },
  "sessionTarget": "isolated",
  "payload": {
    "kind": "agentTurn",
    "message": "Execute the jingtan-calendar skill: fetch the release calendar, analyze ROI for all 鲸探 items, and generate the daily digest.",
    "timeoutSeconds": 120
  },
  "delivery": { "mode": "announce" }
}
```

## Troubleshooting

- **Empty response or timeout**: XMeta API may rate-limit. Wait 60s and retry.
- **`goodsMinPrice` is 0 or null**: Sub-collectible has no secondary market listings yet. Note this in the report as "暂无挂单" and exclude from ROI calculation.
- **Proxy errors**: Ensure ALL curl commands use the `env -u HTTP_PROXY ...` prefix. The API blocks requests routed through certain proxies.
