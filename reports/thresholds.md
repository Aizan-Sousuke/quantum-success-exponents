# Which threshold does each paper address?

The [main paper](../Paper.pdf) studies the best probability of solving the entire block at a fixed rate. All rates below are measured in qubits per coordinate. The budget is a maximum across execution paths, including those that end in failure.

## Exponential decay versus reliable computation

Let $T_{\rm exp}$ be the infimum of rates at which the success exponent vanishes. Let $R_{\rm van}$ be the infimum of rates at which the worst-input block error tends to zero. For any fixed block error tolerance $0<\varepsilon<1$, write $q_n(\varepsilon)$ for the least admissible worst-path budget. Then

$$
T_{\rm exp}\le \liminf_n q_n(\varepsilon)/n
\le \limsup_n q_n(\varepsilon)/n\le R_{\rm van}.
$$

Below the left endpoint success tends to zero exponentially. Above the right endpoint the error eventually falls below any fixed tolerance. Between these statements there is a real logical gap. For example, a hypothetical success sequence $2^{-\sqrt n}$ has exponent zero but still tends to zero.

The [reliability companion](../Companions/rate.pdf) characterizes the right endpoint using the worst-prior information cost of a one-copy exact protocol, minimized over protocols. The [quantum reply companion](../Companions/converse.pdf) studies a restricted message pattern in which a classical conversation precedes a quantum reply. Its independent-input converse cannot be applied directly to unrestricted interactive protocols.

## Where the proof would need to advance

Section 5 of the main paper introduces a finite penalty for wrong coordinates. At fixed penalty, the formulas differ in whether the infimum over block lengths is taken before or after the limit in the tilt parameter. Continuity for every fixed block length does not give uniform control when the optimizing block length diverges. Section 8 gives examples showing why reversing a successful computation alone does not supply this control.

For concrete functions one can instead bound both endpoints. Section 7 treats graph endpoint selection. The [supplement](../research/quantum-interactive/graph-prior.md) improves the lower endpoint for one irregular graph by optimizing the column weights for a chosen auxiliary row law. It does not prove equality of the endpoints.
