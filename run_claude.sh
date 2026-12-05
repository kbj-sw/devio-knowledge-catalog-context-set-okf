#!/usr/bin/env bash
# 同じ質問を Claude Code（ヘッドレス）に投げる。空のディレクトリで実行し、記事やバンドルを読めないようにする。
#   ./run_claude.sh without|with <出力名>   # with のときだけ Knowledge Catalog リモート MCP（読み取り系）を渡す
set -euo pipefail

MODE=$1
NAME=$2
HERE=$(cd "$(dirname "$0")" && pwd)
RUN_DIR=$(mktemp -d)

export CLOUDSDK_CORE_PROJECT=your-project-id
export ENABLE_CLAUDEAI_MCP_SERVERS=false

PROMPT='BigQuery の your-project-id.kc_context_demo データセットで、2026年11月の純売上とリピート率を集計してください。bq query コマンドで実行し、最後に使った SQL と結果を示してください。'

ARGS=(-p --setting-sources project --strict-mcp-config --output-format stream-json --verbose
  --no-session-persistence
  --disallowedTools Read Glob Grep WebFetch WebSearch Agent Write Edit
  --allowedTools "Bash(bq query:*)" "Bash(bq show:*)" "Bash(bq ls:*)" "Bash(bq head:*)")

if [ "$MODE" = "with" ]; then
  export KC_TOKEN=$(gcloud auth print-access-token)
  ARGS+=(--mcp-config "$HERE/mcp.json"
    --allowedTools mcp__knowledge-catalog__search_entries mcp__knowledge-catalog__lookup_context
    mcp__knowledge-catalog__lookup_entry mcp__knowledge-catalog__lookup_entry_links
    --append-system-prompt '社内の業務用語の定義は Knowledge Catalog に context set として登録されています。SQL を組む前に knowledge-catalog MCP サーバー（プロジェクト your-project-id、ロケーション asia-northeast1）で調べてください。')
fi

RAW="$HERE/results/raw/$NAME.jsonl"
mkdir -p "$HERE/results/raw"
(cd "$RUN_DIR" && claude "${ARGS[@]}" -- "$PROMPT" > "$RAW")
rmdir "$RUN_DIR" 2>/dev/null || true
mise exec -- python "$HERE/summarize_run.py" "$RAW" | tee "$HERE/results/$NAME.txt"
