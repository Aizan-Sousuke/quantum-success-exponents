# Success exponents for entanglement-assisted interactive computation

Aizan Sousuke · Research preprint · 28 December 2026

[Read the paper (PDF)](Paper.pdf) · [Typst source](Source/paper.typ)

How fast does the probability of getting every coordinate right decay when two parties have a limited communication budget? We consider finite total functions, prior entanglement, a worst-case qubit budget and no uniform bound on the number of rounds. Alice alone outputs the entire answer.

The paper characterizes the worst-input success exponent using a fixed joint prior at each rate and a regularized optimization over positive semidefinite matrices. It also gives finite-block bounds using a Schatten fourth moment and joint types. For a connected example with 64 columns, the bound certifies exponential decay below approximately 2.1763 qubits per coordinate.

**Open question.** Does the threshold for a positive exponent equal the vanishing-error rate for every finite total function? The paper identifies a limiting step needed to close the gap. The numerical threshold above is a lower bound.

## Companion drafts cited in the paper

- [Zero-error quantum information and reliable interactive computation](Companions/rate.pdf)
- [Strong converses for quantum replies after classical interaction](Companions/converse.pdf)

## Reproduction

Run the following commands from the repository root with Node.js and npm.

~~~sh
node Checks/endpoint.mjs
node Checks/matrix-exponent-check.mjs
node Checks/variational-messages.mjs
npm install --prefix Source @myriaddreamin/typst-ts-node-compiler@0.7.0
node Source/build.cjs
~~~

The scripts check selected examples, arithmetic and matrix inequalities. They do not verify all proofs.

## Disclosure

Generative AI was used extensively in developing the arguments, drafting the manuscript and writing verification scripts. This preprint has not undergone peer review.
