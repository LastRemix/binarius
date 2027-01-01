<p align="center"><img src="docs/assets/cover.svg" width="100%" alt="Binarius Inferer v1"></p>

<p align="center">
  <a href="https://binarius.ai/#getbin"><img height="28" alt="Release v1" src="docs/assets/badge-v1.svg"></a>
  <a href="docs/dependencies.txt"><img height="28" alt="Linux x64" src="docs/assets/badge-linux.svg"></a>
  <a href="#arranque-local"><img height="28" alt="API Chat" src="docs/assets/badge-api.svg"></a>
  <a href="notices/CUDA-EULA.txt"><img height="28" alt="NVIDIA CUDA" src="docs/assets/badge-cuda.svg"></a>
  <a href="#arranque-local"><img height="28" alt="Model GGUF" src="docs/assets/badge-gguf.svg"></a>
</p>

<p align="center"><a href="https://github.com/LastRemix/binarius"><strong>★ Dejá una estrella en GitHub</strong></a> &nbsp; · &nbsp; <a href="https://discord.gg/VUFTh97VzU">Sumate a Discord</a> &nbsp; · &nbsp; <a href="https://binarius.ai/docs/">Docs EN</a> / <a href="https://binarius.ai/docs/es/">ES</a></p>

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

# Binarius Inferer v1 · Inferencia local de LLM en Linux

