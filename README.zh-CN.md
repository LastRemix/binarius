<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#本地启动"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#本地启动"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ 在 GitHub 上点星</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">加入 Discord</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

<p align="center">
<a href="#infinity"><img src="docs/assets/features/infinity.svg" width="100%" alt="Infinity"></a>
<a href="#looped"><img src="docs/assets/features/looped.svg" width="100%" alt="Looped"></a>
<a href="#remix"><img src="docs/assets/features/remix.svg" width="100%" alt="Remix"></a>
<a href="#uncensor"><img src="docs/assets/features/uncensor.svg" width="100%" alt="Uncensor"></a>
<a href="#translate"><img src="docs/assets/features/translate.svg" width="100%" alt="Translate"></a>
<a href="#flow"><img src="docs/assets/features/flow.svg" width="100%" alt="Flow"></a>
<a href="#constellation"><img src="docs/assets/features/constellation.svg" width="100%" alt="Constellation"></a>
<a href="#ressonance"><img src="docs/assets/features/ressonance.svg" width="100%" alt="Ressonance"></a>
<a href="#nitro"><img src="docs/assets/features/nitro.svg" width="100%" alt="Nitro"></a>
<a href="#self-destruct"><img src="docs/assets/features/self-destruct.svg" width="100%" alt="Self-destruct"></a>
</p>

# Binarius Inferer v1 · 在 Linux 上进行本地 LLM 推理

