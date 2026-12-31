<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://github.com/LastRemix/binarius/releases/tag/v1"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#démarrage-local"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#démarrage-local"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

# Binarius Inferer v1 · Inférence locale de LLM sous Linux

Exécutez des modèles GGUF et `.binarius` sur des GPU NVIDIA avec CUDA. Lancez un serveur local avec la [CLI](https://github.com/lastremix/binarius-cli) et recevez les réponses du chat en continu via l’API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

J’ai vérifié l’inférence en ligne de commande et via l’API sur une RTX 5090. Le code pour les RTX 20, 30 et 40 est inclus. Les essais sur ces trois générations restent à faire. Prévoir 11 Gio pour l’extraction en plus du téléchargement et des poids.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## Installation sous Linux x86-64

Exécutez cette commande uniquement si vous acceptez les [conditions de licence des binaires](https://github.com/LastRemix/binarius/blob/main/BINARY-LICENSE.md). Elle installe la version stable d’Inferer v1 et ses deux clients sans `sudo`. Les commandes sont placées dans `~/.local/bin`. Les poids des modèles sont exclus. Vous pouvez aussi installer séparément la [CLI sous licence MIT](https://github.com/lastremix/binarius-cli).

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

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
