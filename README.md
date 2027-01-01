<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#local-startup"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#local-startup"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ Star Binarius on GitHub</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Join our Discord</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Local LLM inference on Linux

Run GGUF and `.binarius` models on NVIDIA GPUs with CUDA. Use the [CLI](https://github.com/lastremix/binarius-cli) to start a local server and stream chat responses through the API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

I verified CLI and API inference on an RTX 5090. The build also contains code for RTX 20, 30 and 40. Execution on those three generations remains unverified. Allow 11 GiB for extraction in addition to the download and model weights.

[Official releases](https://github.com/lastremix/binarius/releases) · [Binary terms](BINARY-LICENSE.md) · [Component licenses](LICENSE.md)

This Linux x86-64 build targets NVIDIA Blackwell sm_120a. Keep the bin and lib directories together. See the [local guide](LEEME.md) for Native, Translate, Constellation, model-specific options and limitations.

## [Engine usage plans](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Noncommercial personal, educational and research use. Businesses may evaluate the engine internally outside production, without providing services to third parties.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — Monthly contributions are voluntary. You keep the same permissions and features as Free. Technical support is not guaranteed. Join our Discord and enter your Discord User ID at checkout. We manually confirm payment for the Support role and private #early-access channel for future experimental builds. Applicable taxes are extra. Cancel by email. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Contact us](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — A separate agreement is required before using the engine in commercial production or providing services to third parties.

## Install on Linux x86-64

Run this command only if you accept the [binary agreement](https://binarius.ai/downloads/v1/BINARY-LICENSE.md). It installs the stable release of Inferer v1 and both clients together without `sudo`. Commands go in `~/.local/bin`. Model weights are excluded. You can also install the [MIT CLI](https://github.com/lastremix/binarius-cli) separately.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Compatible with your favourite harness

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Direct downloads](https://binarius.ai/#getbin) · [Setup guides](https://binarius.ai/#harness) · [Press kit (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Try local chat · `local` · `http://127.0.0.1:8080/v1`

For T3 Code and OpenCode, start the server with `--max-context 65536 --pending-timeout-ms 240000`. In Rex, the example creates a new session and keeps its output available.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Try local chat</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Setup guides</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Setup guides</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Setup guides</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Setup guides</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Try local chat</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## Generation speed · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 JSON objects · Two experimental Binarius builds</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [View both runs](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Mean of two runs per workload on one RTX 5090, 14 Dec 2026. Different model packages. Pre-release engine. [Compare runs](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>Prose · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![Prose · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>Conversation · 1200 tokens</summary>

[![Conversation · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>Structured output · 8192 tokens</summary>

[![Structured output · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Local startup

Before installation, read the agreement, verify the archive checksum and extract the Linux release asset. The repository snapshot contains documentation and library sources. Install the NVIDIA driver and check [system dependencies](docs/dependencies.txt). From the extracted directory, check the files and start a local server. Replace the example path with the location of your model. Choose one command for port 8080.

```sh
sha256sum -c SHA256SUMS
```

**GGUF**

```sh
./bin/binarius-inferer translate /path/to/model.gguf --host 127.0.0.1 --port 8080 --model-id local
```

**Native**

```sh
./bin/binarius-inferer native /path/to/model.binarius --host 127.0.0.1 --port 8080 --model-id local
```

For split GGUF models, supply the first part and keep the others in the same directory. In a second terminal, check the service and try streaming a response.

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

Reasoning is enabled by default on supported models. To disable it for a single request, include `"enable_thinking":false` in the JSON body. This build does not establish support for GLM-5.4. A Qwen4 request for exactly 60 primes returned an incorrect result. See the [Spanish feature guide](LEEME.md) for command examples and experimental features.

## Linux coordinators

The [GLM token API and experimental RESSONANCE coordinator](docs/coordinators.md) require Linux with glibc 2.44 or newer and procfs. With an authorized OpenSSH alias and matching weights on both hosts, the GLM token API starts the remote stage on demand. I verified automatic startup of the remote stage for GLM-5.3-Flash on two hosts with three GPUs (2 + 1). All six output tokens matched the manual CLI run. Cancellation during remote generation and physical link loss remain untested.

## Components and notices

The two command-line clients are distributed under their [MIT license](notices/cli/LICENSE). The engine is a separate component. Earlier grants and all third-party notices remain intact. Weights are distributed separately.

This build uses shared [FFmpeg](https://ffmpeg.org/) 8.1.4 libraries under the [GNU LGPL version 2.1 or later](notices/ffmpeg/COPYING.LGPLv2.1). The [corresponding source archive](source/ffmpeg-8.1.4.tar.xz), [patch](source/changes.diff), [build instructions and replacement procedure](source/README.md) and [component notices](notices/INDEX.md) are included.

## Using the engine

Get the engine binary from GitHub Releases or the official download page identified in the release notes. The independent clients in `lastremix/binarius-cli` use MIT. Model weights are separate.

Free covers noncommercial personal, educational and research use, plus internal business evaluation outside production with no service to third parties. It includes all features without licensing limits on GPUs or nodes. Supporter is an optional USD 10 monthly contribution with the same permissions.

The [binary terms](BINARY-LICENSE.md) allow your own installations, backups and private containers. Public distribution of the engine binary is reserved to the official channel. For Enterprise, contact [Contact@lastremix.com](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise). This overview does not grant rights or replace the binary agreement or third-party terms.

## Inside Binarius

Feature preview. Commands require a compatible build and local files. The stable installer may not include every mode.

Set `BINARIUS_COORDINATOR_KEY` in your environment for Remix and the Linux coordinators. Remix only connects to `127.0.0.1`, by default on `127.0.0.1:8181`.

### Infinity

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [Infinity](https://github.com/LastRemix/binarius-cli/blob/v1.2.0-preview.1/docs/infinity.md) · [Stable CLI 1.1](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0)

Desktop preview. Start a task in chat, follow its plan and review the result. Resume where you left off.

### Looped

Repeat a range of layers on a compatible model.

`binarius looped glm-5090 1:3:2`

### Remix

Let the router choose a model for your message.

`binarius remix "Hello" --route`

### Uncensor

Apply a compatible direction file when serving a model.

`binarius uncensor demo direction.bin`

### Translate

Serve a GGUF file directly with the local engine.

`binarius translate model.gguf`

### Flow

Load weights on demand with a Flow-enabled server. Experimental.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Coordinate inference across machines.

`binarius constellation constellation.json`

### Ressonance

Coordinate multiple inference servers. Experimental.

`binarius ressonance ressonance.json`

### Nitro

Use a compatible draft model for speculative decoding.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

CLI 1.2 preview. Inspect the alias registry and count without deleting anything.

`binarius self-destruct --dry-run`
