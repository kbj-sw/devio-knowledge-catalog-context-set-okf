---
type: Context Set
title: "EC 売上分析コンテキスト"
description: "EC サイトの注文テーブル orders と顧客テーブル customers（your-project-id.kc_context_demo）で、純売上・リピート率などの社内 KPI を集計するための業務定義集。純売上の計算式（税抜・完了注文のみ）、テスト注文と社員アカウントの除外、日本時間での月の区切り方、検証済み SQL を含む。"
---
# EC 売上分析コンテキスト

EC サイトの売上 KPI を BigQuery で集計するときの業務ルールをまとめたコンテキストセットです。

`orders.customer_id` → `customers.customer_id`（多対一）で結合します。

## Contents

| Entry | Summary |
| :--- | :--- |
| [Data Assets](/assets.md) | 注文テーブルと顧客テーブルの説明と注意点 |
| [Business Documents & Concepts](/documents.md) | 純売上・リピート率の定義と集計ルール |
