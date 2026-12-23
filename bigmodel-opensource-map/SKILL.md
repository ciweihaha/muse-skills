# 大模型公司开源地图（2026-12-23 精选 fork 到 ciweihaha）

## 语音/字幕（电视字幕、声音克隆、视频配音）
- openai/whisper：听写字幕，已在用 tiny.en；大模型精度更高
- QwenLM/Qwen3-TTS：中文 TTS/克隆，GPT-SoVITS 备选/升级
- PaddlePaddle/PaddleSpeech：百度语音合成识别，中文
- FunAudioLLM/CosyVoice、SenseVoice：阿里语音，仓库重定向未 fork 成，后补

## 智能体/技能（Hermes、自动化）
- anthropics/skills：官方技能格式范本，写技能照它
- openai/openai-agents-python：多智能体编排、交接、护栏
- microsoft/autogen：多智能体对话框架
- QwenLM/Qwen-Agent：通义智能体、工具调用
- MoonshotAI/kimi-cli：月之暗面编程智能体 CLI
- bytedance/UI-TARS：字节 GUI 智能体，看屏操作，自动化发布/监控参考（合规手动为主）

## 视频/视觉（AI 视频带货）
- facebookresearch/sam2：Meta 视频分割抠像
- Tencent-Hunyuan/HunyuanVideo：腾讯混元文生视频
- THUDM/CogVideo：智谱文生视频（重定向未 fork 成，后补）

## 工具/效率
- microsoft/markitdown：任意文件转 Markdown，喂模型省 token
- microsoft/playwright：浏览器自动化测试，同行监控采集
- microsoft/onnxruntime：本地模型推理，电视/平板端侧
- openai/openai-cookbook、meta-llama/llama-cookbook：官方实战配方

## 模型本体（参考，不本地跑大模型）
- deepseek-ai/DeepSeek-V3

## 学习要点（提炼）
1. 技能格式以 anthropics/skills 为准：SKILL.md + 参考文件，渐进披露省 token
2. 多智能体：主智能体拆任务、子智能体并行、护栏校验（openai-agents/autogen）
3. 文件先 markitdown 转 Markdown 再喂模型，省 token 提速
4. 语音链：Whisper 听写 → 翻译 → Qwen3-TTS/CosyVoice 克隆配音
5. GUI 自动化只作监控采集，发布/私信手动，防封号
