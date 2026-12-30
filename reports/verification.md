# Verification coverage

Run the [suite runner](../research/quantum-interactive/verify-all.mjs) from the [repository root](../README.md). Each script can also be run separately with Node.js.

| Script | Scope |
| --- | --- |
| [endpoint.mjs](../Checks/endpoint.mjs) | Connectivity, degree counts and the original uniform-law bound for the 64-edge graph |
| [matrix-exponent-check.mjs](../Checks/matrix-exponent-check.mjs) | Finite examples of the exponent, matrix and moment calculations |
| [variational-messages.mjs](../Checks/variational-messages.mjs) | Constants in the reversed-trajectory obstruction |
| [rate.mjs](../Checks/rate.mjs) | Sparse repair, directional packing and finite identities from the reliability companion |
| [converse.mjs](../Checks/converse.mjs) | Finite examples and inequalities for the quantum reply companion |
| [graph-prior.mjs](../Checks/graph-prior.mjs) | Degree pairs and an integer certificate for the improved bound in the supplement |

The [summary](../research/quantum-interactive/verification-summary.json) records successful exits and hashes of the scripts. Some tests use floating-point tolerances. The last script separately proves its decimal lower bound by integer comparisons. None of the scripts searches over arbitrary entangled states or certifies a limit exchange.

The PDFs in the original release predate the supplementary graph calculation. For that calculation use the [derivation](../research/quantum-interactive/graph-prior.md) together with Theorem E in the main paper.
