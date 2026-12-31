# Binarius Inferer v1 · Binary license agreement

**Agreement version 1.0 · December 31, 2026** · [Español](LICENCIA-BINARIA.md) · [Components](LICENSE.md)

**Licensor** — LAST REMIX LLC, Missouri, United States. Notices — [legals@lastremix.com](mailto:legals@lastremix.com).

**Licensee** — The individual or entity accepting the agreement for its own use. A person acting for an entity must have authority to represent it.

**Covered release** — Binarius Inferer v1 for Linux x86-64, sm_120a. Release binarius-inferer-v1-linux-x86_64-sm120a dated December 31, 2026. The accompanying SHA256SUMS manifest identifies the files in this release.

**Contact** — [Contact@lastremix.com](mailto:Contact@lastremix.com)

## 1. Scope

The licensor grants a nonexclusive license under this agreement to install and run the proprietary portions of binarius-core, binarius-serve, binarius-perplexity, binarius-constellation and binarius-kimi-node in the covered release. In this agreement, “engine” means those portions to the extent the licensor can license them on these terms. This agreement does not transfer ownership or require delivery of private engine source code. Prior grants and the rights under section 5 remain in effect.

The binarius and binarius-inferer command-line programs retain their MIT license, including commercial use and redistribution under its terms. Running or redistributing those two programs separately does not require the Enterprise agreement described in section 3. When they invoke the engine, this agreement governs use of the engine. Applications, weights, data and third-party libraries retain their respective terms.

## 2. Free

Free permits personal, educational and research use for noncommercial purposes. It also allows businesses to evaluate the engine internally, outside production and without providing services to third parties. An internal team may compare models in a test environment. Using results in daily business operations or delivering them to customers falls outside this evaluation.

Free includes every feature of the release without licensing caps on GPUs, machines or nodes. The purpose and destination of the use determine eligibility regardless of resources used.

## 3. Supporter and Enterprise

Supporter is a voluntary USD 10 monthly contribution. Starting or ending contributions does not change Free permissions or available features. Contributions do not include a commercial license, guaranteed support or service levels.

Enterprise is a separate prior agreement for commercial use of the engine outside the permitted evaluation. It is required for internal business production, hosted inference or API services for customers, paid work for third parties and embedding the engine in third-party products. It will identify covered entities, uses and duration. Redistribution, SAML or service commitments are included only if expressly agreed. Direct commercial inquiries to [Contact@lastremix.com](mailto:Contact@lastremix.com).

## 4. Copies and distribution

For permitted uses, the licensee may make its own installations of the engine, make backups and keep private containers under its control. Applicable notices must be preserved. The official channel includes GitHub Releases for lastremix/binarius and the release download page designated by the licensor through that repository. Anyone may share that link. Public distribution of the engine is reserved to the official channel. Unless expressly authorized or independently permitted, the licensee may not offer copies on mirrors, public container registries, in third-party packages or through other public channels.

These restrictions apply only to the proprietary binaries. Independent permissions for both MIT clients, libraries, their source code and other third-party material remain intact. Rights arising from the applicable distribution platform terms are preserved.

## 5. Third-party libraries and components

Sections 2 through 4 apply only to the engine. They do not restrict earlier grants or rights to components governed by other licenses. Their notices and licenses are listed in `notices/INDEX.md`. Anyone who already holds MIT rights to any material retains those rights to that material. The inherited Infernix and NInfer portions remain under Apache 2.0. Earlier copies received under Apache 2.0 or GNU AGPLv3 retain their applicable terms. See the [origins notice](notices/ORIGINS.md).

**FFmpeg.** binarius-core, binarius-serve and binarius-perplexity use shared [FFmpeg](https://ffmpeg.org/) 8.1.4 libraries. The libraries belong to their respective rights holders. The libraries and their use are governed by the GNU LGPL version 2.1 or later. This release includes the license in `notices/ffmpeg/COPYING.LGPLv2.1`, corresponding sources and the patch in `source/`, and instructions for rebuilding and replacing the libraries in `source/README.md`.

Under section 6 of LGPL 2.1, users may modify the combined work for their own use and reverse engineer it to debug those modifications. Users may substitute modified libraries with compatible interfaces. Checksums identify the original files and do not limit the use of such replacements. Users retain the rights to copy, modify and redistribute the libraries under the LGPL.

**NVIDIA.** Only the application incorporating the redistributable CUDA portions may access them, on systems with NVIDIA GPUs. The host provides the driver. Proprietary notices must be retained. The SDK terms and restrictions identified in `notices/CUDA-EULA.txt` apply to those portions. No independent license to extract, modify or redistribute the SDK is granted. SDK restrictions on reverse engineering, decompilation and disassembly are confined to the NVIDIA portions to which they apply. The rights stated for FFmpeg, component-specific terms and nonwaivable rights are preserved.

## 6. Acceptance and versions

Read and retain this agreement before installing or using the engine. On the licensor’s download page, you accept by selecting the checkbox for this version and confirming the download. For a direct copy from GitHub Releases, downloading alone does not express acceptance. Where permitted by law, voluntarily installing or running the proprietary portions after having an opportunity to read the enclosed terms signifies agreement. If you disagree, do not install or use those portions. You may retain and use independent components under their licenses.

Each update will identify its terms. An update or website change does not retroactively modify rights in materials already received. In a conflict about engine use, a separate agreement signed by both parties controls within its scope, followed by this agreement, always subject to section 5.

## 7. Duration and termination

Permission begins on acceptance and continues while you comply. You may end it by discontinuing use of the proprietary portions and removing copies under your control. For a curable material breach, the licensor will give written reasons and allow 30 calendar days from receipt to cure. If the breach persists or cannot be cured, the licensor may terminate by written notice.

Upon termination, stop use and remove covered copies except those independently authorized or legally required to be retained. Accrued rights, independent licenses and provisions needed to resolve outstanding claims survive.

## 8. Data, security and compliance

You choose the files, models and connections you use. If you enable servers, remote hosts or network features, configured recipients may receive requests and content. Restrict access and use only data and weights you are entitled to process. Check outputs before relying on them. Follow applicable privacy, export and component-use rules.

The [privacy policy](https://lastremix.com/privacy.html) describes processing within its scope. Third-party services, including GitHub, apply their own terms. Use the commercial contact above for business inquiries. Send legal notices to the licensor’s notices address.

## 9. Warranties and liability

To the extent permitted by law, the engine is provided as is, without warranties of accuracy, availability, fitness for a particular purpose or compatibility with every configuration. Free and Supporter do not guarantee maintenance, updates or support. Back up your files before trying a new release.

To the extent permitted by law, the licensor is not liable for indirect, incidental or consequential damages or lost profits. Nothing excludes liability for intentional misconduct, gross negligence or other liability that cannot lawfully be limited. Mandatory consumer warranties and remedies remain in effect.

## 10. Governing law, jurisdiction and language

Missouri law, United States, governs without its conflict rules. Competent state and federal courts in Missouri will hear disputes, subject to mandatory rights to another law or forum, including consumer rights at the place of residence. If a term is unenforceable, the others remain effective where possible. English governs translation differences unless mandatory law provides otherwise. Guides and usage examples are informational.
