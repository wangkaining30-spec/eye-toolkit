#!/bin/bash
KEY=$(cat /tmp/zhipu_key)
echo "===1.网络+Key测试(glm-4-flash)==="
curl -s -m 25 -X POST 'https://open.bigmodel.cn/api/paas/v4/chat/completions' \
  -H "Authorization: Bearer $KEY" \
  -H 'Content-Type: application/json' \
  -d '{"model":"glm-4-flash","messages":[{"role":"user","content":"只回复两个字：你好"}]}'
echo ""
echo DONE
