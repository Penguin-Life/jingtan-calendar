# Output Format Template

## Daily Digest Format

```
🐧 **鲸探新品发售日历 | YYYY.MM.DD-DD**

━━━━━━━━━━━━━━━━━━━━━━

**📅 M月D日 HH:MM**

**① 藏品名称** [emoji rating]
• IP: IP名称
• 发售价: ¥XX | 发行量: X,000
• 优先购: X,000份（条件描述）
• [有抽签购: 报名时间段]
• 子藏品地板价:
  - 子藏品A (XX%) — ¥XX.XX（在售X件，成交X件）
  - 子藏品B (XX%) — ¥XX.XX（在售X件，成交X件）
• 期望价值: ¥XX.XX → **回报 X.XXx**
• [recommendation emoji + text]

━━━━━━━━━━━━━━━━━━━━━━

**📊 回报总结**

| 藏品 | 发售价 | 地板价 | 回报倍数 | 建议 |
|------|--------|--------|----------|------|
| 名称 | ¥XX | ¥XX | X.XXx | emoji 建议 |

**🎯 重点提醒：**
[Highlight the best opportunity with specific actionable advice]
```

## Rating Emojis

| ROI Range | Emoji | Label |
|-----------|-------|-------|
| ≥ 5.0x | 🔥🔥🔥 | 暴利，必抢 |
| ≥ 3.0x | 🔥🔥🔥 | 强烈推荐 |
| ≥ 1.5x | 🔥 | 推荐参与 |
| ≥ 1.1x | ➡️ | 微利，可选 |
| < 1.1x | ⏭️ | 建议跳过 |
| < 1.0x | ⚠️ | 破发风险 |

## Guidelines

- Always show the math: `期望价值 = Σ(percentage × floorPrice)`
- Include secondary market liquidity indicators (在售/成交 counts)
- If `goodsMinPrice` is 0 or null, note "暂无挂单，无法估算"
- Highlight priority purchase conditions — users need to know if they qualify
- For lottery items, include registration deadlines
- End with a concrete action item: what to buy and when
