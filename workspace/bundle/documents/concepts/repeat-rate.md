---
type: Concept
title: "リピート率"
description: "対象月に完了注文が2件以上ある顧客数を、完了注文が1件以上ある顧客数で割った値。"
tags:
  - concept
  - kpi
extra:
  resource:
    parent: documents/concepts
---
# リピート率

## Definition
対象月（日本時間）に完了注文が2件以上ある顧客の割合です。初回購入日や過去月の購入は考慮しません。

## Calculation / SQL Rule
- **Formula:** `完了注文が2件以上の顧客数 / 完了注文が1件以上の顧客数`
- **Filter:** [純売上](/documents/concepts/net-sales.md)と同じく `status = 'completed' AND is_test = FALSE AND customers.is_internal = FALSE`
- **Period:** `DATE(order_ts, 'Asia/Tokyo')` で対象月を区切る
- **Governing Tables:** [`your-project-id.kc_context_demo.orders`](/assets/bigquery/your-project-id/kc_context_demo/orders.md)
