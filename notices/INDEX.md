# Binarius Inferer · Linux component notices

See the [component map](../LICENSE.md) for this Linux archive. The historical [license](history/LICENSE) and [notice](history/NOTICE) are retained for their original scope. Previous permissions are preserved. A license for a component does not automatically apply to every file in this distribution.

| Component | Notices and scope |
|---|---|
| binarius and binarius-inferer clients | [MIT](cli/LICENSE). Independent programs that invoke the separately supplied engine and server. |
| FFmpeg 8.1.4 | [LGPL 2.1 or later](ffmpeg/COPYING.LGPLv2.1) and [upstream notes](ffmpeg/LICENSE.md). Five replaceable shared libraries. The [source and build notes](../source/README.md) identify the change to the animated JPEG XL reader. |
| Infernix and NInfer | Portions adapted for Binarius. See the [origins and modifications](ORIGINS.md) and the [Apache 2.0 license](upstream/LICENSES/Apache-2.0.txt). |
| Basalt 0.8.0 | Adapted selection code. [MIT license](upstream/third_party/basalt/LICENSE) and [third-party notices](upstream/third_party/basalt/THIRD_PARTY_LICENSES). |
| exllamav3 | [MIT license](upstream/third_party/exllamav3/LICENSE). |
| ggml lookup tables | [MIT license](ggml-LICENSE). The CPU and GPU tables correspond to values in ggml-org/llama.cpp, ggml/src/ggml-common.h at 3797e3cf18144b1756c754aa7472776bf2221f2e. This identifies an equivalent reference, not the date of import. |
| Adapted Jinja renderer | Derived from llama.cpp at 7609846557c50f9d984719a9e1e8c5f3d02f807b. [MIT license](upstream/third_party/llama-jinja/LICENSE) and [Unicode data](upstream/third_party/llama-jinja/UNICODE-LICENSE). Standalone chat template files are outside this package. |
| cpp-httplib, JSON for Modern C++, toml++ | [cpp-httplib](upstream/third_party/cpp-httplib/LICENSE), [JSON](upstream/third_party/nlohmann/LICENSE.MIT), [toml++](upstream/third_party/tomlplusplus/LICENSE) and [additional credits](AVISOS-ADICIONALES.txt). |
| spdlog and fmt | [spdlog license](upstream/third_party/spdlog/LICENSE) and [bundled fmt license](upstream/third_party/spdlog/include/spdlog/fmt/bundled/fmt.license.rst). |
| utf8proc | [License including Unicode notices](upstream/third_party/utf8proc/LICENSE.md). |
| XGrammar | Adapted from 3641b5c21e70a6c5515ad9eca24fcbee21ee6ad0. Changes include build integration, caching and schema handling. [Apache 2.0](upstream/third_party/xgrammar/LICENSE), [NOTICE](upstream/third_party/xgrammar/NOTICE), [DLPack](upstream/third_party/xgrammar/3rdparty/dlpack/LICENSE) and [PicoJSON](upstream/third_party/xgrammar/3rdparty/picojson/LICENSE). |
| NVIDIA CUDA | Runtime components incorporated into the application. See [CUDA terms](CUDA-EULA.txt). The driver comes from the host. No toolkit or driver is supplied. |
| NVIDIA NVTX | [Apache 2.0 with LLVM exceptions](NVTX-LICENSE.txt) and [copyright](AVISOS-ADICIONALES.txt). |

The [reference system library list](../docs/dependencies.txt) documents dependencies resolved on Linux. The system libraries are provided by the host. These notices do not grant rights to model weights.
