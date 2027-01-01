# Coordinadores en Linux

Constellation reparte un mismo modelo entre las GPU de distintas computadoras. Así podés ejecutar modelos que quizá no entren en un solo equipo.

Remix combina varios modelos para que planifiquen, redacten y revisen una misma respuesta. Usá `--route` solo si querés que se elija un único modelo.

Ressonance busca compartir inferencia entre personas combinando modelos y capacidad de GPU. Hoy el modo experimental coordina servidores configurados. La conexión entre pares por red local o Internet está prevista.

Para Remix y los coordinadores de Linux, vos elegís un valor privado para `BINARIUS_COORDINATOR_KEY` en tu equipo. Usá el mismo en el cliente y el coordinador. Remix se conecta solo a esta computadora, por defecto en `127.0.0.1:8181`. La clave no requiere cuenta ni suscripción.

Ejecutá los comandos locales desde la raíz del paquete extraído.

[English](coordinators.md) · Comprobamos el arranque automático de la etapa remota de GLM-5.3-Flash en dos equipos con tres GPU (2 + 1). Los seis tokens de salida coincidieron con la ejecución manual por terminal. Quedan sin medir la cancelación durante la generación remota y el corte físico del enlace.

Elegí un modo por proceso en un equipo de confianza con Linux, glibc 2.44 o posterior y procfs. Mantené los dos binarios juntos. Pasá BINARIUS_COORDINATOR_KEY por el entorno del servidor y del cliente. Evitá guardar la clave en archivos o argumentos. Solo GET /health es público en la interfaz local. Usá Bearer o x-api-key para GET /v1/models y el resto de la API. La configuración queda en manos del operador. El [servidor de un modelo](../LEEME.md#arranque-local) conserva su arranque habitual.

## Constellation para GLM-5.3-Flash

Guardá este ejemplo en constellation.json. La configuración se hace una sola vez. El equipo que recibe los pedidos usa las dos primeras GPU y el segundo equipo usa la última. Los índices son locales a cada máquina. Para ejecutar todo en un equipo, omití remote y peer_port y elegí de dos a cuatro índices distintos. Los cortes deben crecer de 0 a 45. Omití blocks para dividir las capas en partes iguales. Elegí ctx entre 2 y 131072 según el modelo y la memoria disponible.

El ejemplo presupone un alias de OpenSSH ya autorizado por Ethernet, con la identidad del equipo verificada e inicio de sesión sin interacción. Usá un perfil dedicado sin comandos de inicio ni otros reenvíos, en un entorno de confianza. El cliente /usr/bin/ssh debe estar disponible en el primer equipo. El segundo necesita una cuenta con intérprete compatible con POSIX, la misma compilación del ejecutable y los mismos pesos en las rutas absolutas indicadas. Dejá las variables F2_* sin definir. La API no copia pesos, instala programas ni modifica la configuración SSH.

El servidor SSH debe permitir el reenvío remoto de TCP y respetar la escucha exclusiva en 127.0.0.1. Usá GatewayPorts no o clientspecified. El protocolo interno de etapas carece de autenticación propia. Reservá el puerto en ambos equipos. Si omitís peer_port con remote, se usa 24517. Una configuración anterior con solo peer_port debe incorporar remote antes de arrancar.

~~~json
{"port":8180,"model_path":"/srv/models/glm.binarius","gpus":[0,1,0],
 "blocks":[0,15,30,45],"ctx":32,"peer_port":24517,"timeout_seconds":900,
 "remote":{"host":"compute-b","executable":"/opt/binarius/bin/binarius-constellation",
           "model_path":"/srv/models/glm.binarius"}}
~~~

~~~sh
./bin/binarius-serve --constellation constellation.json
~~~

GET /v1/constellation describe el reparto configurado. El estado de salud solo indica que responde el coordinador. POST /v1/constellation/generate recibe identificadores del tokenizador y una cantidad positiva de tokens de salida. Usá una lista para una secuencia o una lista por etapa en orden, todas del mismo largo. Una lista única se replica en cada grupo y devuelve el primer resultado. La entrada más max_tokens debe caber en ctx. En cada paso se elige el token más probable hasta completar la cantidad solicitada. Esta ruta no aplica plantillas de chat, cortes anticipados ni transmisión progresiva.

~~~sh
printf 'Authorization: Bearer %s\n' "$BINARIUS_COORDINATOR_KEY" |
  curl -fsS -H @- -H 'Content-Type: application/json' \
    -d '{"input_ids":[[1,2],[3,4],[5,6]],"max_tokens":2}' \
    http://127.0.0.1:8180/v1/constellation/generate
~~~

Con ese POST basta. El coordinador espera la señal de su propio proceso, abre el reenvío privado con OpenSSH e inicia la última etapa. No arranques un trabajador ni un túnel aparte. GET /v1/constellation muestra automatic_peer cuando está configurado. Consultar el estado no inicia conexiones. Las rutas, el equipo y el comando quedan fuera del cuerpo del pedido.

La respuesta incluye en output_ids una lista de tokens generados por secuencia en el mismo orden. Solo se devuelve tras recibir la confirmación final y la salida correcta de ambos procesos. El estado 400 indica un pedido inválido, 409 una ejecución en curso, 502 un error de transporte o generación y 504 el vencimiento del plazo. El plazo total incluye el arranque. Si se cancela el pedido, se cierran los procesos locales propios y la etapa remota sale al perder su canal. Si la conexión queda interrumpida sin aviso, la etapa remota aplica el mismo plazo desde su propio inicio.

La [terminal independiente](constellation.md) conserva el protocolo manual para compatibilidad.

## RESSONANCE (Experimental)

Guardá la configuración en ressonance.json. Definí MODEL_A_KEY y MODEL_B_KEY por separado en el entorno del servidor. B ya debe servir el modelo indicado en un destino de confianza. A necesita un puerto local exclusivo y libre. Mantené las claves separadas de la del coordinador.

~~~json
{"port":8181,"pool":{"backends":[
  {"name":"a","model":"A","url":"http://127.0.0.1:18401","source":"/srv/models/a.binarius","api_key_env":"MODEL_A_KEY"},
  {"name":"b","model":"B","url":"http://127.0.0.1:18402","api_key_env":"MODEL_B_KEY"}
]}}
~~~

~~~sh
./bin/binarius-serve --ressonance ressonance.json
~~~

~~~sh
printf 'Authorization: Bearer %s\n' "$BINARIUS_COORDINATOR_KEY" |
  curl -fsS -H @- -H 'Content-Type: application/json' \
    -d '{"model":"remix","messages":[{"role":"user","content":"2+2"}]}' \
    http://127.0.0.1:8181/v1/chat/completions
~~~

Usá remix-route para elegir un modelo automáticamente, remix para coordinar varios turnos o el nombre de un servidor para pedirlo en forma explícita. Las herramientas usan una sola llamada. En automático, el mejor modelo disponible puede contestar mientras carga el preferido. Si pedís uno por nombre y todavía está cargando, recibís 503 y podés reintentar. Salud devuelve 503 cuando ninguno está disponible. Consultar el catálogo o la salud no inicia cargas.

Una ruta absoluta en source o una fuente hf:// compatible habilita el arranque administrado en 127.0.0.1. Las fuentes remotas usan Flow (Experimental) y pueden transferir datos. Sin source, el servidor conserva su gestión externa. El coordinador puede mantener dos procesos propios en simultáneo y no los desaloja automáticamente. Reservá los puertos y la memoria necesaria. Evitá configurar el propio coordinador como destino.
