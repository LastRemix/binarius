# Constellation for GLM-5.3-Flash on Linux

Run one model across GPUs on different computers. Splitting the work lets you use models that may be too large for a single machine.

Run the local commands from the extracted package root. On each machine set `MODEL` to the absolute path of its local copy of the model before starting.

The staged CLI splits one model at layer boundaries. Use the same build, same weights and same parameters at both ends. For a split GGUF, point each process at the first shard with the other shards alongside it. Device indices are local to each machine. A coordinator can run all stages locally or delegate its final stage to a second machine.

For automatic startup with three GPUs, configure the [HTTP coordinator](coordinators.md) once. Each generation request starts and closes the remote stage. The commands below are for the independent manual protocol only. Do not combine them with automatic startup.

### Three GPUs across two machines

Forward a loopback port from the final machine to the coordinator through an authenticated connection. Keep the port private. The example assumes that both local ports are 24517. Start the coordinator on the machine with two GPUs.

```sh
./bin/binarius-constellation "$MODEL" --gpus 0,1,0 --blocks 0,15,30,45 --lanes 1 --prompt 8 --steps 6 --ctx 32 --check 1 --remote-last 127.0.0.1 --port 24517
```

On the machine with one GPU, connect the final stage through the forwarded port.

```sh
./bin/binarius-constellation "$MODEL" --gpus 0,1,0 --blocks 0,15,30,45 --lanes 1 --prompt 8 --steps 6 --ctx 32 --check 1 --stage 2 --connect 127.0.0.1:24517
```

This is a short correctness check with deterministic token IDs. It runs the full reference on the coordinator's first GPU once the stages finish. Both processes must exit successfully and every generated token must match. Allow room for CPU offload. The 45 layers are split into three consecutive ranges of 15. If the two local GPUs lack peer access, the stages pass their residuals through host memory.

### Input and output

For actual prompts use one lane and set `F2_PROMPT_IDS` on the coordinator to a file of little-endian signed 32-bit token IDs from the model tokenizer. Supply one sequence per stage group in group order, each exactly `--prompt` tokens long. Use `--check 2` to print the generated IDs without running the single-device reference. The number of steps counts pipeline iterations. The last stage receives the groups in turn, so their output lengths can differ by one. Use matching context and layer limits on both machines. For the separate HTTP coordinator and the per-request worker handshake, see [local coordinators](coordinators.md). Ordinary model serving does not start stages.