Ejecutá modelos GGUF y `.binarius` en GPU NVIDIA con CUDA. Usá la [CLI](https://github.com/lastremix/binarius-cli) para iniciar un servidor local y recibir respuestas de chat por streaming desde la API.

[English](README.md) · [Español](LEEME.md) · [Deutsch](README.de.md) · [Français](README.fr.md) · [Português (Brasil)](README.pt-BR.md) · [Magyar](README.hu.md) · [Türkçe](README.tr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [简体中文](README.zh-CN.md)

**Linux x86-64 · RTX 5090 · `GLIBC_2.44` · `GLIBCXX_3.4.32`**

Comprobé inferencia por terminal y API en una RTX 5090. La compilación también contiene código para RTX 20, 30 y 40. La ejecución en esas tres generaciones sigue pendiente. Reservá 11 GiB libres para extraer el contenido, además del espacio para la descarga y los pesos.

Antes de instalar, leé el [acuerdo](LICENCIA-BINARIA.md) ([inglés](BINARY-LICENSE.md)), verificá la huella del archivo Linux de [GitHub Releases](https://github.com/lastremix/binarius/releases) y extraelo. El archivo automático del repositorio solo incluye documentación, avisos y fuentes de bibliotecas.

Los dos modos de coordinación requieren Linux con glibc 2.44 o posterior y procfs. Comprobé el arranque automático de la etapa remota de GLM-5.3-Flash en dos equipos con tres GPU (2 + 1). Los seis tokens de salida coincidieron con la ejecución manual por terminal. Quedan sin medir la cancelación durante la generación remota y el corte físico del enlace.

Linux x86_64 · NVIDIA Blackwell sm_120a · Referencia Ubuntu 26.10 y RTX 5090

Esta compilación de Free reúne dos clientes independientes y cinco ejecutables de motor en `bin/`. Mantené las carpetas bin y lib juntas y no copies los pesos en esa carpeta. El controlador NVIDIA y las bibliotecas de sistema indicadas en [dependencias](docs/dependencies.txt) deben estar disponibles. CUDA Runtime se enlaza de forma estática. La entrega no incluye pesos, borradores ni conversor.

## [Planes de uso del motor](https://binarius.ai/#plans)

- **[FREE · $0](https://binarius.ai/#getbin)** — Uso personal, educativo y de investigación sin fines comerciales. Las empresas pueden evaluarlo internamente sin usarlo en producción ni prestar servicios a terceros.
- **[SUPPORTER · USD 10](https://buy.stripe.com/9B628rfKfdJl8aUgYt0kE00)** — El aporte mensual es voluntario. Conservás los mismos permisos y funciones que en Free, sin garantía de soporte técnico. Sumate al Discord e ingresá tu ID de usuario al pagar. Verificamos el pago manualmente para darte el rol Support y acceso al canal privado #early-access con futuras versiones experimentales. Se suman los impuestos que correspondan. Podés cancelar por correo. [Contact@lastremix.com](mailto:Contact@lastremix.com)
- **[ENTERPRISE · Contactanos](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise)** — Necesitás un acuerdo previo y separado para usar el motor en producción comercial o prestar servicios a terceros.

## Instalación en Linux x86-64

Ejecutá esta orden solo si aceptás el [acuerdo binario](https://binarius.ai/downloads/v1/BINARY-LICENSE.md). Instala la versión estable de Inferer v1 junto con sus dos clientes sin usar `sudo`. Los comandos quedan en `~/.local/bin`. No incluye pesos. También podés instalar la [CLI MIT](https://github.com/lastremix/binarius-cli) por separado.

```sh
curl -fsSL https://binarius.ai/install.sh | sh
```

## Compatible con tu herramienta favorita

<img width="84" height="84" src="docs/assets/harness/hermes.png" alt="Hermes"> &nbsp; <img width="52" height="52" src="docs/assets/harness/t3.png" alt="T3 Code"> &nbsp; <img width="52" height="52" src="docs/assets/harness/orca.png" alt="Orca"> &nbsp; <img width="52" height="52" src="docs/assets/harness/rex.png" alt="Rex"> &nbsp; <img width="52" height="52" src="docs/assets/harness/opencode.png" alt="OpenCode"> &nbsp; <img width="52" height="52" src="docs/assets/harness/curl.svg" alt="cURL">

[Descargas directas](https://binarius.ai/#getbin) · [Guías de configuración](https://binarius.ai/#harness) · [Kit de prensa (ZIP)](https://binarius.ai/press/Binarius-press.zip)

Probá el chat local · `local` · `http://127.0.0.1:8080/v1`

Para T3 Code y OpenCode, iniciá el servidor con `--max-context 65536 --pending-timeout-ms 240000`. En Rex, el ejemplo crea una sesión nueva y deja el resultado disponible.

<details>
<summary>Hermes Agent 1.0.6 · 65,536 tokens · --max-context 65536 · Probá el chat local</summary>

```sh
hermes chat --safe-mode --oneshot --provider custom --base-url http://127.0.0.1:8080/v1 --model local -q "What is 19 times 17? Reply with only the number."
```

</details>

<details>
<summary>T3 Code 0.1.18 · Settings → Providers → Add provider → OpenCode 2.7 · binarius/local · Guías de configuración</summary>

```sh
test ! -e opencode.jsonc && test ! -e opencode.json && (set -C; printf '%s\n' '{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' > opencode.json)
```

</details>

<details>
<summary>Orca 1.4.329 (Stably) · Terminal · Binarius CLI 1.1 · Guías de configuración</summary>

```sh
binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080
```

</details>

<details>
<summary>Rex 1.0.1 (Superlogical) · Linux · Binarius CLI 1.1 · Guías de configuración</summary>

```sh
session=$(rex new) && block=$(rex run -s "$session" --wait --keep-open --shell=none --env PATH -- binarius run local "What is 19 times 17? Reply with only the number." --url http://127.0.0.1:8080) && rex capture -s "$session" -b "$block" --trim --unwrap
```

</details>

<details>
<summary>OpenCode 2.7 · binarius/local · Guías de configuración</summary>

```sh
OPENCODE_CONFIG_CONTENT='{"providers":{"binarius":{"name":"Binarius","package":"@opencode/ai/providers/openai-compatible","settings":{"baseURL":"http://127.0.0.1:8080/v1"},"models":{"local":{"name":"Binarius local"}}}}}' opencode run --standalone --title 'Local check' -m binarius/local "What is 19 times 17?"
```

</details>

<details>
<summary>cURL · Chat Completions · Probá el chat local</summary>

```sh
curl -fsS http://127.0.0.1:8080/v1/chat/completions -H "Content-Type: application/json" -d '{"model":"local","messages":[{"role":"user","content":"What is 19 times 17? Reply with only the number."}],"max_tokens":256}'
```

</details>

## Velocidad de generación · Qwen4-35B-A3B

<details open>
<summary>2026-12-19 · 200 objetos JSON · Dos versiones experimentales de Binarius</summary>

[![Binarius 896.3 · Control 715.8 tok/s](docs/assets/json-19.svg)](https://binarius.ai/benchmarks/?set=19&workload=struct)

Binarius 896.3 · Control 715.8 tok/s · [Ver ambas corridas](https://binarius.ai/benchmarks/?set=19&workload=struct)

</details>

Media de dos corridas por carga en una RTX 5090, 14/12/2026. Paquetes distintos. Motor previo al lanzamiento. [Comparar corridas](https://binarius.ai/benchmarks/?set=14&workload=prose)

<details open>
<summary>Prosa · 1200 tokens · Binarius +82.1% vs Strata Ultra</summary>

[![Prosa · Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s](docs/assets/speed-2.svg)](https://binarius.ai/benchmarks/?workload=prose)

Binarius 245.3, Strata Ultra 134.7, llama.cpp 103.5 tok/s

</details>

<details>
<summary>Conversación · 1200 tokens</summary>

[![Conversación · Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s](docs/assets/speed-0.svg)](https://binarius.ai/benchmarks/?workload=conv)

Binarius 229.6, Strata Ultra 209.9, llama.cpp 53.4 tok/s

</details>

<details>
<summary>Salida estructurada · 8192 tokens</summary>

[![Salida estructurada · Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s](docs/assets/speed-1.svg)](https://binarius.ai/benchmarks/?workload=struct)

Binarius 235.5, Strata Ultra 155.8, llama.cpp 105.6 tok/s

</details>

## Bibliotecas multimedia

Esta edición usa FFmpeg 8.1.4 bajo [GNU LGPL 2.1 o posterior](notices/ffmpeg/COPYING.LGPLv2.1). Se acompaña el [archivo de fuentes](source/ffmpeg-8.1.4.tar.xz), el [cambio aplicado](source/changes.diff) y las [instrucciones de compilación y sustitución](source/README.md). La huella confirma el estado original y no impide sustituir las bibliotecas.

Los clientes binarius y binarius-inferer tienen [licencia MIT](notices/cli/LICENSE). El primero inicia binarius-core. El segundo inicia el servidor. Las condiciones de cada componente se mantienen por separado.

## Arranque local

Desde la carpeta extraída, comprobá los archivos e iniciá una de las dos rutas. Reemplazá la ruta al modelo por la tuya.

```bash
sha256sum -c SHA256SUMS
./bin/binarius-inferer native /ruta/modelo.binarius --host 127.0.0.1 --port 8080 --model-id local
```

Para un GGUF usá Translate. Si está dividido en partes, indicá la primera y conservá las demás a su lado.

```bash
./bin/binarius-inferer translate /ruta/modelo.gguf --host 127.0.0.1 --port 8080 --model-id local
```

En otra terminal, consultá el estado y pedí una respuesta progresiva.

```bash
curl -fsS http://127.0.0.1:8080/health
curl -fsS http://127.0.0.1:8080/v1/models
curl -fsSN http://127.0.0.1:8080/v1/chat/completions \
  -H 'Content-Type: application/json' \
  -d '{"model":"local","messages":[{"role":"user","content":"¿Cuánto es 19 por 17?"}],"stream":true,"max_tokens":128}'
```

El razonamiento queda activado por defecto en modelos compatibles. Usá `"enable_thinking":false` para apagarlo por solicitud.

## Funciones de Free

- **NITRO** para Qwen4-35B-A3B con DFlash2. Agregá `--spec dflash2 --draft-model /ruta/borrador --draft-tokens auto --nitro 4` al arranque. El valor 0 conserva el automático. Del 1 al 7 se limita la cantidad de propuestas por ronda. El modelo principal las verifica.
- **Looped** para GLM-5.3-Flash. Por ejemplo, agregá `--looped 1:3:2` y elegí `local-looped` en el pedido. El modelo `local` sigue disponible.
- **Abliteration** requiere una dirección compatible mediante `--abliterate ARCHIVO`. Consultá los nombres ofrecidos en `/v1/models`.
- **Constellation** distribuye las capas de GLM-5.3-Flash. Consultá la [guía de terminal](docs/constellation.md) y la [API de tokens](docs/coordinators.es.md). Con un alias de OpenSSH autorizado y los mismos pesos en ambos equipos, la API inicia y cierra la etapa remota en cada pedido.
- **Flow · Experimental** carga partes a demanda. Puede requerir conexión.
- **RESSONANCE · Experimental** permite elegir servidores de chat y cargar en segundo plano un modelo preferido. Consultá los [límites de residencia](docs/coordinators.es.md).

`binarius` permite inferencia por terminal, `binarius-serve` expone la API y `binarius-perplexity` puntúa texto. El ejecutable `binarius-kimi-node` incluye etapas remotas de Kimi. Falta validarlo con los pesos entrenados.

## Alcance de la entrega

Consultá el [mapa de licencias](LICENSE.md) y la [procedencia](notices/ORIGINS.md). Las licencias de terceros y de los pesos se conservan.

GLM-5.4 queda fuera de la compatibilidad acreditada de GLM-5.3-Flash. En Qwen4 se observó un error al pedir exactamente 60 números primos. Esta compilación no acredita una corrección de ese caso.

## Uso del motor

El motor se obtiene en [GitHub Releases](https://github.com/lastremix/binarius/releases) o en la página oficial indicada en la edición. Los clientes independientes de `lastremix/binarius-cli` se ofrecen bajo MIT. Los pesos se distribuyen por separado.

Free contempla uso personal, educativo y de investigación sin fines comerciales y evaluación interna de empresas sin producción ni servicios a terceros. Incluye todas las funciones sin límites de licencia por GPU o nodo. Supporter es un aporte mensual voluntario de USD 10 con los mismos permisos.

Las [condiciones del binario](LICENCIA-BINARIA.md) permiten instalaciones propias, copias de respaldo y contenedores privados. La distribución pública del binario del motor se reserva al canal oficial. Para Enterprise, escribí a [Contact@lastremix.com](mailto:Contact@lastremix.com?subject=Binarius%20Enterprise). Este resumen no otorga permisos ni sustituye al acuerdo del binario o a las condiciones de terceros.

## Funciones de Binarius

Usá la vista previa de la CLI 1.2 para estos ejemplos. El motor y los archivos compatibles se consiguen por separado. Para Remix y los coordinadores de Linux, vos elegís un valor privado para `BINARIUS_COORDINATOR_KEY` en tu equipo. Usá el mismo en el cliente y el coordinador. Remix se conecta solo a esta computadora, por defecto en `127.0.0.1:8181`. La clave no requiere cuenta ni suscripción.

[CLI 1.2 preview](https://github.com/LastRemix/binarius-cli/releases/tag/v1.2.0-preview.1) · [CLI 1.1 stable](https://github.com/LastRemix/binarius-cli/releases/tag/v1.1.0) · [Docs EN](https://binarius.ai/docs/#features) · [Docs ES](https://binarius.ai/docs/es/#features)

### Infinity

Infinity persigue un objetivo siguiendo un plan. Guarda el progreso para que puedas retomar la tarea donde la dejaste. En la vista previa de la CLI 1.2, iniciá un servidor local y asignale una tarea de texto en una carpeta nueva con `--workdir`. Revisá el plan, aprobalo con `--start` y usá `--resume` tras un corte. El mismo modelo revisa su respuesta. Si la tarea queda bloqueada, vos decidís si reintentar.

`binarius infinity local "19 × 17?" --workdir ./task`

[Infinity · EN / ES](https://github.com/LastRemix/binarius-cli/blob/main/docs/infinity.md)

### Looped

Looped le da al modelo más pasadas para procesar la misma entrada. Reutiliza un bloque de capas sin agregar parámetros. Cada pasada lleva tiempo. En un modelo compatible, `1:3:2` indica el rango de capas y la cantidad de pasadas. Elegí el identificador que termina en -looped y compará la respuesta con la del modelo base para la misma pregunta.

`binarius looped glm-5090 1:3:2`

### Remix

Remix combina varios modelos para que planifiquen, redacten y revisen una misma respuesta. Usá `--route` solo si querés que se elija un único modelo. Usá la vista previa de la CLI 1.2 con Ressonance en esta computadora. Configurá modelos distintos para los roles y definí `BINARIUS_COORDINATOR_KEY` con el valor local que elegiste. El cliente se conecta a `127.0.0.1:8181` por defecto.

`binarius remix "Hello"`

### Uncensor

Uncensor busca reducir los rechazos durante la inferencia sin convertir el modelo ni reescribir sus pesos. Este modo experimental requiere un archivo de dirección compatible. Reemplazá `direction.bin` por el archivo de tu modelo. Elegí la variante que termina en -abliterated para la consulta o volvé al identificador original. El efecto depende del modelo y de la consulta.

`binarius uncensor demo direction.bin`

### Translate

Translate ejecuta modelos GGUF compatibles directamente en Binarius, sin convertir los archivos originales. La generación puede ser algo más lenta. Indicá la ruta del GGUF. Si está dividido, elegí la primera parte y dejá las demás en la misma carpeta. Otros formatos requieren un lector compatible. Translate trabaja con archivos de modelos.

`binarius translate model.gguf`

### Flow

Experimental. Flow trae desde Hugging Face las partes del modelo que vas necesitando. El objetivo es empezar la inferencia local antes de que termine la descarga completa. Reemplazá el propietario, el repositorio y el archivo por una fuente válida. Necesitás conexión para las partes que falten. Podés terminar transfiriendo todo el archivo. La prueba con caché no midió cuándo llega el primer token al empezar de cero.

`binarius flow hf://owner/repo/model.gguf`

### Constellation

Constellation reparte un mismo modelo entre las GPU de distintas computadoras. Así podés ejecutar modelos que quizá no entren en un solo equipo. En Linux, definí tu propia `BINARIUS_COORDINATOR_KEY` e indicá las GPU y la etapa remota en `constellation.json`. Probamos GLM-5.3-Flash con dos GPU en una computadora y una en otra. El rendimiento depende también de la red.

`binarius constellation constellation.json`

### Ressonance

Ressonance busca compartir inferencia entre personas combinando modelos y capacidad de GPU. Hoy el modo experimental coordina servidores configurados. La conexión entre pares por red local o Internet está prevista. En Linux, indicá servidores de confianza en `ressonance.json` y elegí una `BINARIUS_COORDINATOR_KEY` local. La meta es unir la colaboración de Remix con la distribución de Constellation. Esta versión aún no descubre equipos ni reúne recursos automáticamente por P2P.

`binarius ressonance ressonance.json`

### Nitro

Nitro prioriza la velocidad al generar texto. Un modelo auxiliar propone varios tokens juntos para que el principal los compruebe. Compará la ganancia de velocidad con la precisión que necesitás. Usá un Qwen4 compatible y reemplazá `draft.gguf` por un borrador DFlash2. Con `--nitro`, 0 es automático y de 1 a 7 fijás el máximo de propuestas por ronda. Un límite mayor no garantiza más velocidad.

`binarius nitro qwen4 draft.gguf --nitro 4`

### Self-destruct

Self Destruct permite elegir qué datos locales borrar y revisar la selección antes de confirmar. El borrado es irreversible. El ejemplo de la CLI 1.2 solo cuenta alias. En Desktop elegís chats, historial, memorias, modelos descargados y ajustes. Web separa datos privados del navegador y modelos instalados. En la vista previa de la CLI 1.2, `--dry-run` solo muestra el registro y la cantidad. Sin esa opción, confirmar con `ERASE` elimina alias, sus ajustes y chats guardados. Conservás archivos de modelos, carpetas de tareas y copias exportadas.

`binarius self-destruct --dry-run`
