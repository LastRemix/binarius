<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://github.com/LastRemix/binarius/releases/tag/v1"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#local-startup"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#local-startup"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

# Local LLM inference on Linux

Run GGUF and `.binarius` models on NVIDIA GPUs with CUDA. Use the [CLI](https://github.com/lastremix/binarius-cli) to start a local server and stream chat responses through the API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

I verified CLI and API inference on an RTX 5090. The build also contains code for RTX 20, 30 and 40. Execution on those three generations remains unverified. Allow 11 GiB for extraction in addition to the download and model weights.

[Official releases](https://github.com/lastremix/binarius/releases) · [Binary terms](BINARY-LICENSE.md) · [Component licenses](LICENSE.md)

This Linux x86-64 build targets NVIDIA Blackwell sm_120a. Keep the bin and lib directories together. See the [local guide](LEEME.md) for Native, Translate, Constellation, model-specific options and limitations.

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