通过 CUDA 在 NVIDIA GPU 上运行 GGUF 和 `.binarius` 模型。使用 [CLI](https://github.com/lastremix/binarius-cli) 启动本地服务器，通过 API 流式接收聊天回复。

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

已在 RTX 5090 上验证命令行和 API 推理。此版本还包含 RTX 20、30 和 40 系列的代码，这三代显卡尚未实机验证。除下载文件和权重所需的空间外，请另预留 11 GiB 用于解压。

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [引擎使用方案](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — 可用于非商业性质的个人使用、教学和研究。企业可在非生产环境中进行内部评估，评估期间不得向第三方提供服务。
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — 每月可自愿提供资金支持。使用权限和功能与 Free 相同，不保证提供技术支持。 加入我们的 Discord 并在付款时填写 Discord 用户 ID。我们会人工核实付款，然后授予 Support 身份组和私密频道 #early-access 的访问权限，以便提前体验未来的实验版本。适用税费另计。可通过电子邮件取消订阅。 [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · 联系我们](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — 如需将引擎用于商业生产环境，或通过引擎向第三方提供服务，须事先另行签订协议。

## 在 Linux x86-64 上安装

仅在同意[二进制软件许可协议](https://binarius.ai/downloads/v1/BINARY-LICENSE.md)后运行以下命令。该命令会同时安装 Inferer v1 稳定版和两个客户端，无需使用 `sudo`。命令安装在 `~/.local/bin` 目录中，不包含模型权重。也可以单独安装[采用 MIT 许可证的 CLI](https://github.com/lastremix/binarius-cli)。

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## 连接你常用的工具

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[直接下载](https://binarius.ai/#getbin) · [配置指南](https://binarius.ai/#harness) · [媒体资料包 (ZIP)](https://binarius.ai/press/Binarius-press.zip)

试用本地聊天 · `local` · `http://127.0.0.1:8080/v1`

使用 T3 Code 和 OpenCode 时，请在启动服务器时添加 `--max-context 65536 --pending-timeout-ms 240000`。Rex 示例会新建会话并保留输出。

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · 试用本地聊天</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · 配置指南</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · 配置指南</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · 配置指南</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · 配置指南</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · 试用本地聊天</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## 生成速度 · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 个 JSON 对象 · 两个 Binarius 实验版本</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [查看两次测试](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

2026 年 12 月 14 日在单张 RTX 5090 上使用发布前版本测得。每项任务取两次运行的平均值，各引擎采用不同的模型包。 [比较每次运行](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>散文 · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![散文 · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>对话 · 1200 tokens</summary>

[![对话 · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>结构化输出 · 8192 tokens</summary>

[![结构化输出 · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## 本地启动

从官方下载页或 GitHub Releases 获取 Linux 压缩包。安装前请阅读协议，核对压缩包的 SHA-256 校验值并解压。模型权重需另行获取。请准备兼容的 NVIDIA 驱动和清单中的系统库，将 bin 和 lib 放在同一父目录下。

在解压目录内校验文件。替换模型路径后，选择一条启动命令。对于分卷 GGUF，请指定第一个文件，并将其余文件放在同一目录。

```sh
sha256sum -c SHA256SUMS
```

**Native · .binarius**

```sh
./bin/binarius-inferer native /path/to/model.binarius --host 127.0.0.1 --port 8080 --model-id local
```

**Translate · GGUF**

```sh
./bin/binarius-inferer translate /path/to/model.gguf --host 127.0.0.1 --port 8080 --model-id local
```

在另一个终端检查服务状态、列出模型并请求流式回复。服务器仅监听本地连接。支持思考的模型默认启用该功能。如需关闭，请在请求中加入以下字段。 `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## 使用和分发

- **Free** — 允许非商业的个人、教育和研究用途，也允许企业在非生产环境中进行内部评估，评估期间不得向第三方提供服务。包含全部功能，许可不限制 GPU 或节点数量。
- **Supporter · USD 10** — 每月自愿支持，权限与 Free 相同。
- **Enterprise** — 企业生产使用、向客户提供托管服务或集成到面向第三方的产品中，需要单独签订协议。 [Contact@lastremix.com](mailto:Contact@lastremix.com)

允许自行安装、备份以及使用私有容器。可分享官方链接。专有引擎仅通过官方渠道公开分发。既有权利以及客户端和其他组件各自的许可保持有效。

本页仅为摘要。请参阅英文或西班牙文协议以及库替换说明。

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Binarius 功能

请另行准备兼容的引擎和所需文件，并使用 CLI 1.2 预览版运行以下示例。请自行选定 Linux 协调器和 Remix 使用的密钥，并在本机将其设为环境变量 `BINARIUS_COORDINATOR_KEY` 的值。Binarius 不发放密钥。Remix 仅连接本机，默认地址为 `127.0.0.1:8181`。

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity 会保存计划，并按计划持续朝目标推进。在 CLI 1.2 预览版中，你可以在本地审阅并批准文本任务的计划，然后从已保存的进度继续。

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped 重复使用同一组网络层，在不增加参数量的情况下对输入进行更深入的处理。每多处理一轮都需要额外时间。

`binarius looped glm-5090 1:3:2`

### Remix

Remix 让多个模型共同制定计划、撰写一份回答并一起审阅。使用 `--route` 时只会选择一个模型。

`binarius remix "Hello"`

### Uncensor

Uncensor 旨在减少模型在推理时拒绝回答的情况，无需转换模型。这个实验模式需要兼容的方向文件，原始权重保持不变。

`binarius uncensor demo direction.bin`

### Translate

Translate 让你直接在 Binarius 上运行 GGUF 文件，无需转换。其他格式能否运行取决于引擎的支持情况，运行速度也可能有所不同。

`binarius translate model.gguf`

### Flow

Flow 按需从 Hugging Face 分批加载权重，无需等到整个文件下载完毕即可开始本地推理。这是一项实验性功能，使用过程中仍可能传输整个文件。

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation 将同一个模型拆分到多台计算机的 GPU 上运行，即使单台计算机的内存不足以容纳整个模型，也能运行大型模型。

`binarius constellation constellation.json`

### Ressonance

Ressonance 旨在让多人共享模型和 GPU，共同完成推理任务。实验版可协调已配置的服务器，点对点（P2P）共享仍在计划中。

`binarius ressonance ressonance.json`

### Nitro

Nitro 优先考虑速度，使用兼容的草稿模型一次提出多个候选词元。速度和准确率可能因使用条件而异。

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self-destruct 会先提醒你删除操作无法撤销，再让你选择要删除的本地数据类别。CLI 1.2 预览版只删除别名及其设置和已保存的聊天记录，保留模型文件。使用 `--dry-run` 只统计别名数量，不会删除任何数据。

`binarius self-destruct --dry-run`
