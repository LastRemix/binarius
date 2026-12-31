<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://github.com/LastRemix/binarius/releases/tag/v1"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#helyi-indítás"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#helyi-indítás"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

# Binarius Inferer v1 · Helyi LLM-futtatás Linuxon

Futtass GGUF és `.binarius` modelleket NVIDIA GPU-kon CUDA segítségével. A [CLI](https://github.com/lastremix/binarius-cli) használatával helyi kiszolgálót indíthatsz, és az API-n keresztül folyamatosan fogadhatod a válaszokat.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

Az inferenciát parancssorból és API-n keresztül RTX 5090 kártyán ellenőriztem. A csomag tartalmazza az RTX 20, 30 és 40 sorozat kódját is. Ezeken a tesztek még hátravannak. A letöltés és a súlyok mellett a kicsomagoláshoz 11 GiB hely szükséges.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## Telepítés Linux x86-64 rendszeren

Csak akkor futtasd a parancsot, ha elfogadod a [bináris fájlok licencfeltételeit](https://github.com/LastRemix/binarius/blob/main/BINARY-LICENSE.md). A telepítő az Inferer v1 stabil kiadását mindkét klienssel együtt telepíti a `sudo` használata nélkül. A parancsok a `~/.local/bin` könyvtárba kerülnek. A csomag nem tartalmaz modellsúlyokat. Az [MIT-licencű CLI](https://github.com/lastremix/binarius-cli) külön is telepíthető.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Generálási sebesség · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 JSON-objektum · A Binarius két kísérleti változata</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [Mindkét mérés](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Feladatonként két futás átlaga egy RTX 5090 kártyán, 2026. 12. 14. Eltérő modellcsomagok, előzetes verzió. [Futások összehasonlítása](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>Próza · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![Próza · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>Beszélgetés · 1200 tokens</summary>

[![Beszélgetés · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>Strukturált kimenet · 8192 tokens</summary>

[![Strukturált kimenet · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Helyi indítás

Töltsd le a Linux-csomagot a hivatalos oldalról vagy a GitHub Releases felületéről. Telepítés előtt olvasd el a szerződést, ellenőrizd a csomag SHA-256 értékét, majd bontsd ki. A modellsúlyokat külön kell beszerezni. Szükség van a megfelelő NVIDIA-illesztőprogramra és a felsorolt rendszerkönyvtárakra. A bin és a lib mappa maradjon egymás mellett.

A kicsomagolt mappában ellenőrizd a fájlokat. Írd át a modell elérési útját, majd válassz egy indítási parancsot. Többrészes GGUF esetén az első részt add meg, a többit tartsd ugyanabban a mappában.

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

Egy másik terminálban ellenőrizd a szolgáltatást, listázd a modelleket, majd kérj folyamatos választ. A kiszolgáló csak helyben érhető el. A támogatott modelleken a következtetés alapból aktív. A kikapcsolásához add a kéréshez ezt a mezőt `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## Használat és terjesztés

- **Free** — Nem kereskedelmi célú személyes, oktatási és kutatási használat, valamint belső vállalati tesztelés éles üzem és harmadik félnek nyújtott szolgáltatás nélkül. Minden funkció elérhető, a licenc nem korlátozza a GPU-k és csomópontok számát.
- **Supporter · USD 10** — Önkéntes havi hozzájárulás a Free jogosultságaival.
- **Enterprise** — Vállalati éles üzemhez, ügyfeleknek nyújtott szolgáltatáshoz vagy másoknak szánt termékbe építéshez külön szerződés szükséges. [Contact@lastremix.com](mailto:Contact@lastremix.com)

Saját telepítések, biztonsági másolatok és privát konténerek engedélyezettek. A hivatalos hivatkozást oszd meg. A zárt motor nyilvános terjesztése a hivatalos csatornákra korlátozódik. A korábbi jogok és a kliensek, illetve összetevők licencei megmaradnak.

Ez tájékoztató összefoglaló. A teljes szerződés angolul és spanyolul érhető el a könyvtárak cseréjére vonatkozó útmutató mellett.

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)
