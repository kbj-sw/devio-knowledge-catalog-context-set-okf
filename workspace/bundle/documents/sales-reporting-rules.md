---
type: Knowledge Base
title: "売上集計の共通ルール"
description: "売上 KPI を集計するときに必ず守る日付の区切りと除外条件。"
tags:
  - policy
extra:
  resource:
    parent: documents
---
# 売上集計の共通ルール

- 日付・月・週はすべて日本時間（Asia/Tokyo）で区切る。`order_ts` は UTC で保存されているため、`DATE(order_ts, 'Asia/Tokyo')` に変換する。
- 金額は税抜で報告する。`amount_jpy` は税込（税率10%）なので `* 100 / 110` で税抜にする。
- テスト注文（`orders.is_test = TRUE`）と社員アカウント（`customers.is_internal = TRUE`）の注文は、すべての売上 KPI から除外する。
