<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#로컬-실행"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#로컬-실행"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ GitHub에서 별표 누르기</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Discord 참여하기</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Linux에서 로컬 LLM 추론

CUDA를 사용해 NVIDIA GPU에서 GGUF 및 `.binarius` 모델을 실행하세요. [CLI](https://github.com/lastremix/binarius-cli)로 로컬 서버를 시작하고 API를 통해 채팅 응답을 스트리밍으로 받을 수 있습니다.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

RTX 5090에서 명령줄과 API를 통한 추론을 확인했습니다. RTX 20, 30, 40 시리즈용 코드도 포함되어 있지만 이 세 세대에서는 아직 실행을 확인하지 않았습니다. 다운로드 및 가중치 저장 공간 외에 압축 해제용으로 11 GiB를 확보하세요.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [엔진 이용 플랜](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — 비상업적 개인 사용, 교육, 연구가 가능합니다. 기업은 실제 운영이나 제삼자 대상 서비스 제공 없이 내부 평가를 진행할 수 있습니다.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — 매월 자발적으로 후원할 수 있습니다. 엔진 사용 권한과 이용 가능한 기능은 Free와 동일하며 기술 지원은 보장되지 않습니다. Discord에 가입하고 결제 시 Discord 사용자 ID를 입력하세요. 결제를 수동으로 확인한 후 Support 역할과 향후 실험 버전을 먼저 이용할 수 있는 비공개 #early-access 채널 접근 권한을 드립니다. 해당 세금은 별도입니다. 이메일로 해지할 수 있습니다. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · 문의하기](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — 엔진을 상업적 목적으로 실제 운영에 사용하거나 제삼자에게 서비스를 제공하려면 사용을 시작하기 전에 별도 계약을 체결해야 합니다.

## Linux x86-64에 설치

[바이너리 라이선스 계약](https://binarius.ai/downloads/v1/BINARY-LICENSE.md)에 동의하는 경우에만 다음 명령을 실행하세요. `sudo` 없이 Inferer v1 안정 버전과 두 클라이언트를 함께 설치합니다. 명령어는 `~/.local/bin`에 설치됩니다. 모델 가중치는 포함되지 않습니다. [MIT 라이선스 CLI](https://github.com/lastremix/binarius-cli)만 따로 설치할 수도 있습니다.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## 즐겨 쓰는 도구와 연결

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[직접 다운로드](https://binarius.ai/#getbin) · [설정 가이드](https://binarius.ai/#harness) · [프레스 키트 (ZIP)](https://binarius.ai/press/Binarius-press.zip)

로컬 채팅 사용해 보기 · `local` · `http://127.0.0.1:8080/v1`

T3 Code와 OpenCode를 사용할 때는 서버를 `--max-context 65536 --pending-timeout-ms 240000` 옵션으로 시작하세요. Rex 예제는 새 세션을 열고 출력을 보관합니다.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · 로컬 채팅 사용해 보기</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · 설정 가이드</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · 설정 가이드</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · 설정 가이드</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · 설정 가이드</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · 로컬 채팅 사용해 보기</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## 생성 속도 · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · JSON 객체 200개 · Binarius 실험 버전 두 개 비교</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [두 측정 결과 보기](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

RTX 5090 한 장으로 각 작업을 두 번 실행한 평균값입니다. 2026년 12월 14일 출시 전 버전에서 서로 다른 모델 패키지를 사용했습니다. [실행 결과 비교](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>산문 · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![산문 · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>대화 · 1200 tokens</summary>

[![대화 · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>구조화된 출력 · 8192 tokens</summary>

[![구조화된 출력 · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## 로컬 실행

공식 다운로드 페이지 또는 GitHub Releases에서 Linux 압축 파일을 받으세요. 설치 전에 계약서를 읽고 압축 파일의 SHA-256 값을 확인한 다음 압축을 푸세요. 모델 가중치는 별도로 준비합니다. 호환되는 NVIDIA 드라이버와 목록에 있는 시스템 라이브러리가 필요합니다. bin과 lib 폴더는 같은 상위 폴더에 두세요.

압축을 푼 폴더에서 파일을 확인하세요. 모델 경로를 바꾸고 시작 명령 중 하나만 실행하세요. 분할된 GGUF는 첫 번째 파일을 지정하고 나머지도 같은 폴더에 두세요.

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

다른 터미널에서 서비스 상태와 모델 목록을 확인하고 스트리밍 응답을 요청하세요. 서버는 로컬 연결만 받습니다. 지원 모델에서는 사고 기능이 기본으로 켜집니다. 끄려면 요청에 다음 필드를 추가하세요. `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## 사용 및 배포

- **Free** — 비상업적 개인 사용, 교육, 연구 및 기업 내부 평가가 가능합니다. 내부 평가에는 실제 운영이나 제삼자 대상 서비스가 포함되지 않습니다. 라이선스는 모든 기능을 제공하며 GPU와 노드 수를 제한하지 않습니다.
- **Supporter · USD 10** — 선택 사항인 월 후원금입니다. 사용 권한은 Free와 같습니다.
- **Enterprise** — 기업의 실제 운영, 고객용 호스팅 서비스 또는 제삼자용 제품에 포함하려면 별도 계약이 필요합니다. [Contact@lastremix.com](mailto:Contact@lastremix.com)

자체 설치, 백업, 비공개 컨테이너가 허용됩니다. 공식 링크를 공유하세요. 독점 엔진의 공개 배포는 공식 채널로 제한됩니다. 기존 권리와 클라이언트 및 구성 요소의 라이선스는 유지됩니다.

이 안내는 요약입니다. 영어와 스페인어 계약서 및 라이브러리 교체 지침을 확인하세요.

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Binarius 기능

호환되는 엔진과 필요한 파일을 별도로 준비하고 아래 예제에는 CLI 1.2 미리 보기 버전을 사용하세요. Linux 코디네이터와 Remix에 사용할 키는 직접 정해 로컬 환경 변수 `BINARIUS_COORDINATOR_KEY`에 설정하세요. Binarius는 키를 발급하지 않습니다. Remix는 이 컴퓨터에만 연결하며 기본 주소는 `127.0.0.1:8181`입니다.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity는 계획을 저장하고 그 계획에 따라 목표를 향해 작업을 이어 갑니다. CLI 1.2 미리 보기 버전에서는 로컬에서 텍스트 작업 계획을 검토하고 승인한 뒤 저장된 지점부터 작업을 재개할 수 있습니다.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped는 같은 레이어 블록을 반복해서 사용해 매개변수를 늘리지 않고도 입력을 더 깊이 처리합니다. 반복할 때마다 시간이 더 걸립니다.

`binarius looped glm-5090 1:3:2`

### Remix

Remix에서는 여러 모델이 함께 계획을 세우고 하나의 답변을 작성한 뒤 검토합니다. `--route`를 지정하면 모델을 하나만 선택합니다.

`binarius remix "Hello"`

### Uncensor

Uncensor는 모델을 변환하지 않고 추론 시 답변 거부를 줄이는 것을 목표로 합니다. 이 실험 모드에는 호환되는 방향 파일이 필요하며 원본 가중치는 그대로 유지됩니다.

`binarius uncensor demo direction.bin`

### Translate

Translate를 사용하면 GGUF 파일을 변환 없이 Binarius에서 바로 실행할 수 있습니다. 다른 형식은 엔진이 지원하는 경우에만 사용할 수 있으며 처리 속도는 달라질 수 있습니다.

`binarius translate model.gguf`

### Flow

Flow는 필요할 때마다 Hugging Face에서 가중치를 불러와 다운로드가 끝나기 전에 로컬 추론을 시작할 수 있게 합니다. 실험 기능이며 사용 과정에서 파일 전체가 전송될 수도 있습니다.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation은 하나의 모델을 여러 컴퓨터의 GPU에 나누어 배치합니다. 한 대의 메모리에 들어가지 않는 큰 모델도 실행할 수 있습니다.

`binarius constellation constellation.json`

### Ressonance

Ressonance는 여러 사용자가 모델과 GPU를 공유해 추론 작업을 분담할 수 있도록 하는 것이 목표입니다. 실험 버전은 미리 설정한 서버들을 조율합니다. P2P 공유는 추후 지원할 예정입니다.

`binarius ressonance ressonance.json`

### Nitro

Nitro는 여러 토큰을 한 번에 제안하는 호환 초안 모델을 사용해 속도를 우선합니다. 속도와 정확도는 달라질 수 있습니다.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self-destruct에서는 삭제를 되돌릴 수 없다는 경고를 확인한 뒤 삭제할 로컬 데이터의 종류를 선택할 수 있습니다. CLI 1.2 미리 보기 버전은 별칭과 관련 설정, 저장된 채팅만 삭제하며 모델 파일은 그대로 둡니다. `--dry-run`을 사용하면 삭제하지 않고 별칭 개수만 확인할 수 있습니다.

`binarius self-destruct --dry-run`
