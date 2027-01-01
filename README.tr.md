<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#yerel-başlatma"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#yerel-başlatma"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ GitHub’da yıldız verin</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Discord’a katılın</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Linux üzerinde yerel LLM çıkarımı

GGUF ve `.binarius` modellerini NVIDIA GPU’larda CUDA ile çalıştırın. [CLI](https://github.com/lastremix/binarius-cli) üzerinden yerel bir sunucu başlatın ve sohbet yanıtlarını API üzerinden akış halinde alın.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

Komut satırı ve API üzerinden çıkarımı RTX 5090 üzerinde doğruladım. RTX 20, 30 ve 40 için de kod var. Bu üç nesilde testler henüz yapılmadı. İndirme ve ağırlıklar için gereken alana ek olarak arşivi açmak için 11 GiB ayırın.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [Motor kullanım planları](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Ticari olmayan kişisel kullanım, eğitim ve araştırma için uygundur. Şirketler üretime geçmeden ve üçüncü taraflara hizmet sunmadan motoru kendi bünyelerinde değerlendirebilir.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — Aylık katkı isteğe bağlıdır. Kullanım hakları ve sunulan özellikler Free ile aynıdır. Teknik destek garantisi verilmez. Discord sunucumuza katılın ve ödeme sırasında Discord kullanıcı kimliğinizi girin. Ödemenizi elle doğruladıktan sonra Support rolünü ve gelecek deneysel sürümleri erkenden sunan özel #early-access kanalına erişimi veriyoruz. Varsa vergiler ayrıca eklenir. E-postayla iptal edebilirsiniz. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Bize ulaşın](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — Motoru ticari amaçla üretim ortamında kullanmak veya üçüncü taraflara hizmet sunmak için önceden ayrı bir sözleşme yapmak gerekir.

## Linux x86-64 üzerinde kurulum

Bu komutu yalnızca [ikili dosyaların lisans sözleşmesini](https://binarius.ai/downloads/v1/BINARY-LICENSE.md) kabul ediyorsanız çalıştırın. Komut, Inferer v1’in kararlı sürümünü iki istemcisiyle birlikte `sudo` kullanmadan kurar. Komutlar `~/.local/bin` dizinine yerleştirilir. Model ağırlıkları pakete dahil değildir. [MIT lisanslı CLI](https://github.com/lastremix/binarius-cli) aracını ayrı olarak da kurabilirsiniz.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Favori aracınızla uyumlu

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Doğrudan indirme](https://binarius.ai/#getbin) · [Kurulum kılavuzları](https://binarius.ai/#harness) · [Basın kiti (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Yerel sohbeti deneyin · `local` · `http://127.0.0.1:8080/v1`

T3 Code ve OpenCode için sunucuyu `--max-context 65536 --pending-timeout-ms 240000` ile başlatın. Rex örneği yeni bir oturum açar ve çıktıyı saklar.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Yerel sohbeti deneyin</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Kurulum kılavuzları</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Kurulum kılavuzları</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Kurulum kılavuzları</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Kurulum kılavuzları</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Yerel sohbeti deneyin</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## Üretim hızı · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 JSON nesnesi · İki deneysel Binarius sürümü</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [İki ölçümü de gör](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Tek RTX 5090 üzerinde görev başına iki çalıştırmanın ortalaması, 14.12.2026. Farklı model paketleri, ön sürüm. [Sonuçları karşılaştır](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>Düzyazı · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![Düzyazı · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>Sohbet · 1200 tokens</summary>

[![Sohbet · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>Yapılandırılmış çıktı · 8192 tokens</summary>

[![Yapılandırılmış çıktı · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Yerel başlatma

Linux arşivini resmî sayfadan veya GitHub Releases üzerinden indirin. Kurulumdan önce sözleşmeyi okuyun, arşivin SHA-256 değerini doğrulayın ve arşivi açın. Model ağırlıkları ayrı sağlanır. Uyumlu NVIDIA sürücüsü ve listelenen sistem kitaplıkları gerekir. bin ile lib klasörlerini yan yana tutun.

Dosyaları arşivi açtığınız dizinde doğrulayın. Model yolunu değiştirip başlatma komutlarından yalnızca birini çalıştırın. Parçalı GGUF dosyalarında ilk parçayı belirtin ve diğerlerini aynı dizinde tutun.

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

İkinci bir terminalde hizmeti denetleyin, modelleri listeleyin ve akış yanıtı isteyin. Sunucu yalnızca yerel bağlantıları dinler. Desteklenen modellerde akıl yürütme varsayılan olarak açıktır. Kapatmak için isteğe şu alanı ekleyin `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## Kullanım ve dağıtım

- **Free** — Ticari olmayan kişisel kullanım, eğitim ve araştırma ile üretime geçmeden ve üçüncü taraflara hizmet sunmadan yapılan şirket içi değerlendirme. Lisans tüm özellikleri kapsar ve GPU veya düğüm sayısını sınırlamaz.
- **Supporter · USD 10** — Free ile aynı hakları sağlayan isteğe bağlı aylık katkı.
- **Enterprise** — Şirket içi üretim, müşterilere barındırılan hizmet sunma veya üçüncü taraflara yönelik ürünlere ekleme için ayrı bir sözleşme gerekir. [Contact@lastremix.com](mailto:Contact@lastremix.com)

Kendi kurulumlarınıza, yedeklerinize ve özel konteynerlerinize izin verilir. Resmî bağlantıyı paylaşabilirsiniz. Kapalı motorun herkese açık dağıtımı resmî kanallarla sınırlıdır. Önceden tanınan haklar ile istemci ve bileşen lisansları korunur.

Bu özet bilgi amaçlıdır. İngilizce ve İspanyolca sözleşmeye ve kitaplık değiştirme talimatlarına aşağıdan ulaşabilirsiniz.

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Binarius özellikleri

Uyumlu bir motoru ve gerekli dosyaları ayrıca edinin. Bu örnekler için CLI 1.2 önizlemesini kullanın. Linux koordinatörleri ve Remix için anahtarı kendiniz seçip yerel ortamda `BINARIUS_COORDINATOR_KEY` değişkenine atayın. Binarius anahtar vermez. Remix yalnızca bu bilgisayara bağlanır. Varsayılan adres `127.0.0.1:8181` olarak ayarlanmıştır.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity, kalıcı bir planı izleyerek bir hedefe ulaşmak için çalışmayı sürdürür. CLI 1.2 önizlemesinde metin görevinin planını yerel olarak inceleyip onaylayabilir, ardından kaydedilen noktadan devam edebilirsiniz.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped, aynı katman bloğunu tekrar kullanarak parametre sayısını artırmadan girdiyi daha derinlemesine işler. Her ek geçiş zaman alır.

`binarius looped glm-5090 1:3:2`

### Remix

Remix ile birden fazla model birlikte plan yapar, tek bir yanıt hazırlar ve bu yanıtı gözden geçirir. `--route` seçeneği yalnızca bir model seçer.

`binarius remix "Hello"`

### Uncensor

Uncensor, çıkarım sırasında modelin yanıt vermeyi reddetme sıklığını azaltmayı amaçlar. Modeli dönüştürmeniz gerekmez. Bu deneysel mod uyumlu bir yön dosyası gerektirir ve özgün ağırlıkları değiştirmez.

`binarius uncensor demo direction.bin`

### Translate

Translate, GGUF dosyalarını dönüştürmeden doğrudan Binarius üzerinde çalıştırır. Diğer biçimlerin kullanılabilmesi motorun desteğine bağlıdır. Hız değişebilir.

`binarius translate model.gguf`

### Flow

Flow, ağırlıkları gerektiğinde Hugging Face üzerinden parça parça alır. Böylece dosyanın tamamının indirilmesini beklemeden yerel çıkarıma başlayabilirsiniz. Bu deneysel özellik kullanım sırasında dosyanın tamamını aktarabilir.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation, tek bir modeli farklı bilgisayarlardaki GPU’lara dağıtır. Böylece tek bir bilgisayarın belleğine sığmayan büyük modelleri de çalıştırabilirsiniz.

`binarius constellation constellation.json`

### Ressonance

Ressonance, kullanıcıların modellerini ve GPU’larını paylaşarak çıkarım işini birlikte yürütmesini amaçlar. Deneysel sürüm, yapılandırılmış sunucuları koordine eder. Eşler arası paylaşım (P2P) ilerisi için planlanıyor.

`binarius ressonance ressonance.json`

### Nitro

Nitro, aynı anda birden fazla token öneren uyumlu bir taslak model kullanarak hıza öncelik verir. Hız ve doğruluk değişebilir.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self-destruct, silme işleminin geri alınamayacağı uyarısını gösterdikten sonra hangi yerel veri türlerini sileceğinizi seçmenizi sağlar. CLI 1.2 önizlemesi yalnızca takma adları, bunların ayarlarını ve kayıtlı sohbetleri siler. Model dosyaları korunur. `--dry-run` hiçbir şeyi silmeden takma adları sayar.

`binarius self-destruct --dry-run`
