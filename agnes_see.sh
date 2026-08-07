#!/bin/bash
# Agnes看图脚本 agnes_see.sh <图片路径> [问题]
IMG="$1"
QUESTION="${2:-请详细描述这张图片的内容：画面里有什么、所有可见的文字、界面元素。}"
KEY=$(cat /tmp/agnes_key)

if [ ! -f "$IMG" ]; then echo "文件不存在: $IMG"; exit 1; fi

EXT="${IMG##*.}"
case "$EXT" in
  jpg|jpeg) MIME="image/jpeg" ;;
  png) MIME="image/png" ;;
  webp) MIME="image/webp" ;;
  *) MIME="image/jpeg" ;;
esac

echo "=== 送入Agnes-2.0-Flash分析中... ==="
IMG="$IMG" MIME="$MIME" QUESTION="$QUESTION" KEY="$KEY" python3 <<'EOF'
import json, os, urllib.request, base64

img_path = os.environ["IMG"]
mime = os.environ["MIME"]
question = os.environ["QUESTION"]
key = os.environ["KEY"]

with open(img_path, "rb") as f:
    b64 = base64.b64encode(f.read()).decode()

payload = {
    "model": "agnes-2.0-flash",
    "messages": [{
        "role": "user",
        "content": [
            {"type": "image_url", "image_url": {"url": f"data:{mime};base64,{b64}"}},
            {"type": "text", "text": question}
        ]
    }]
}
req = urllib.request.Request(
    "https://api.agnes-ai.cn/v1/chat/completions",
    data=json.dumps(payload).encode(),
    headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json"}
)
try:
    with urllib.request.urlopen(req, timeout=90) as resp:
        data = json.loads(resp.read().decode())
        print(data["choices"][0]["message"]["content"])
except Exception as e:
    print("ERROR:", e)
EOF
echo ""
echo DONE