---
type: Table Context
title: "your-project-id.kc_context_demo.customers"
description: "1行1顧客の顧客テーブル。社員アカウントの判定に使う。"
resource: "projects/your-project-id/locations/asia-northeast1/entryGroups/@bigquery/entries/bigquery.googleapis.com/projects/your-project-id/datasets/kc_context_demo/tables/customers"
tags:
  - bigquery
  - table-context
extra:
  resource:
    parent: assets/bigquery/your-project-id/kc_context_demo
---
# `your-project-id.kc_context_demo.customers`

## Table Overview & Grain
- **Physical Table:** `your-project-id.kc_context_demo.customers`
- **Primary Key / Grain:** `customer_id` - 1行1顧客。

## Key Columns & Business Semantics

| Column | Type | Business Meaning & Rules |
| :--- | :--- | :--- |
| `customer_id` | `STRING` | 顧客 ID。 |
| `signup_date` | `DATE` | 会員登録日（日本時間）。 |
| `plan` | `STRING` | `free` / `premium`。 |
| `is_internal` | `BOOL` | 社員アカウント。社員の注文は売上 KPI から除外する。 |

## Join Relationships
- [`orders`](/assets/bigquery/your-project-id/kc_context_demo/orders.md) と `customers.customer_id = orders.customer_id` で結合する（一対多）。
