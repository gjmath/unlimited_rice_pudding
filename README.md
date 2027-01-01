# Unlimited Rice Pudding: On Some Consequences of Pressing Enter

[![License — CC BY 4.0](https://img.shields.io/badge/license-CC%20BY%204.0-blue.svg)](LICENSE)

This project used a modified version of [Danus](https://github.com/frenzymath/Danus) to investigate open questions from seven [ModNet preprints](https://modnet.imj-prg.fr/preprints/). Each number identifies the original preprint. The preprints were chosen from among recent uploads to ArXiV. Only preprints that acknowledge the use of AI were selected, based on the LLM-assisted [audit](docs/modnet-paper-audit.md)

## Papers

Each folder in [papers/](papers/) contains two PDFs and a standalone LaTeX source for each version. See the [citation guidance](CITATION.cff).

| ModNet | Topic | Long PDF | Short PDF |
|---|---|---:|---:|
| [3184](papers/3184-ladders-in-real-valued-trees/) | Ladders in real-valued trees | [12 pages](papers/3184-ladders-in-real-valued-trees/3184-ladders-in-real-valued-trees-long.pdf) | [6 pages](papers/3184-ladders-in-real-valued-trees/3184-ladders-in-real-valued-trees-short.pdf) |
| [3268](papers/3268-graph-constraints-and-unary-cuts/) | Graph constraints and unary cuts | [173 pages](papers/3268-graph-constraints-and-unary-cuts/3268-graph-constraints-and-unary-cuts-long.pdf) | [97 pages](papers/3268-graph-constraints-and-unary-cuts/3268-graph-constraints-and-unary-cuts-short.pdf) |
| [3280](papers/3280-power-hyperfield-points/) | Power-hyperfield points and orthogonal types | [28 pages](papers/3280-power-hyperfield-points/3280-power-hyperfield-points-long.pdf) | [12 pages](papers/3280-power-hyperfield-points/3280-power-hyperfield-points-short.pdf) |
| [3290](papers/3290-localized-packing/) | Single-subspace localized packing | [19 pages](papers/3290-localized-packing/3290-localized-packing-long.pdf) | [8 pages](papers/3290-localized-packing/3290-localized-packing-short.pdf) |
| [3296](papers/3296-sullivan-hypertournaments/) | Sullivan’s homogeneous hypertournaments | [34 pages](papers/3296-sullivan-hypertournaments/3296-sullivan-hypertournaments-long.pdf) | [9 pages](papers/3296-sullivan-hypertournaments/3296-sullivan-hypertournaments-short.pdf) |
| [3306](papers/3306-restricted-hypertournaments/) | Big Ramsey degrees of restricted hypertournaments | [22 pages](papers/3306-restricted-hypertournaments/3306-restricted-hypertournaments-long.pdf) | [7 pages](papers/3306-restricted-hypertournaments/3306-restricted-hypertournaments-short.pdf) |
| [3318](papers/3318-hall-cayley-graphs/) | Random Cayley graphs on Hall’s group | [17 pages](papers/3318-hall-cayley-graphs/3318-hall-cayley-graphs-long.pdf) | [5 pages](papers/3318-hall-cayley-graphs/3318-hall-cayley-graphs-short.pdf) |

For 3290, the papers disprove the single-subspace conjecture and leave the optimal bound for general partitions open.

Run `make` from the repository root to rebuild all PDFs with pdfLaTeX. The [build workflow](.github/workflows/build.yml) lists the required TeX Live packages.

## Provenance

The project began with selected questions and proposed proofs for some of them. The table shows the models and reasoning effort levels recorded during the proof runs.

| December 2026 (UTC) | Orchestrator | Proof verifier | Workers |
|---|---|---|---|
| 6–10 | GPT-6.2 Sol (`ultra`) | GPT-6.2 Sol (`xhigh`) | Claude Opus 5.5 (9 at `xhigh`) |
| 20 | GPT-6.3 Astra (`ultra`) | GPT-6.3 Astra (`xhigh`) | Claude Opus 5.5 (9 at `xhigh`) |
| 22 | GPT-6.3 Astra (`ultra`) | GPT-6.3 Astra (`xhigh`) | Claude Opus 5.6 (3 at `xhigh`, 3 at `max`, 2 at `high`) and Claude Fable 5.2 (1 at `high`) |

Danus produced all seven long papers and the short versions of **3184, 3268 and 3280**. **GPT-6 Astra Pro** wrote the short versions of **3290, 3296, 3306 and 3318** from the corresponding Danus papers.

The [preprint audit](docs/modnet-paper-audit.md), [breakdown of mathematical AI assistance](docs/modnet-ai-assistance-subcategories.md) and [disclosure histogram](docs/modnet-ai-disclosure-histogram.png) document the original ModNet preprints and their authors’ AI disclosures.
