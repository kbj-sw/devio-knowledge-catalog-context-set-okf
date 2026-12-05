---
type: Concept
title: "純売上"
description: "完了した注文の税抜金額の合計。テスト注文と社員アカウントの注文は含めない。"
tags:
  - concept
  - kpi
extra:
  resource:
    parent: documents/concepts
---
# 純売上

## Definition
社内で「売上」「純売上」と言った場合は、完了した注文の**税抜**金額の合計を指します。

## Calculation / SQL Rule
- **Formula / Filter:** `SUM(amount_jpy) * 100 / 110`（`amount_jpy` は税込・税率10%）
- **Filter:** `status = 'completed' AND is_test = FALSE AND customers.is_internal = FALSE`
- **Period:** 日付・月は日本時間で区切る（`DATE(order_ts, 'Asia/Tokyo')`）
- **Governing Tables:** [`your-project-id.kc_context_demo.orders`](/assets/bigquery/your-project-id/kc_context_demo/orders.md)、[`your-project-id.kc_context_demo.customers`](/assets/bigquery/your-project-id/kc_context_demo/customers.md)

## Edge Cases & Exclusions
- `cancelled` と `refunded` の注文は含めない。
- テスト注文（`is_test = TRUE`）と社員アカウント（`is_internal = TRUE`）の注文は含めない。
