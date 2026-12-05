"""run_claude.sh が保存した stream-json から、ツール呼び出しと最終回答を抜き出す。"""

import json
import sys


def main(path: str) -> None:
    with open(path, encoding="utf-8") as f:
        lines = f.readlines()
    for line in lines:
        msg = json.loads(line)
        if msg.get("type") == "system" and msg.get("subtype") == "init":
            print(f"# model: {msg.get('model')}")
            print(f"# mcp_servers: {[s['name'] for s in msg.get('mcp_servers', [])]}")
        elif msg.get("type") == "assistant":
            for block in msg["message"]["content"]:
                if block.get("type") == "tool_use":
                    print(f"\n## tool_use: {block['name']}")
                    inp = block["input"]
                    if block["name"] == "Bash":
                        print(inp.get("command"))
                    else:
                        print(json.dumps(inp, ensure_ascii=False, indent=2))
        elif msg.get("type") == "result":
            print("\n## result")
            print(msg.get("result"))
            print(f"\n# num_turns: {msg.get('num_turns')}  duration_ms: {msg.get('duration_ms')}")


if __name__ == "__main__":
    main(sys.argv[1])
