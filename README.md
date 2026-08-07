# AI Eye Toolkit - 多引擎AI视觉工具链

一个基于多引擎API的AI视觉识别与生成工具链，支持视频逐帧解析、长图识别、图像生成。

## 功能

- **多引擎视觉识别**：GLM-4V + Agnes-2.0-Flash 双引擎交叉验证
- **抖音视频解析流水线**：短链 → 下载 → ffmpeg抽帧 → 逐帧AI识别
- **图像生成**：Agnes-Image-2.1-Flash 免费生图（4K级）
- **双引擎校验**：同一图片两个模型识别，交叉验证防误判

## 使用

```bash
# 看图（GLM-4V引擎）
bash zhipu_see.sh <图片路径> [问题]

# 看图（Agnes引擎）
bash agnes_see.sh <图片路径> [问题]

# 视频解析（示例）
1. 解析抖音短链拿video_id
2. 下载视频（play接口）
3. ffmpeg抽帧（-vf fps=1）
4. 逐帧送引擎识别
```

## 技术亮点

- OpenAI兼容API封装（python3 + urllib，无外部依赖）
- base64图片直传（避免命令行参数长度限制）
- 多引擎输出对比，识别准确率提升

## 环境

- Linux aarch64 / Android终端均可运行
- 需要：python3、curl、ffmpeg（抽帧用）
- API Key存于 /tmp/<engine>_key（chmod 600）

## License

MIT