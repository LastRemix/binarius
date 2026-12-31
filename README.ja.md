<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#ローカルで起動する"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#ローカルで起動する"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

# Binarius Inferer v1 · Linux でのローカル LLM 推論

CUDA を使い、NVIDIA GPU で GGUF と `.binarius` のモデルを実行できます。[CLI](https://github.com/lastremix/binarius-cli) からローカルサーバーを起動し、API 経由でチャットの応答をストリーミングで受け取れます。

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

RTX 5090 で端末と API からの推論を確認しました。RTX 20、30、40 シリーズ向けのコードも含みますが、これらの実機では未検証です。ダウンロードと重みの保存領域に加え、展開用に 11 GiB を確保してください。

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [エンジンの利用プラン](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — 非商用の個人利用・教育・研究に使えます。企業の社内評価は、本番運用や第三者へのサービス提供を伴わない場合に限ります。
- **[SUPPORT · USD 10](mailto:Contact@lastremix.com?subject=Binarius%20Support%20%2410%20monthly)** — 毎月の支援は任意です。利用権限と機能は Free と同じで、技術サポートの提供は保証されません。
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
