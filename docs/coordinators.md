# Linux coordinators

**Constellation** · Run one model across GPUs on different computers. Splitting the work lets you use models that may be too large for a single machine.

**Remix** · Bring several models together to plan, draft and review one answer. Use `--route` only when you want a single model to handle the request.

**Ressonance** · Share inference with other people by combining models and GPU capacity. The experimental version coordinates servers you configure. Local and internet peer-to-peer sharing is planned.

For Remix and the Linux coordinators, you choose a private value for `BINARIUS_COORDINATOR_KEY` on your own machine. Use the same value in the client and coordinator. Remix connects only to this computer, by default at `127.0.0.1:8181`. No account or subscription is required for this key.

Run the local commands from the extracted package root.

[Español](coordinators.es.md) · We verified automatic startup of the remote stage for GLM-5.3-Flash on two hosts with three GPUs (2 + 1). All six output tokens matched the manual CLI run. Cancellation during remote generation and physical link loss remain untested.

Use one mode per process on a trusted host with Linux, glibc 2.44 or newer and procfs. Keep both binaries in the same directory. Supply BINARIUS_COORDINATOR_KEY through the environment of the server and client. Do not put the key in the file or in command arguments. Only GET /health is public on loopback. Use Bearer or x-api-key for GET /v1/models and other API calls. Configuration belongs to the operator. The ordinary [single-model server](../README.md#local-startup) remains separate.

## Constellation for GLM-5.3-Flash

Save this as constellation.json once. The API host uses the first two GPUs and the second host runs the last stage. Each host uses its own device numbers. For a single host, omit remote and peer_port and use two to four distinct indices. Layer cuts must increase from 0 to 45. Omit blocks for even division by layer count. Set ctx between 2 and 131072 within model and memory limits.

Use a dedicated, trusted OpenSSH alias over Ethernet with a verified host key, noninteractive login, no startup commands and no extra forwards. The API host needs /usr/bin/ssh. The other host needs a POSIX-compatible login shell, the same build and matching weights at the absolute paths below. Leave F2_* unset. The API does not copy weights, install software or change SSH settings.

The SSH server must allow remote TCP forwarding and honor loopback-only binding. Use GatewayPorts no or clientspecified. The internal stage protocol does not authenticate peers. Reserve the port on both machines. When remote is present, peer_port defaults to 24517. Older configurations with only peer_port must add remote before starting.

~~~json
{"port":8180,"model_path":"/srv/models/glm.binarius","gpus":[0,1,0],
 "blocks":[0,15,30,45],"ctx":32,"peer_port":24517,"timeout_seconds":900,
 "remote":{"host":"compute-b","executable":"/opt/binarius/bin/binarius-constellation",
           "model_path":"/srv/models/glm.binarius"}}
~~~

~~~sh
./bin/binarius-serve --constellation constellation.json
~~~

GET /v1/constellation describes the configured layout. Health reports the coordinator only. POST /v1/constellation/generate accepts tokenizer IDs and a positive output count. Use one array for a single sequence, or one equal-length array per stage in order. A single array runs in all groups and returns the first result. Prompt length plus max_tokens must fit ctx. This is fixed-length greedy generation without chat formatting, stop processing or streaming.

~~~sh
printf 'Authorization: Bearer %s\n' "$BINARIUS_COORDINATOR_KEY" |
  curl -fsS -H @- -H 'Content-Type: application/json' \
    -d '{"input_ids":[[1,2],[3,4],[5,6]],"max_tokens":2}' \
    http://127.0.0.1:8180/v1/constellation/generate
~~~

That POST is enough. The coordinator waits for its own listener, opens a private OpenSSH forward and starts the last stage. Do not start another tunnel or worker. GET /v1/constellation reports automatic_peer when configured. Status requests initiate no SSH connection. Remote host, paths and launch command cannot be supplied in a request.

The API returns output_ids in sequence order only after the final acknowledgement and successful exit of both processes. Invalid input yields 400, a busy coordinator 409, transport or generation failure 502 and deadline expiry 504. The total deadline includes startup. On cancellation, the coordinator closes its local processes and the worker exits when its control stream closes. A silent network partition is bounded by the same timeout counted from worker startup.

The [standalone CLI](constellation.md) retains manual operation for compatibility.

## RESSONANCE (Experimental)

Save as ressonance.json. Supply MODEL_A_KEY and MODEL_B_KEY separately in the server environment. B must already serve the specified model on a trusted endpoint. A needs its own unused local port. Keep backend keys distinct from the coordinator key.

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

The compatible names are remix-route for one automatically selected model, remix for coordinated turns and a backend name for an explicit choice. Tools use a single call. With automatic selection, the best available model can answer while a preferred model loads. With an explicit choice the request waits for a retry via 503 when that model is cold. Health returns 503 if none are available. Checking health or the catalogue does not start a model.

An absolute source path or a compatible hf:// source enables managed startup on 127.0.0.1. Remote sources use Flow (Experimental) and can transfer data. Without source, the endpoint stays externally managed. The coordinator may keep two managed children at once and does not evict them automatically. Reserve ports and enough memory. Never configure the coordinator as its own backend.
