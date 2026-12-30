# Success exponents for entanglement-assisted interactive computation

How fast does the probability of getting **every answer right** fall when two parties have too little communication? This repository collects a [main preprint](Paper.pdf), two companion papers, proofs and reproducible checks for this question.

Alice and Bob receive strings of inputs to a fixed finite total function. They may share entanglement and exchange messages in either direction. Alice alone returns the answer string. Every execution must fit the communication budget, and the number of rounds may grow with the block length.

## Main Results

- **One hard input law at each rate.** Write $P_n(R)$ for the best worst-input probability of answering all $n$ coordinates correctly using at most $\lfloor nR\rfloor$ qubits. Theorem A gives a joint law, fixed across block lengths, under which every protocol succeeds with probability at most $2^{-nE(R)}$ on independent draws. Here $E(R)$ is the limiting worst-input success exponent.
- **A matrix formula.** Theorem B expresses the exponent through a regularized optimization over positive semidefinite matrices. The construction encodes a whole transcript type while keeping the communication budget valid on paths that abort.
- **The threshold question.** Theorem C compares the onset of exponential decay with the vanishing-error rate through two orders of limits. It proves continuity at each fixed block length. Whether the thresholds coincide for every finite total function remains open.
- **Computable lower bounds.** Theorems D and E use a fourth moment and joint input types. For endpoint selection on a biregular bipartite graph of minimum degree $t\ge 2$, the two thresholds differ by at most $\tfrac12\log_2(1+1/(t(t-1)))$ qubits per coordinate.
- **A connected graph with 64 edges.** Section 7 gives a lower bound of approximately 2.1763 qubits per coordinate. A [separate research note](research/quantum-interactive/graph-prior.md) changes the input law and certifies a lower bound strictly above **2.1927**. The exact threshold for this example is unknown.

## Papers

| Manuscript | PDF | Typst source |
| --- | --- | --- |
| Success exponents for entanglement-assisted interactive computation | [24 pages](Paper.pdf) | [paper.typ](Source/paper.typ) |
| Zero-error quantum information and reliable interactive computation | [25 pages](Companions/rate.pdf) | [rate.typ](Companions/rate.typ) |
| Strong converses for quantum replies after classical interaction | [16 pages](Companions/converse.pdf) | [converse.typ](Companions/converse.typ) |

[Download the current repository](https://github.com/Aizan-Sousuke/quantum-success-exponents/archive/refs/heads/main.zip) · [Tagged releases](https://github.com/Aizan-Sousuke/quantum-success-exponents/releases) · [Original Zenodo archive](https://doi.org/10.5281/zenodo.25721309) · [Build instructions](Source/README.md)

## Research Reports

- [Which threshold does each paper address?](reports/thresholds.md)
- [Optimizing the joint law in Theorem E](research/quantum-interactive/graph-prior.md)
- [Verification coverage and limitations](reports/verification.md)

## Verification

Run all six suites from the repository root with Node.js. No package installation is needed for the checks.

~~~sh
node research/quantum-interactive/verify-all.mjs
~~~

The runner stops on the first failure. A successful run writes the [verification summary](research/quantum-interactive/verification-summary.json) with a SHA-256 digest for each script. These finite checks do not establish the general theorems.

## Repository Layout

- [Source](Source/) contains the main manuscript and the build script for all three papers.
- [Companions](Companions/) contains the two companion PDFs and their sources.
- [reports](reports/) explains the results and the checks.
- [research/quantum-interactive](research/quantum-interactive/) contains the supplementary derivation, test runner and results.
- [Checks](Checks/) contains the individual Node.js scripts.

## Contact

Aizan Sousuke · [bhhh08576@gmail.com](mailto:bhhh08576@gmail.com)

This work was prepared with AI assistance. The manuscripts have not undergone peer review.
