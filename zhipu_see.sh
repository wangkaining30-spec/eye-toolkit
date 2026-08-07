#!/bin/bash
# 看图脚本 zhipu_see.sh <图片路径> [问题]
IMG="$1"
QUESTION="${2:-请详细描述这张图片的内容：画面里有什么、所有可见的文字、界面元素、颜色、布局。}"
KEY=$(cat /tmp/zhipu_key)

if [ ! -f "$IMG" ]; then echo "文件不存在: $IMG"; exit 1; fi

EXT="${IMG##*.}"
case "$EXT" in
  jpg|jpeg) MIME="image/jpeg" ;;
  png) MIME="image/png" ;;
  webp) MIME="image/webp" ;;
  gif) MIME="image/gif" ;;
  bmp) MIME="image/bmp" ;;
  *) MIME="image/jpeg" ;;
esac

echo "=== 送入GLM-4V分析中(约3-10秒)... ==="
IMG="$IMG" MIME="$MIME" QUESTION="$QUESTION" KEY="$KEY" python3 <<'EOF'
import json, os, urllib.request, base64

img_path = os.environ["IMG"]
mime = os.environ["MIME"]
question = os.environ["QUESTION"]
key = os.environ["KEY"]

with open(img_path, "rb") as f:
    b64 = base64.b64encode(f.read()).decode()

payload = {
    "model": "glm-4v-flash",
    "messages": [{
        "role": "user",
        "content": [
            {"type": "image_url", "image_url": {"url": f"data:{mime};base64,{b64}"}},
            {"type": "text", "text": question}
        ]
    }]
}
req = urllib.request.Request(
    "https://open.bigmodel.cn/api/paas/v4/chat/completions",
    data=json.dumps(payload).encode(),
    headers={"Authorization": f"Bearer {key}", "Content-Type": "application/json"}
)
try:
    with urllib.request.urlopen(req, timeout=60) as resp:
        data = json.loads(resp.read().decode())
        print(data["choices"][0]["message"]["content"])
except Exception as e:
    print("ERROR:", e)
EOF
echo ""
echo DONE