"""Knowledge Catalog のリモート MCP サーバーに1回リクエストを送る。

mise exec -- python mcp_call.py tools/list
mise exec -- python mcp_call.py <ツール名> '<引数の JSON>'
"""

import json
import subprocess
import sys
import urllib.error
import urllib.request

PROTOCOL_VERSION = "2026-07-28"


def call(method: str, params: dict, extra_headers: dict | None = None) -> dict:
    token = subprocess.check_output(["gcloud", "auth", "print-access-token"], text=True).strip()
    meta = {
        "io.modelcontextprotocol/protocolVersion": PROTOCOL_VERSION,
        "io.modelcontextprotocol/clientCapabilities": {},
    }
    params = {**params, "_meta": meta}
    req = urllib.request.Request(
        "https://dataplex.googleapis.com/mcp",
        data=json.dumps({"jsonrpc": "2.0", "id": 1, "method": method, "params": params}).encode(),
        headers={
            "Content-Type": "application/json",
            "Accept": "application/json, text/event-stream",
            "Authorization": f"Bearer {token}",
            "x-goog-user-project": "your-project-id",
            "MCP-Protocol-Version": PROTOCOL_VERSION,
            "Mcp-Method": method,
            **(extra_headers or {}),
        },
    )
    try:
        with urllib.request.urlopen(req) as res:
            return json.loads(res.read())
    except urllib.error.HTTPError as e:
        return {"http_error": e.code, "body": e.read().decode()}


def main() -> None:
    name = sys.argv[1]
    if name == "tools/list":
        print(json.dumps(call("tools/list", {}), ensure_ascii=False, indent=2))
        return
    # tools/call は Mcp-Name ヘッダーが無いと Header mismatch になる
    res = call("tools/call", {"name": name, "arguments": json.loads(sys.argv[2])}, {"Mcp-Name": name})
    if "result" not in res:
        print(json.dumps(res, ensure_ascii=False, indent=2))
        return
    for item in res["result"].get("content", []):
        if item.get("type") != "text":
            continue
        try:
            data = json.loads(item["text"])
        except json.JSONDecodeError:
            print(item["text"])
            continue
        print(data["context"] if set(data) == {"context"} else json.dumps(data, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
