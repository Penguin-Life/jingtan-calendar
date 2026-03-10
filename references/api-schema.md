# XMeta API Schema Reference

## List Endpoint

`POST https://api.x-metash.cn/h5/news/launchCalendar/listAppNew`

### Request
```json
{"pageNum": 1, "pageSize": 20}
```

### Response
```json
{
  "code": 0,
  "msg": "success",
  "data": {
    "list": [
      {
        "id": 12345,
        "name": "藏品名称",
        "platformName": "鲸探",
        "platformLogo": "https://...",
        "amount": 60.00,
        "publishNum": 10000,
        "sellTime": "2026-03-10 12:00:00",
        "coverImage": "https://...",
        "status": 1,
        "containArchiveList": [
          {
            "archiveId": 111,
            "archiveName": "子藏品A",
            "percentage": 50,
            "goodsMinPrice": 120.00,
            "goodsSellNum": 45,
            "goodsSoldNum": 200
          }
        ],
        "priorityPurchaseDesc": "持有XX 3份可购买5份",
        "lotteryPurchaseDesc": "3/8 12:00 - 3/10 12:00报名",
        "sellStatus": 0
      }
    ],
    "total": 20,
    "pageNum": 1,
    "pageSize": 20
  }
}
```

### Key Fields

| Field | Type | Description |
|-------|------|-------------|
| `id` | int | Item ID for detail lookup |
| `name` | string | Collectible name |
| `platformName` | string | Platform name — filter for "鲸探" |
| `amount` | float | Issue price (CNY) |
| `publishNum` | int | Total supply |
| `sellTime` | string | Sale datetime (Beijing time) |
| `containArchiveList` | array | Sub-collectibles (may be incomplete in list view) |
| `priorityPurchaseDesc` | string | Priority purchase conditions |
| `lotteryPurchaseDesc` | string | Lottery purchase conditions (if any) |
| `sellStatus` | int | 0=upcoming, 1=on sale, 2=sold out |

---

## Detail Endpoint

`POST https://api.x-metash.cn/h5/news/launchCalendar/detailed`

### Request
```json
{"id": 12345}
```

### Response

Same structure as list item but with complete `containArchiveList` data.

### Sub-collectible Fields

| Field | Type | Description |
|-------|------|-------------|
| `archiveId` | int | Sub-collectible ID |
| `archiveName` | string | Sub-collectible name |
| `percentage` | int | Drop probability (e.g. 50 = 50%) |
| `goodsMinPrice` | float | Current floor price on secondary market |
| `goodsSellNum` | int | Number of active listings |
| `goodsSoldNum` | int | Total sold on secondary market |

### Notes

- `percentage` values across all sub-collectibles should sum to 100
- `goodsMinPrice` of 0 or null means no listings exist yet
- Some items have only 1 sub-collectible (100% probability = guaranteed)
- Floor prices update in real-time based on secondary market activity
