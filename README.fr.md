<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#démarrage-local"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#démarrage-local"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ Donnez une étoile à Binarius sur GitHub</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Rejoignez notre Discord</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Inférence locale de LLM sous Linux

Exécutez des modèles GGUF et `.binarius` sur des GPU NVIDIA avec CUDA. Lancez un serveur local avec la [CLI](https://github.com/lastremix/binarius-cli) et recevez les réponses du chat en continu via l’API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

J’ai vérifié l’inférence en ligne de commande et via l’API sur une RTX 5090. Le code pour les RTX 20, 30 et 40 est inclus. Les essais sur ces trois générations restent à faire. Prévoir 11 Gio pour l’extraction en plus du téléchargement et des poids.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [Formules d’utilisation du moteur](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Usage personnel, enseignement et recherche à des fins non commerciales. Évaluation interne en entreprise hors production et sans prestation de services à des tiers.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — La contribution mensuelle est facultative. Les droits et les fonctionnalités restent identiques à ceux de Free, sans garantie d’assistance technique. Rejoins notre Discord et indique ton identifiant utilisateur Discord au paiement. Nous vérifions le paiement manuellement pour donner le rôle Support et l’accès au salon privé #early-access dédié aux futures versions expérimentales. Taxes en sus le cas échéant. Résiliation par e-mail. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Contactez-nous](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — Un accord distinct est nécessaire avant d’utiliser le moteur en production commerciale ou de fournir des services à des tiers.

## Installation sous Linux x86-64

Exécutez cette commande uniquement si vous acceptez les [conditions de licence des binaires](https://binarius.ai/downloads/v1/BINARY-LICENSE.md). Elle installe la version stable d’Inferer v1 et ses deux clients sans `sudo`. Les commandes sont placées dans `~/.local/bin`. Les poids des modèles sont exclus. Vous pouvez aussi installer séparément la [CLI sous licence MIT](https://github.com/lastremix/binarius-cli).

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Compatible avec votre outil préféré

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Téléchargements directs](https://binarius.ai/#getbin) · [Guides de configuration](https://binarius.ai/#harness) · [Kit de presse (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Essayer le chat local · `local` · `http://127.0.0.1:8080/v1`

Pour T3 Code et OpenCode, démarrez le serveur avec `--max-context 65536 --pending-timeout-ms 240000`. Dans Rex, cet exemple ouvre une session et conserve le résultat.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Essayer le chat local</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Guides de configuration</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Guides de configuration</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Guides de configuration</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Guides de configuration</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Essayer le chat local</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## Vitesse de génération · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 objets JSON · Deux versions expérimentales de Binarius</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [Voir les deux essais](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Moyenne de deux essais par tâche sur une RTX 5090, le 14/12/2026. Paquets différents. Version préliminaire. [Comparer les essais](https://binarius.ai/benchmarks/?set=14&workload=prose)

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
<summary>Sortie structurée · 8192 tokens</summary>

[![Sortie structurée · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Démarrage local

Téléchargez l’archive Linux depuis la page officielle ou GitHub Releases. Lisez le contrat avant installation, vérifiez la somme SHA-256 et décompressez le fichier. Les poids sont fournis séparément. Installez le pilote NVIDIA adapté et les bibliothèques indiquées. Gardez bin et lib côte à côte.

Vérifiez les fichiers depuis le dossier extrait. Remplacez le chemin du modèle et lancez une seule commande de démarrage. Pour un GGUF fractionné, indiquez le premier fichier et gardez les autres dans le même dossier.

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

Dans un autre terminal, vérifiez le service, affichez les modèles et envoyez une requête en continu. Le serveur écoute uniquement en local. Sur les modèles compatibles, le raisonnement est actif par défaut. Pour le désactiver, ajoutez à la requête `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## Utilisation et distribution

- **Free** — Usage personnel, enseignement et recherche à des fins non commerciales, ainsi qu’évaluation interne en entreprise hors production et sans service à des tiers. Toutes les fonctions sont disponibles sans plafond de licence par GPU ou par nœud.
- **Supporter · USD 10** — Contribution mensuelle facultative avec les mêmes droits que Free.
- **Enterprise** — Un accord distinct est requis pour la production en entreprise, les services hébergés pour des clients ou l’intégration à des produits destinés à des tiers. [Contact@lastremix.com](mailto:Contact@lastremix.com)

Les installations pour votre usage, les sauvegardes et les conteneurs privés sont autorisés. Partagez le lien officiel. La distribution publique du moteur propriétaire est réservée aux canaux officiels. Les droits antérieurs et les licences des clients et des composants restent en vigueur.

Ce résumé est indicatif. Consultez le contrat en anglais ou en espagnol et les instructions de remplacement des bibliothèques.

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Les fonctions de Binarius

Pour ces exemples, utilisez la version préliminaire de la CLI 1.2. Procurez-vous séparément un moteur compatible et les fichiers nécessaires. Pour les coordinateurs Linux et Remix, choisissez vous-même la valeur de `BINARIUS_COORDINATOR_KEY` en local. Binarius ne délivre pas de clés. Remix se connecte uniquement à cette machine, par défaut à `127.0.0.1:8181`.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity poursuit un objectif en suivant un plan persistant. Dans la version préliminaire de la CLI 1.2, vous pouvez vérifier et approuver le plan d’une tâche textuelle locale, puis reprendre le travail à partir du dernier état enregistré.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped réutilise un bloc de couches pour traiter l’entrée plus en profondeur sans ajouter de paramètres. Chaque passage supplémentaire prend du temps.

`binarius looped glm-5090 1:3:2`

### Remix

Avec Remix, plusieurs modèles élaborent un plan, rédigent une réponse commune et la vérifient ensemble. L’option `--route` sélectionne un seul modèle.

`binarius remix "Hello"`

### Uncensor

Uncensor vise à réduire les refus pendant l’inférence sans convertir le modèle. Ce mode expérimental nécessite un fichier de direction compatible et préserve les poids d’origine.

`binarius uncensor demo direction.bin`

### Translate

Avec Translate, Binarius exécute directement les modèles GGUF sans les convertir. Les autres formats dépendent de la prise en charge par le moteur. La vitesse peut varier.

`binarius translate model.gguf`

### Flow

Flow charge les poids à la demande depuis Hugging Face pour lancer l’inférence locale sans attendre la fin du téléchargement. Ce mode expérimental peut transférer la totalité du fichier.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation répartit un même modèle entre les GPU de plusieurs machines. Vous pouvez ainsi utiliser des modèles trop volumineux pour la mémoire d’une seule machine.

`binarius constellation constellation.json`

### Ressonance

Ressonance vise à permettre à plusieurs personnes de mettre en commun leurs modèles et leurs GPU pour l’inférence. Le mode expérimental coordonne les serveurs configurés. Le partage de pair à pair (P2P) est prévu.

`binarius ressonance ressonance.json`

### Nitro

Nitro privilégie la vitesse grâce à un modèle auxiliaire compatible qui propose plusieurs tokens à la fois. La vitesse et la précision peuvent varier.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self-destruct vous avertit que la suppression est irréversible, puis vous laisse choisir les catégories de données locales à effacer. La version préliminaire de la CLI 1.2 ne supprime que les alias, leurs réglages et leurs conversations enregistrées. Les fichiers de modèles restent intacts. `--dry-run` compte les alias sans rien effacer.

`binarius self-destruct --dry-run`
