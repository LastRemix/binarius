<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#ローカルで起動する"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#ローカルで起動する"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ GitHub でスターを付ける</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Discord に参加する</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Linux でのローカル LLM 推論

CUDA を使い、NVIDIA GPU で GGUF と `.binarius` のモデルを実行できます。[CLI](https://github.com/lastremix/binarius-cli) からローカルサーバーを起動し、API 経由でチャットの応答をストリーミングで受け取れます。

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

RTX 5090 で端末と API からの推論を確認しました。RTX 20、30、40 シリーズ向けのコードも含みますが、これらの実機では未検証です。ダウンロードと重みの保存領域に加え、展開用に 11 GiB を確保してください。

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [エンジンの利用プラン](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — 非商用の個人利用・教育・研究に使えます。企業の社内評価は、本番運用や第三者へのサービス提供を伴わない場合に限ります。
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — 毎月の支援は任意です。利用権限と機能は Free と同じで、技術サポートの提供は保証されません。 Discord に参加し、支払い時に Discord ユーザー ID を入力してください。入金を手動で確認後、Support ロールを付与します。非公開の #early-access チャンネルで今後の実験版を先行利用できます。税金がかかる場合は別途加算されます。解約はメールで承ります。 [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · お問い合わせ](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — エンジンを商用環境で本番運用する場合や、第三者にサービスを提供する場合は、事前に別途契約が必要です。

## Linux x86-64 へのインストール

[バイナリの使用許諾契約](https://binarius.ai/downloads/v1/BINARY-LICENSE.md)に同意する場合にのみ、次のコマンドを実行してください。`sudo` を使わずに安定版の Inferer v1 と 2 つのクライアントをまとめてインストールします。コマンドは `~/.local/bin` に配置されます。モデルの重みは含まれません。[MIT ライセンスの CLI](https://github.com/lastremix/binarius-cli) を単独でインストールすることもできます。

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## お気に入りのツールとの連携

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[直接ダウンロード](https://binarius.ai/#getbin) · [設定ガイド](https://binarius.ai/#harness) · [プレスキット (ZIP)](https://binarius.ai/press/Binarius-press.zip)

ローカルチャットを試す · `local` · `http://127.0.0.1:8080/v1`

T3 Code と OpenCode では、サーバー起動時に `--max-context 65536 --pending-timeout-ms 240000` を指定してください。Rex の例では新しいセッションを開き、出力を残します。

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · ローカルチャットを試す</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · 設定ガイド</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · 設定ガイド</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · 設定ガイド</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · 設定ガイド</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · ローカルチャットを試す</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## 生成速度 · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · JSON オブジェクト 200 件 · Binarius の実験版 2 種の比較</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [両方の測定を見る](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

RTX 5090 1枚で各タスクを2回実行した平均値（2026年12月14日）。モデルパッケージは異なります。リリース前の測定です。 [各回の結果を比較](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>散文 · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![散文 · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>会話 · 1200 tokens</summary>

[![会話 · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>構造化出力 · 8192 tokens</summary>

[![構造化出力 · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## ローカルで起動する

公式の配布ページまたは GitHub Releases から Linux 版を入手してください。インストール前に契約を読み、アーカイブの SHA-256 を照合してから展開します。モデルの重みは別途必要です。対応する NVIDIA ドライバーと一覧にあるシステムライブラリを用意し、bin と lib は同じ親ディレクトリに置いてください。

展開したディレクトリでファイルを確認します。モデルのパスを変更し、起動コマンドをどちらか一つ実行します。分割 GGUF は先頭ファイルを指定し、残りも同じ場所に置きます。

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

別の端末で稼働状態とモデル一覧を確認し、ストリーミング応答をリクエストします。サーバーはローカルでのみ接続を受け付けます。対応モデルでは思考機能が既定で有効です。無効にするにはリクエストに次の項目を追加します。 `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## 利用と配布

- **Free** — 非商用の個人利用、教育、研究に加え、本番運用や第三者へのサービス提供を伴わない企業内評価が可能です。全機能を利用でき、ライセンス上の GPU 数やノード数の上限はありません。
- **Supporter · USD 10** — 月額の任意支援です。利用条件は Free と同じです。
- **Enterprise** — 企業の本番運用、顧客向けのホスティング、第三者向け製品への組み込みには別途契約が必要です。 [Contact@lastremix.com](mailto:Contact@lastremix.com)

自己利用のためのインストール、バックアップ、非公開コンテナは許可されます。公式リンクを共有してください。独自部分を含むエンジンの一般配布は公式経路に限られます。既存の権利および各クライアントと各構成要素のライセンスは維持されます。

本ページは概要です。英語版とスペイン語版の契約およびライブラリの差し替え手順をご確認ください。

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Binarius の機能

対応するエンジンと必要なファイルを別途用意し、以下の例には CLI 1.2 プレビュー版を使ってください。Linux のコーディネーターと Remix 用のキーは自分で決め、ローカル環境で `BINARIUS_COORDINATOR_KEY` に設定します。Binarius はキーを発行しません。Remix の接続先はこのマシン内に限られ、既定のアドレスは `127.0.0.1:8181` です。

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity は計画を保持し、その計画に沿って目標の達成に向けて作業を続けます。CLI 1.2 プレビュー版では、ローカルでテキスト作業の計画を確認して承認し、保存した進捗をもとに作業を再開できます。

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped は同じ層のまとまりを繰り返し使い、パラメーターを増やさずに入力をより深く処理します。繰り返すたびに処理時間が延びます。

`binarius looped glm-5090 1:3:2`

### Remix

Remix では複数のモデルが協力して計画を立て、1 つの回答を作成し、内容を確認します。`--route` を指定すると、モデルを 1 つだけ選びます。

`binarius remix "Hello"`

### Uncensor

Uncensor はモデルを変換せずに、推論時に回答を拒む頻度を減らすことを目指します。この実験的なモードには対応する方向ファイルが必要です。元の重みは変更しません。

`binarius uncensor demo direction.bin`

### Translate

Translate を使うと、GGUF ファイルを変換せずに Binarius で直接実行できます。ほかの形式を使えるかどうかはエンジンの対応状況によって異なり、処理速度も変わる場合があります。

`binarius translate model.gguf`

### Flow

Flow は必要な重みを Hugging Face から順次読み込むため、ダウンロードの完了を待たずにローカルで推論を始められます。実験的な機能で、最終的にファイル全体が転送される場合があります。

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation は 1 つのモデルを複数のマシンの GPU に分割して配置します。1 台のメモリには収まらない大きなモデルも実行できます。

`binarius constellation constellation.json`

### Ressonance

Ressonance は、複数の利用者がモデルと GPU を持ち寄って推論を分担できるようにすることを目指します。実験版では設定済みのサーバーを連携させます。P2P での共有は今後対応する予定です。

`binarius ressonance ressonance.json`

### Nitro

Nitro は複数のトークンを一度に提案する対応ドラフトモデルを使い、処理速度を優先します。速度と精度は条件によって変わります。

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self-destruct では、削除を取り消せないという警告を確認してから、消去するローカルデータの種類を選べます。CLI 1.2 プレビュー版で削除できるのはエイリアスとその設定、保存済みのチャットだけです。モデルファイルは残ります。`--dry-run` では削除せずにエイリアスの件数を確認できます。

`binarius self-destruct --dry-run`
