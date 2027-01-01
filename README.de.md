<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#lokaler-start"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#lokaler-start"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ Gib Binarius auf GitHub einen Stern</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Tritt unserem Discord bei</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Lokale LLM-Inferenz unter Linux

Führe GGUF- und `.binarius`-Modelle mit CUDA auf NVIDIA-GPUs aus. Starte über die [CLI](https://github.com/lastremix/binarius-cli) einen lokalen Server und empfange Chatantworten als Stream über die API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

Ich habe die Inferenz über CLI und API auf einer RTX 5090 geprüft. Code für RTX 20, 30 und 40 ist enthalten. Tests auf diesen drei Generationen stehen noch aus. Zum Entpacken sind zusätzlich zum Download und den Gewichten 11 GiB einzuplanen.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [Nutzungspläne für die Engine](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Persönliche Nutzung, Bildung und Forschung zu nichtkommerziellen Zwecken. Unternehmen dürfen die Engine intern testen, ohne Produktivbetrieb oder Dienste für Dritte.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — Der monatliche Beitrag ist freiwillig. Rechte und Funktionen bleiben wie bei Free. Technischer Support ist nicht garantiert. Tritt unserem Discord bei und gib beim Bezahlen deine Discord-Benutzer-ID an. Nach manueller Zahlungsprüfung erhältst du die Rolle Support und Zugang zum privaten Kanal #early-access für künftige experimentelle Versionen. Zuzüglich anfallender Steuern. Kündigung per E-Mail. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Kontakt aufnehmen](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — Für den kommerziellen Produktivbetrieb der Engine oder die Erbringung von Diensten für Dritte ist vorab eine gesonderte Vereinbarung erforderlich.

## Installation unter Linux x86-64

Führe diesen Befehl nur aus, wenn du die [Lizenzbedingungen für die Binärdateien](https://binarius.ai/downloads/v1/BINARY-LICENSE.md) akzeptierst. Er installiert die stabile Version von Inferer v1 und beide Clients gemeinsam ohne `sudo`. Die Befehle liegen in `~/.local/bin`. Modellgewichte sind nicht enthalten. Du kannst die [CLI unter MIT-Lizenz](https://github.com/lastremix/binarius-cli) auch separat installieren.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Kompatibel mit deinem Lieblingstool

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Direkte Downloads](https://binarius.ai/#getbin) · [Einrichtung](https://binarius.ai/#harness) · [Pressekit (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Lokalen Chat testen · `local` · `http://127.0.0.1:8080/v1`

Starte den Server für T3 Code und OpenCode mit `--max-context 65536 --pending-timeout-ms 240000`. In Rex öffnet das Beispiel eine neue Sitzung und hält die Ausgabe bereit.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Lokalen Chat testen</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Einrichtung</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Einrichtung</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Einrichtung</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Einrichtung</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Lokalen Chat testen</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## Generierungsgeschwindigkeit · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 JSON-Objekte · Zwei experimentelle Binarius-Versionen</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [Beide Läufe anzeigen](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Mittelwert aus zwei Läufen pro Aufgabe auf einer RTX 5090, 14.12.2026. Verschiedene Modellpakete. Vorabversion. [Läufe vergleichen](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>Prosa · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![Prosa · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>Dialog · 1200 tokens</summary>

[![Dialog · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>Strukturierte Ausgabe · 8192 tokens</summary>

[![Strukturierte Ausgabe · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Lokaler Start

Lade das Linux-Archiv über den offiziellen Download oder GitHub Releases. Lies vor der Installation die Lizenz. Prüfe die SHA-256-Prüfsumme des Archivs und entpacke es. Die Modellgewichte sind separat erhältlich. Du brauchst einen passenden NVIDIA-Treiber und die aufgeführten Systembibliotheken. Lass bin und lib im selben Verzeichnis.

Führe die Prüfung im entpackten Verzeichnis aus. Ersetze den Modellpfad und starte nur einen der beiden Befehle. Für aufgeteilte GGUF-Dateien gib den ersten Teil an und lass alle Teile zusammen.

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

Öffne ein zweites Terminal. Prüfe den Dienst, liste die Modelle auf und sende eine Streaming-Anfrage. Der Server lauscht nur lokal. Bei unterstützten Modellen ist das Schlussfolgern standardmäßig aktiv. Zum Abschalten ergänze die Anfrage um `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## Nutzung und Weitergabe

- **Free** — Persönliche Nutzung, Lehre und Forschung zu nichtkommerziellen Zwecken sowie interne Tests in Unternehmen ohne Produktivbetrieb oder Dienste für Dritte. Alle Funktionen ohne lizenzbedingte GPU- oder Knotenlimits.
- **Supporter · USD 10** — Freiwilliger Monatsbeitrag mit denselben Rechten wie Free.
- **Enterprise** — Für den Produktivbetrieb in Unternehmen, gehostete Kundendienste oder die Einbindung in Produkte für Dritte ist eine gesonderte Vereinbarung erforderlich. [Contact@lastremix.com](mailto:Contact@lastremix.com)

Eigene Installationen, Sicherungskopien und private Container sind zulässig. Teile den offiziellen Link. Die öffentliche Verteilung des proprietären Motors bleibt den offiziellen Kanälen vorbehalten. Bestehende Rechte und die Lizenzen der CLI und anderer Komponenten bleiben erhalten.

Der folgende Überblick dient zur Orientierung. Die englische und spanische Fassung der Vereinbarung sowie die Hinweise zu austauschbaren Bibliotheken sind hier verlinkt.

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Binarius im Überblick

Für diese Beispiele brauchst du die Vorschau der CLI 1.2. Eine kompatible Engine und die nötigen Dateien besorgst du separat. Für die Linux-Koordinatoren und Remix legst du den Wert von `BINARIUS_COORDINATOR_KEY` lokal selbst fest. Binarius vergibt keine Schlüssel. Remix verbindet sich nur mit diesem Rechner, standardmäßig über `127.0.0.1:8181`.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity verfolgt ein Ziel, indem es einen gespeicherten Plan kontinuierlich abarbeitet. In der Vorschau der CLI 1.2 prüfst du den Plan für eine lokale Textaufgabe und gibst ihn frei. Später kannst du am letzten Speicherpunkt weiterarbeiten.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped durchläuft denselben Block von Modellschichten mehrfach, um die Eingabe ohne zusätzliche Parameter gründlicher zu verarbeiten. Jeder weitere Durchlauf kostet Zeit.

`binarius looped glm-5090 1:3:2`

### Remix

Mit Remix planen, erarbeiten und prüfen mehrere Modelle gemeinsam eine Antwort. Mit `--route` wählt Remix nur ein Modell aus.

`binarius remix "Hello"`

### Uncensor

Uncensor soll bei der Inferenz die Zahl der abgelehnten Anfragen verringern, ohne das Modell zu konvertieren. Der experimentelle Modus erfordert eine kompatible Richtungsdatei und lässt die ursprünglichen Gewichte unverändert.

`binarius uncensor demo direction.bin`

### Translate

Mit Translate führt Binarius GGUF-Modelle direkt und ohne Konvertierung aus. Andere Formate müssen von der Engine unterstützt werden. Die Geschwindigkeit kann variieren.

`binarius translate model.gguf`

### Flow

Flow lädt die Gewichte für die lokale Inferenz bei Bedarf von Hugging Face nach. Du kannst beginnen, bevor der Download abgeschlossen ist. Der experimentelle Modus kann dabei die gesamte Datei übertragen.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation verteilt ein Modell auf die GPUs mehrerer Rechner. So kannst du größere Modelle nutzen, als in den Speicher eines einzelnen Rechners passen.

`binarius constellation constellation.json`

### Ressonance

Mit Ressonance sollen mehrere Personen ihre Modelle und GPUs gemeinsam für die Inferenz nutzen können. Der experimentelle Modus koordiniert konfigurierte Server. Die direkte Freigabe per Peer-to-Peer (P2P) ist geplant.

`binarius ressonance ressonance.json`

### Nitro

Nitro setzt auf Geschwindigkeit. Ein kompatibles Entwurfsmodell schlägt mehrere Tokens auf einmal vor. Geschwindigkeit und Genauigkeit können variieren.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self-destruct warnt dich, dass die Löschung unwiderruflich ist. Danach wählst du die lokalen Datenkategorien aus. Die Vorschau der CLI 1.2 löscht nur Alias-Einträge mit ihren Einstellungen und gespeicherten Chats. Modelldateien bleiben erhalten. `--dry-run` zählt die Einträge, ohne sie zu löschen.

`binarius self-destruct --dry-run`
