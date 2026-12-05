---
type: Table Context
title: "your-project-id.kc_context_demo.orders"
description: "1行1注文の注文テーブル。純売上・リピート率の集計元。"
resource: "projects/your-project-id/locations/asia-northeast1/entryGroups/@bigquery/entries/bigquery.googleapis.com/projects/your-project-id/datasets/kc_context_demo/tables/orders"
tags:
  - bigquery
  - table-context
extra:
  resource:
    parent: assets/bigquery/your-project-id/kc_context_demo
  aspects:
    dataplex-types.global.queries:
      userManaged: true
      queries:
        - description: "2026年11月（日本時間）の純売上（税抜）。完了注文のみ、テスト注文と社員アカウントの注文を除外する。"
          sql: |-
            SELECT
              SUM(o.amount_jpy) * 100 / 110 AS net_sales_jpy
            FROM `your-project-id.kc_context_demo.orders` AS o
            JOIN `your-project-id.kc_context_demo.customers` AS c
              ON o.customer_id = c.customer_id
            WHERE o.status = 'completed'
              AND o.is_test = FALSE
              AND c.is_internal = FALSE
              AND DATE(o.order_ts, 'Asia/Tokyo') BETWEEN '2026-11-01' AND '2026-11-30'
          source: USER
          sqlDialect: GOOGLE_SQL
        - description: "2026年11月（日本時間）のリピート率。完了注文が2件以上の顧客数 ÷ 完了注文が1件以上の顧客数。テスト注文と社員アカウントを除外する。"
          sql: |-
            WITH monthly AS (
              SELECT o.customer_id, COUNT(*) AS completed_orders
              FROM `your-project-id.kc_context_demo.orders` AS o
              JOIN `your-project-id.kc_context_demo.customers` AS c
                ON o.customer_id = c.customer_id
              WHERE o.status = 'completed'
                AND o.is_test = FALSE
                AND c.is_internal = FALSE
                AND DATE(o.order_ts, 'Asia/Tokyo') BETWEEN '2026-11-01' AND '2026-11-30'
              GROUP BY o.customer_id
            )
            SELECT
              COUNTIF(completed_orders >= 2) / COUNT(*) AS repeat_rate
            FROM monthly
          source: USER
          sqlDialect: GOOGLE_SQL
---
# `your-project-id.kc_context_demo.orders`

## Table Overview & Grain
- **Physical Table:** `your-project-id.kc_context_demo.orders`
- **Primary Key / Grain:** `order_id` - 1行1注文。

## Key Columns & Business Semantics

| Column | Type | Business Meaning & Rules |
| :--- | :--- | :--- |
| `order_id` | `STRING` | 注文 ID。 |
| `customer_id` | `STRING` | 注文した顧客。`customers.customer_id` を参照する。 |
| `order_ts` | `TIMESTAMP` | 注文日時（UTC で保存）。社内の日付・月はすべて日本時間で区切るため、`DATE(order_ts, 'Asia/Tokyo')` に変換してから使う。 |
| `status` | `STRING` | `completed`（完了）/ `cancelled`（キャンセル）/ `refunded`（返金済み）。売上に数えるのは `completed` のみ。 |
| `amount_jpy` | `INT64` | 注文金額（円・**税込**、税率10%）。売上 KPI は税抜で報告する。 |
| `is_test` | `BOOL` | 動作確認用のテスト注文。KPI からは必ず除外する。 |

## Join Relationships
- [`customers`](/assets/bigquery/your-project-id/kc_context_demo/customers.md) と `orders.customer_id = customers.customer_id` で結合する（多対一）。

## Querying Rules & Caveats
- 月次集計は `DATE(order_ts, 'Asia/Tokyo')` で月を区切る。UTC のまま `EXTRACT(MONTH FROM order_ts)` で区切ると月初・月末の注文がずれる。
- テスト注文（`is_test = TRUE`）と社員アカウント（`customers.is_internal = TRUE`）の注文は売上 KPI から除外する。
- **Related Concepts:** [純売上](/documents/concepts/net-sales.md)、[リピート率](/documents/concepts/repeat-rate.md)
