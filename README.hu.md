<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#helyi-indítás"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#helyi-indítás"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ Csillagozd meg a Binariust a GitHubon</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Csatlakozz a Discordhoz</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Helyi LLM-futtatás Linuxon

Futtass GGUF és `.binarius` modelleket NVIDIA GPU-kon CUDA segítségével. A [CLI](https://github.com/lastremix/binarius-cli) használatával helyi kiszolgálót indíthatsz, és az API-n keresztül folyamatosan fogadhatod a válaszokat.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

Az inferenciát parancssorból és API-n keresztül RTX 5090 kártyán ellenőriztem. A csomag tartalmazza az RTX 20, 30 és 40 sorozat kódját is. Ezeken a tesztek még hátravannak. A letöltés és a súlyok mellett a kicsomagoláshoz 11 GiB hely szükséges.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [A motor használati csomagjai](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Nem kereskedelmi célú személyes, oktatási és kutatási használat, valamint belső vállalati tesztelés éles üzem és harmadik félnek nyújtott szolgáltatás nélkül.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — A havi hozzájárulás önkéntes. A jogosultságok és a funkciók megegyeznek a Free csomagéival. A műszaki támogatás nem garantált. Csatlakozz a Discord-szerverünkhöz és fizetéskor add meg a Discord-felhasználói azonosítódat. A fizetés kézi ellenőrzése után megkapod a Support szerepkört és a későbbi kísérleti verziókat kínáló privát #early-access csatornát. Az esetleges adók külön fizetendők. Lemondás e-mailben. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Lépjen kapcsolatba velünk](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — A motor üzleti célú éles használatához vagy harmadik félnek nyújtott szolgáltatásokhoz előzetesen külön megállapodást kell kötni.

## Telepítés Linux x86-64 rendszeren

Csak akkor futtasd a parancsot, ha elfogadod a [bináris fájlok licencfeltételeit](https://binarius.ai/downloads/v1/BINARY-LICENSE.md). A telepítő az Inferer v1 stabil kiadását mindkét klienssel együtt telepíti a `sudo` használata nélkül. A parancsok a `~/.local/bin` könyvtárba kerülnek. A csomag nem tartalmaz modellsúlyokat. Az [MIT-licencű CLI](https://github.com/lastremix/binarius-cli) külön is telepíthető.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## A kedvenc eszközöddel is működik

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Közvetlen letöltések](https://binarius.ai/#getbin) · [Beállítási útmutatók](https://binarius.ai/#harness) · [Sajtócsomag (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Helyi csevegés kipróbálása · `local` · `http://127.0.0.1:8080/v1`

A T3 Code és az OpenCode használatához indítsd a szervert a `--max-context 65536 --pending-timeout-ms 240000` beállításokkal. A Rex példa új munkamenetet nyit és megőrzi a kimenetet.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Helyi csevegés kipróbálása</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Beállítási útmutatók</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Beállítási útmutatók</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Beállítási útmutatók</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Beállítási útmutatók</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Helyi csevegés kipróbálása</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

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

## A Binarius funkciói

A példákhoz a CLI 1.2 előzetes verzióját használd. A kompatibilis motort és a szükséges fájlokat külön kell beszerezned. A Linux-koordinátorokhoz és a Remixhez te adod meg helyben a `BINARIUS_COORDINATOR_KEY` értékét. A Binarius nem ad ki kulcsokat. A Remix csak ehhez a géphez csatlakozik, alapértelmezés szerint a `127.0.0.1:8181` címen.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Az Infinity egy mentett terv alapján folyamatosan dolgozik a kitűzött cél elérésén. A CLI 1.2 előzetes verziójában átnézheted és jóváhagyhatod egy helyi szöveges feladat tervét, majd a mentett állapottól folytathatod a munkát.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

A Looped ugyanazt a rétegblokkot többször használja, így új paraméterek hozzáadása nélkül mélyebben dolgozza fel a bemenetet. Minden további feldolgozási kör időbe telik.

`binarius looped glm-5090 1:3:2`

### Remix

A Remix használatakor több modell együtt tervezi meg, dolgozza ki és ellenőrzi a közös választ. A `--route` kapcsolóval a Remix egyetlen modellt választ ki.

`binarius remix "Hello"`

### Uncensor

Az Uncensor célja, hogy a modell átalakítása nélkül csökkentse az elutasítások számát a következtetés során. A kísérleti módhoz kompatibilis irányfájl kell. Az eredeti súlyok változatlanok maradnak.

`binarius uncensor demo direction.bin`

### Translate

A Translate segítségével a Binarius közvetlenül, átalakítás nélkül futtatja a GGUF-modelleket. Más formátumokhoz a motor támogatása szükséges. A sebesség változhat.

`binarius translate model.gguf`

### Flow

A Flow a helyi következtetéshez szükség szerint tölti be a súlyokat a Hugging Face-ről, így nem kell megvárnod a teljes letöltést. Ez a kísérleti mód végül akár a teljes fájlt is letöltheti.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

A Constellation egyetlen modellt oszt szét több gép GPU-i között. Így olyan nagy modelleket is futtathatsz, amelyek egy gép memóriájában nem férnének el.

`binarius constellation constellation.json`

### Ressonance

A Ressonance célja, hogy többen közösen használhassák modelljeiket és GPU-ikat a következtetéshez. A kísérleti mód a beállított kiszolgálókat hangolja össze. A gépek közötti közvetlen megosztás (P2P) még tervben van.

`binarius ressonance ressonance.json`

### Nitro

A Nitro a sebességet helyezi előtérbe. Egy kompatibilis segédmodell egyszerre több tokent javasol. A sebesség és a pontosság változhat.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

A Self-destruct figyelmeztet, hogy a törlés nem vonható vissza, majd kiválaszthatod a törlendő helyi adatok kategóriáit. A CLI 1.2 előzetes verziója csak az álneveket, a hozzájuk tartozó beállításokat és a mentett beszélgetéseket törli. A modellfájlok megmaradnak. A `--dry-run` törlés nélkül számolja meg az álneveket.

`binarius self-destruct --dry-run`
