# Ollama Qwen3 Light Playbook

用于 Intel Mac 的轻量本地模型方案，目标不是追求高性能，而是：
- heartbeat / 心跳检查
- 状态确认
- 简单分类
- 轻量检索辅助
- 简短总结

## 当前方案

- 运行时：`ollama`
- 基础模型：`qwen3:0.6b`
- 轻量包装模型：`qwen3-light-helper`

## 为什么选这套

这台机器是 Intel Mac，适合轻量模型，不适合重型本地大模型。
`qwen3:0.6b` 的体积和负担都更适合作为：
- 本地辅助模型
- QMD 辅助检索搭子
- heartbeat 轮询小脑子

## 安装

```bash
brew install ollama
brew services start ollama
ollama pull qwen3:0.6b
```

## 轻量包装模型

基于 `qwen3:0.6b` 再创建：

```bash
ollama create qwen3-light-helper -f Modelfile
```

这个包装层做了几件事：
- 默认直接回答
- 不鼓励长思考过程外露
- 更适合短答、检查、辅助检索
- 参数更保守，减少啰嗦

## 使用示例

直接调用模型：

```bash
ollama run qwen3-light-helper "用一句中文介绍你自己。"
```

更推荐用无思考包装脚本：

```bash
bash run_qwen3_light.sh "用一句中文介绍你自己。"
```

说明：
- qwen3 系列有时会外露思考过程
- `run_qwen3_light.sh` 会自动追加 `/no_think`，更适合 heartbeat 和轻量辅助任务
- 但在当前这台 Intel Mac + Ollama + qwen3 组合下，仍可能偶尔看到少量思考文本外露；这属于模型/模板行为，不代表安装失败

## 适合做什么

- heartbeat
- 状态检查
- 简单 yes/no 判断
- 文档候选筛选
- QMD 检索后的轻量总结

## 不适合做什么

- 长文高质量写作
- 复杂推理
- 大规模本地知识库重排序
- 高强度多任务并发

## 结论

这套方案可以在 Intel Mac 上跑，而且负担相对小。
适合作为“本地小脑子”，不适合作为主力大脑。
