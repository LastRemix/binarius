<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#início-local"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#início-local"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ Dê uma estrela no GitHub</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Entre no nosso Discord</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Inferência local de LLM no Linux

Execute modelos GGUF e `.binarius` em GPUs NVIDIA com CUDA. Use a [CLI](https://github.com/lastremix/binarius-cli) para iniciar um servidor local e receber respostas de chat em streaming pela API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

Verifiquei a inferência pela linha de comando e pela API em uma RTX 5090. O pacote inclui código para RTX 20, 30 e 40. Faltam testes nessas três gerações. Reserve 11 GiB para a extração, além do espaço para o download e os pesos.

**Linux x86-64 · NVIDIA Blackwell sm_120a** · [GitHub Releases](https://github.com/lastremix/binarius/releases) · [Linux](docs/dependencies.txt)

## [Planos de uso do motor](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Uso pessoal, educacional e de pesquisa sem fins comerciais. Empresas podem avaliar o motor internamente, fora de produção e sem prestar serviços a terceiros.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — A contribuição mensal é voluntária. Você mantém as mesmas permissões e funcionalidades do Free, sem garantia de suporte técnico. Entre no nosso Discord e informe seu ID de usuário do Discord ao pagar. Confirmamos o pagamento manualmente para liberar o cargo Support e o canal privado #early-access com acesso antecipado a futuras versões experimentais. Impostos aplicáveis à parte. Cancele por e-mail. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Fale conosco](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — É preciso firmar um acordo separado antes de usar o motor em produção comercial ou prestar serviços a terceiros.

## Instalação no Linux x86-64

Execute este comando somente se aceitar o [contrato de licença dos binários](https://binarius.ai/downloads/v1/BINARY-LICENSE.md). Ele instala a versão estável do Inferer v1 junto com os dois clientes, sem usar `sudo`. Os comandos ficam em `~/.local/bin`. Os pesos dos modelos não estão incluídos. Você também pode instalar a [CLI com licença MIT](https://github.com/lastremix/binarius-cli) separadamente.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Compatível com sua ferramenta favorita

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Downloads diretos](https://binarius.ai/#getbin) · [Guias de configuração](https://binarius.ai/#harness) · [Kit de imprensa (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Teste o chat local · `local` · `http://127.0.0.1:8080/v1`

Para T3 Code e OpenCode, inicie o servidor com `--max-context 65536 --pending-timeout-ms 240000`. No Rex, o exemplo cria uma sessão e mantém a saída disponível.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Teste o chat local</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Guias de configuração</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Guias de configuração</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Guias de configuração</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Guias de configuração</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Teste o chat local</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## Velocidade de geração · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 objetos JSON · Duas versões experimentais do Binarius</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [Ver as duas execuções](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Média de duas execuções por tarefa em uma RTX 5090, 14/12/2026. Pacotes diferentes. Versão preliminar. [Comparar execuções](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>Prosa · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![Prosa · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>Conversa · 1200 tokens</summary>

[![Conversa · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>Saída estruturada · 8192 tokens</summary>

[![Saída estruturada · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Início local

Baixe o pacote Linux pela página oficial ou pelo GitHub Releases. Leia o contrato antes da instalação, confira a soma SHA-256 e extraia o arquivo. Os pesos são obtidos separadamente. Use um driver NVIDIA compatível e as bibliotecas indicadas. Mantenha bin e lib lado a lado.

Confira os arquivos na pasta extraída. Troque o caminho pelo do seu modelo e use apenas um dos comandos de inicialização. Para GGUF dividido, indique a primeira parte e deixe as demais na mesma pasta.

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

Em outro terminal, consulte o estado do serviço, liste os modelos e envie uma solicitação com resposta progressiva. O servidor escuta apenas localmente. Nos modelos compatíveis, o raciocínio vem ativado. Para desativá-lo, inclua na solicitação `"enable_thinking":false`

```sh
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"19 × 17 = ?"}],"stream":true,"max_tokens":128}'
```

[Constellation · GLM-5.3-Flash](docs/constellation.md) · [API · Linux](docs/coordinators.md)

## Uso e distribuição

- **Free** — Uso pessoal, educacional e de pesquisa sem fins comerciais e avaliação interna por empresas fora de produção e sem serviço a terceiros. Inclui todos os recursos, sem limite de licença por GPU ou nó.
- **Supporter · USD 10** — Contribuição mensal opcional com os mesmos direitos do Free.
- **Enterprise** — A produção empresarial, os serviços hospedados para clientes e a integração em produtos para terceiros exigem contrato separado. [Contact@lastremix.com](mailto:Contact@lastremix.com)

São permitidos instalações próprias, backups e contêineres privados. Compartilhe o link oficial. A distribuição pública do motor proprietário fica reservada aos canais oficiais. Direitos anteriores e licenças dos clientes e componentes continuam em vigor.

Resumo informativo. Consulte o contrato em inglês ou espanhol e as instruções para substituir as bibliotecas.

[English](BINARY-LICENSE.md) · [Español](LICENCIA-BINARIA.md) · [CLI · MIT](notices/cli/LICENSE) · [FFmpeg 8.1.4 · LGPL 2.1+](source/README.md) · [CUDA](notices/CUDA-EULA.txt) · [Apache 2.0](notices/ORIGINS.md) · [©](notices/INDEX.md)

## Recursos do Binarius

Use a prévia da CLI 1.2 para estes exemplos. Obtenha separadamente um motor compatível e os arquivos necessários. Para os coordenadores Linux e o Remix, você escolhe localmente o valor de `BINARIUS_COORDINATOR_KEY`. O Binarius não emite chaves. O Remix se conecta apenas a esta máquina e usa `127.0.0.1:8181` por padrão.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

O Infinity trabalha de forma contínua para atingir um objetivo seguindo um plano persistente. Na prévia da CLI 1.2, você pode revisar e aprovar o plano de uma tarefa de texto local e retomar o trabalho a partir do progresso salvo.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

O Looped reutiliza um bloco de camadas para processar a entrada com mais profundidade sem adicionar parâmetros. Cada passagem extra leva tempo.

`binarius looped glm-5090 1:3:2`

### Remix

Com o Remix, vários modelos planejam, elaboram e revisam uma resposta em conjunto. A opção `--route` seleciona um único modelo.

`binarius remix "Hello"`

### Uncensor

O Uncensor busca reduzir as recusas durante a inferência sem converter o modelo. Esse modo experimental exige um arquivo de direção compatível e mantém os pesos originais intactos.

`binarius uncensor demo direction.bin`

### Translate

Com o Translate, o Binarius executa modelos GGUF diretamente, sem conversão. Outros formatos dependem do suporte do motor. A velocidade pode variar.

`binarius translate model.gguf`

### Flow

O Flow carrega os pesos sob demanda a partir do Hugging Face para iniciar a inferência local sem esperar o fim do download. Esse modo experimental pode transferir o arquivo inteiro.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

O Constellation divide um modelo entre GPUs de máquinas diferentes. Assim, você pode usar modelos maiores do que a memória de uma única máquina comporta.

`binarius constellation constellation.json`

### Ressonance

O Ressonance tem como objetivo reunir modelos e GPUs de várias pessoas para que elas façam inferências em conjunto. O modo experimental coordena os servidores configurados. O compartilhamento direto entre pares (P2P) está nos planos.

`binarius ressonance ressonance.json`

### Nitro

O Nitro prioriza a velocidade com um modelo auxiliar compatível que propõe vários tokens de uma só vez. A velocidade e a precisão podem variar.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

O Self-destruct avisa que a exclusão é irreversível e deixa você escolher quais categorias de dados locais apagar. A prévia da CLI 1.2 remove apenas os aliases, suas configurações e as conversas salvas. Os arquivos dos modelos ficam intactos. `--dry-run` conta os aliases sem apagar nada.

`binarius self-destruct --dry-run`
