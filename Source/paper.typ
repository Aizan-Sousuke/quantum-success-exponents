#set document(author:"Aizan Sousuke", title:"Success exponents for entanglement-assisted interactive computation")
#set page(paper:"a4", margin:(x:24mm, y:24mm), numbering:"1", header: context if counter(page).get().first()>1 { set text(size:9pt, fill:rgb("#235962")); smallcaps[Quantum interactive communication]; h(1fr); [Success exponents]; line(length:100%, stroke:0.4pt) })
#set text(size:11pt, lang:"en")
#set par(justify:true, leading:0.64em)
#set heading(numbering:"1.")
#show heading.where(level:1): set text(size:16pt, fill:rgb("#174653"))
#set math.equation(numbering:"(1)")
#show math.equation.where(block:true): set text(size:10pt)
#let Tr = math.op("Tr")
#let supp = math.op("supp")
#let stmt(name, body) = block(inset:(left:9pt), stroke:(left:1.2pt + rgb("#29736d")), [*#name.* #body])

#align(center)[
#text(size:19pt, weight:"bold",fill:rgb("#174653"))[Success exponents for entanglement-assisted \ interactive computation]
#v(6pt)
#text(size:10pt)[Aizan Sousuke  ·  28 December 2026  ·  #link("mailto:bhhh08576@gmail.com")[bhhh08576\@gmail.com]]
]

#block(inset: (x:6mm,y:3mm),fill:rgb("#f1f6f5"))[
*Abstract.* How rapidly does the probability of computing every coordinate of a finite function decay under a communication constraint? We study entanglement-assisted protocols with a worst-case communication budget and no uniform bound on the number of rounds. At each rate, a single joint input distribution, sampled independently across coordinates, witnesses the worst-input success exponent. We characterize this exponent by convex duality through a regularized optimization over positive semidefinite matrices. A Hamming penalty reduces the comparison with the vanishing-error rate to the order of two limiting operations. We establish continuity at fixed block length. We also derive a finite-block bound from a Schatten fourth moment. For endpoint selection on biregular bipartite graphs of minimum degree $t$, a refinement by joint type places the two thresholds within $O(t^(-2))$ qubits per coordinate. Whether the thresholds coincide for every finite total function remains open.
]

= Introduction

Alice and Bob receive strings $x^n$ and $y^n$. Alice must output all $n$ values of a fixed finite function $f(x_i,y_i)$. They may share entanglement before receiving their inputs and interact as often as they wish, provided that every execution uses at most $floor(n R)$ qubits. What is the best probability of getting every answer right, even on the hardest input?

Let $P_n(R)$ denote this optimal worst-input success probability. We study its exponent and the rate at which the exponent first vanishes,
$ E(R)=lim_(n -> infinity) -frac(1,n) log_2 P_n(R), quad T_"exp"=inf{R>=0:E(R)=0}. $
A positive exponent forces exponential decay. A zero exponent still permits success probabilities as small as $2^(-sqrt(n))$. The strong converse asks whether the exponent remains positive at every rate below the infimum $R_"van"$ at which the block error can vanish.

*Characterizing the exponent.* Theorem A replaces worst-case inputs by independent draws from a single joint law that may depend on the rate. Theorem B represents each public transcript by local effects on the shared state. To recover a protocol from the resulting matrix optimization, we run many copies in parallel and encode the subset taking each branch. This preserves the entire probability mass of a prescribed transcript type while bounding the cost even on paths that abort. Theorem C relates the resulting threshold to single-copy quantum information through a finite penalty for each wrong answer.

*Bounding the exponent.* Theorems D and E give bounds that can be evaluated directly from the function table. The key step separates the cost of communication from the geometry of the correct outputs. For a connected example with 64 columns, the resulting bound guarantees exponential decay below approximately 2.1763 qubits per coordinate. We show that a phase completion method, even when applied to arbitrarily large blocks, certifies at most 2.0850. Section 8 explains why reversing the successful part of a protocol does not by itself close the remaining gap.



#pagebreak(weak:true)

= Model and notation

All logarithms are base two unless written $ln$. Fix finite nonempty sets $X,Y,Z$ and a total function $f: X times Y -> Z$. Put $cal(U) = X times Y$ and $d = |cal(U)|$.

*Protocols.* Alice alone outputs the answer. A protocol is a finite tree whose public history and input-independent public randomness determine the sender, message type, message width, and stopping rule. Each qubit costs one unit, as does a classical bit sent directly. Timing and silence convey no private information. The parties may use arbitrary local operations, including operations across coordinates, and any finite-dimensional input-independent entangled state. Both the number of rounds and the dimension may grow with $n$.

Write $q(Pi)$ for the maximum cost over all inputs and paths. We abbreviate input strings by $x,y$ when the block length is clear. Let $p_Pi(x,y)$ be the probability of answering every coordinate correctly and $p_Pi=min_(x,y)p_Pi(x,y)$. For a fixed prior we may fix the public seed when optimizing average success. Public randomness remains available for worst-input guarantees.

*Rates and exponents.* A law $mu$ on $cal(U)$ may correlate the two parties’ inputs. Only the draws across coordinates are independent under $mu^(⊗ n)$. Define
$ P_n (R) = sup_(Pi: q(Pi)<=floor(n R)) p_Pi, quad P_(n,mu)(R) = sup_(Pi: q(Pi)<=floor(n R)) sum_(x,y) mu^(⊗ n)(x,y) p_Pi (x,y). $
Independent concatenation with fresh resources gives $P_(n+m)(R) >= P_n (R) P_m (R)$, and the same inequality for $P_(n,mu)$. By Fekete's lemma,
$ E(R) := lim_(n->infinity) -frac(1,n) log_2 P_n (R) = inf_(n>=1) -frac(1,n) log_2 P_n (R), $
$ E_mu (R) := lim_(n->infinity) -frac(1,n) log_2 P_(n,mu)(R) = inf_(n>=1) -frac(1,n) log_2 P_(n,mu)(R). $
We call $E(R)$ the worst-input success exponent and $E_mu(R)$ the success exponent under $mu$. Both are nonincreasing and bounded above by $log_2 |Z|$, since Alice can guess uniformly. Write $T_("exp",mu)=inf{R>=0:E_mu(R)=0}$ for the threshold under $mu$.

*Single-copy information cost.* Consider a fixed-order protocol $pi$ on one input pair, with Alice as the sole output party. Let $cal(R)$ purify the diagonal input state under $mu$, let $C_i$ be the message in transit, and let $B_i$ contain the receiver’s registers just before receipt. Define $J_mu(pi)=frac(1,2)sum_i I(C_i:cal(R)|B_i)$ and
$ Q_0 (f) = inf_(pi " zero-error") max_mu J_mu (pi), quad Q_epsilon (f) = inf_(pi: Pr_mu [pi " errs"] <= epsilon forall mu) max_mu J_mu (pi). $
Here the infima use isometric protocols retaining their private environments. Write $R_"van"$ and $R_"reliable"$ for the infimal rates giving vanishing and exponentially small worst-input block error, respectively. For context, [2] derives
$ R_"van" = R_"reliable" = lim_(epsilon -> 0^+) Q_epsilon (f) = Q_0 (f). $
We follow Touchette’s convention for quantum information cost [1]. The comparison with the vanishing-error rate uses the companion manuscripts [2,3]. The exponent formulas in Sections 3 and 4 are independent of that comparison.

All divergences denoted by $D_"KL"$ use bits. In a divergence the second argument may be a subprobability measure. A positive numerator over zero contributes infinity.

= A single input law witnesses the exponent

Throughout this section fix $R>=0$. Let $cal(V)_n$ be the set of empirical distributions on $cal(U)$ with denominator $n$, that is, the vectors $v in bb(Z)_(>=0)^d \/ n$ with $sum_a v_a=1$. For $v in cal(V)_n$ let $cal(T)_v subset cal(U)^n$ be the type class and put $H_n (v) = frac(1,n) log_2 |cal(T)_v|$. Then
$ H(v) - O(d log(n+1)\/n) <= H_n (v) <= H(v), quad H(v) = -sum_a v_a log_2 v_a. $
We use total success mass on a type class because these masses multiply under concatenation. For $q=floor(n R)$ define
$ S_n (v) = sup_(Pi: q(Pi)<=q) sum_(u in cal(T)_v) p_Pi (u), quad F_n (v) = frac(1,n) log_2 S_n (v). $

#stmt("Lemma 3.1 (supermultiplicativity)")[For $v in cal(V)_n$ and $w in cal(V)_m$,
$ S_(n+m)((n v + m w)\/(n+m)) >= S_n (v) S_m (w). $]

*Proof.* Take a protocol for $S_n(v)$ and one for $S_m(w)$, each within a factor $(1+delta)$ of its supremum; run them in succession with fresh resources, and let $delta -> 0$. If the first input block has type $v$, the second has type $w$, and both blocks are answered correctly, then the concatenated input has type $(n v + m w)\/(n+m)$ and the concatenated protocol is correct on it. Concatenating each word of type $v$ with each word of type $w$ gives $|cal(T)_v| |cal(T)_w|$ distinct words of the compound type. Summing the success mass over them gives the claim. #h(1fr) $square$

#stmt("Lemma 3.2 (transfer)")[For $v, w in cal(V)_n$ with $delta = frac(1,2) norm(v-w)_1$,
$ |F_n (v) - F_n (w)| <= h_2(delta) + delta log_2 d. $]

*Proof.* Set $k=n delta$. For each word of type $v$, mark the surplus occurrences of each letter relative to $w$ in a fixed order. There are at most $binom(n,k)d^k$ choices of positions and marked letters. For a near-optimal protocol one class carries at least the reciprocal of this number times its total success mass. Replace the marked letters of this class by a fixed ordering of the deficits. This injects the class into type $w$. On all inputs run the protocol with the old constants at the marked positions and overwrite the corresponding answers with the answers to the new constants. Only the image of the injection is needed for a lower bound. Passing to the supremum, then exchanging the types and using $binom(n,k)<=2^(n h_2(delta))$, proves the claim.

*The envelope.* For $v in cal(V)_b$, Lemma 3.1 makes $m |-> m b F_(m b)(v)$ superadditive, so
$ F(v) := lim_(m->infinity) F_(m b)(v) = sup_(m>=1) F_(m b)(v) $
exists. Lemma 3.2 gives the same modulus of continuity on rational points, so $F$ extends uniquely to a continuous function on the closed simplex. Supermultiplicativity at common multiples and Lemma 3.2 give concavity: for rational weights, $F(sum_i lambda_i w_i) >= sum_i lambda_i F(w_i)$, and continuity extends this to all weights. We record
$ F_n (v) <= F(v), quad sup_(v in cal(V)_n) |F_n (v) - F(v)| -> 0 quad (n -> infinity). $
For uniform convergence, choose a finite rational net. For each net point fix a block length attaining its limiting value to within a prescribed tolerance. Repeat that block as many times as possible, filling the remaining positions with one fixed input pair and its answer. The resulting type is within the fixed block length divided by $n$ of the net point, and the padding costs no communication. Since the net is finite, Lemma 3.2 and continuity of $F$ transfer the lower estimate uniformly to all grid points. The upper estimate follows by repeating the given type.
#stmt("Theorem A")[For every fixed $R>=0$,
$ E(R) = max_mu E_mu (R) = sup_(mu "full support") E_mu (R). $
Moreover there is a prior $mu_*$ depending only on $f$ and $R$ such that for every $n$ and every admissible protocol, $Pr_(mu_*^n)[Pi " is correct on all " n " coordinates"] <= 2^(-n E(R))$. Finally $T_"exp" = sup_(mu "full support") T_("exp",mu)$. ]

*Proof.* We write $E := max_v (H(v) - F(v))$ and proceed in three steps.

*Step 1. Worst inputs.* Write $a_n=min_v S_n(v)\/|cal(T)_v|$ on the type grid. Every worst-input guarantee is at most $a_n$. Conversely, the parties use a shared random guess of the joint type and a uniform random permutation. They run a near-optimal protocol for the guessed type and undo the permutation on the output. For each input, a correct guess produces the type average. Thus
$ a_n/(n+1)^d <= P_n(R) <= a_n. $
The uniform limits of $H_n$ and $F_n$, and density of the grids, give $E(R)=E$.

*Step 2. Fixed prior.* Each word of type $v$ has mass $2^(n sum_a v_a log_2 mu_a)$. The optimal average lies between the largest single-type contribution and the sum of the typewise optima. Their ratio is at most polynomial. Taking the limit within the support face gives
$ E_mu (R) = inf_(v in Delta, supp(v) subset supp(mu)) [ -sum_a v_a log_2 mu_a - F(v) ] = inf_v [ H(v) + D_"KL"(v parallel mu) - F(v) ], $
with terms of infinite cost for $v_a>0$ and $mu_a=0$.

*Step 3. A maximizing prior.* For every $mu$ we have $E_mu (R) <= H(mu) - F(mu) <= E$ (insert $v=mu$ in Step 2, or a rational approximation of it). Conversely, let $p$ attain $E = H(p) - F(p)$ and let $A = supp(p)$. We claim the tangent inequality
$ F(u) <= F(p) - sum_(a in A) (u_a - p_a) log_2 p_a quad (u in Delta_A). $
Indeed, for small $t>0$ the point $v_t = p - t(u-p)$ lies in $Delta_A$. By concavity and maximality, $F(p) - F(v_t) >= t(F(u)-F(p))$; and by maximality, $F(v_t) >= H(v_t) - E$, $F(p) = H(p) - E$. Hence $t(F(u)-F(p)) <= H(p)-H(v_t)$; divide by $t$ and let $t -> 0^+$. Rewriting the tangent inequality gives $-sum_a u_a log_2 p_a - F(u) >= -sum_a p_a log_2 p_a - F(p) = E$ for every $u$, with equality at $u=p$. By Step 2, $E_p (R) = E$. This shows $max_mu E_mu (R) = E$ for the boundary prior $p$.

For full-support priors put $p_epsilon = (1-epsilon) p + epsilon u_0$, where $u_0$ is the uniform distribution on $cal(U)$. In the formula of Step 2 the minimizers converge (along a subsequence) to a point supported on $A$, because mass outside $A$ receives penalty $-log_2 (p_epsilon)_a -> infinity$; therefore $E_(p_epsilon)(R) -> E$. Hence the supremum over full-support priors equals $E$ as well.

Finally, $E_p (R) = inf_n -frac(1,n) log_2 P_(n,p)(R)$ gives $P_(n,p)(R) <= 2^(-n E(R))$ for every $n$, so $mu_* = p$ has the stated property. Since $E(R)=0$ iff $E_mu (R)=0$ for every $mu$, the identity $T_"exp" = sup_(mu "full support") T_("exp",mu)$ follows. #h(1fr) $square$

#pagebreak(weak:true)
= A matrix formula for the success exponent

Fix a full-support joint law $mu$. At a given public history, the two parties’ accumulated measurement effects determine the probability of reaching that history. This motivates the following optimization. For each positive integer $D$, let $A=(A_x)_(x in X^n)$ and $B=(B_y)_(y in Y^n)$ be families of positive semidefinite $D times D$ matrices. Define
$ w(A,B) = sum_(x,y) mu^n (x,y) Tr(A_x B_y). $
For a fixed $0<beta<1$ let $s=1\/(1-beta)$. Define
$ L(A,B) = max_(M_(x z) succ.eq 0,\ sum_z M_(x z)=A_x) sum_(x,y) mu^n (x,y) Tr(M_(x,f^n(x,y)) B_y). $
Here $succ.eq 0$ denotes positive semidefiniteness and the maximization is over all positive matrix splittings of every $A_x$. Let $H_(s,n,D)$ be the pointwise least function of the pairs $(A,B)$ satisfying
$ H(A,B) &>= L(A,B)^s, \
 H(A_1+A_2,B)&>=H(A_1,B)+H(A_2,B), \
 H(A,B_1+B_2)&>=H(A,B_1)+H(A,B_2). $ <eq:def-H>
Existence follows by iterating from $L^s$: at every step take the maximum of the current value and the suprema over all two-term splittings in $A$ and in $B$. The sequence is increasing and bounded above by $w(A,B)^s$, so its pointwise limit satisfies #ref(<eq:def-H>) and is dominated by every solution. The families $A_x$ and $B_y$ need not be simultaneously diagonalizable, and no tensorization across coordinates is assumed.

For a density matrix $rho$ write $underline(rho)$ for the constant family $A_x=rho$ and $underline(I)$ for $B_y=I_D$. Set
$ V_(n,mu)(beta) = sup_(D,rho) H_(s,n,D)(underline(rho), underline(I))^(1\/s), quad d_mu (beta) = inf_(n>=1) -frac(1,n) log_2 V_(n,mu)(beta). $

#stmt("Theorem B (positive-matrix characterization)")[For every full-support prior $mu$ and every $0<beta<1$,
$ d_mu (beta) = inf_(R>=0) (E_mu (R) + 2 beta R), quad E_mu (R) = sup_(0<beta<1) (d_mu (beta) - 2 beta R). $
Consequently, for every $R>=0$,
$ E(R) = sup_(mu "full support", 0<beta<1) (d_mu (beta) - 2 beta R), $
and
$ T_"exp" = sup_(mu "full support") lim_(beta -> 0^+) inf_(n>=1) frac(-log_2 V_(n,mu)(beta), 2 beta n). $ <eq:T-exp-V>
The value $V_(n,mu)(beta)$ is the supremum of the $ell_s$ norm of the vector of correct leaf masses over all finite public classical trees with unrestricted shared entanglement and local quantum instruments. ]

*Proof.* We establish the leaf representation, the two simulation inequalities, and the convex duality in turn.

== From measurement effects to transcript probabilities

Let $cal(T)$ be a finite public tree with binary nodes. At a node the designated sender applies an arbitrary finite-dimensional quantum instrument and announces its classical outcome; the public tree records that outcome. All private environments are retained, and every party may act jointly on all $n$ coordinates. At the leaves Alice performs a final private measurement giving the output string, and a leaf is called correct when this output equals $f^n(x,y)$.

We claim that
$ V_(n,mu)(beta) = sup_(cal(T)) norm((w_t)_t)_s, quad w_t := Pr_(mu^n)[cal(T) " reaches leaf " t " and is correct"]. $ <eq:leaf>
To bound the value of any tree by the matrix optimum, purify the initial input-independent shared state. Write its Schmidt decomposition across the two parties as $sum_j sqrt(rho_j) |j j>$, with reduced density matrix $rho$. Fix a public history $h$. Let $U_(x,h)$ and $V_(y,h)$ be the cumulative local operators of Alice and Bob along $h$, mapping their initial $D$-dimensional registers into their private workspaces. Define
$ A_(x,h) = sqrt(rho) (U_(x,h)^* U_(x,h))^(T) sqrt(rho), quad B_(y,h) = V_(y,h)^* V_(y,h), $
where the transpose is in the Schmidt basis. Then
$ Tr(A_(x,h) B_(y,h)) = Pr[(x,y) " reaches " h]. $ <eq:node-prob>
When Alice sends a bit, the two child effects sum to the parent effect $A_(x,h)$ for every $x$, and Bob’s family is unchanged. Bob’s turns give the symmetric rule. At a leaf $t$, Alice’s private measurement splits her family once more, now by output. Its correct mass $w_t$ is at most $L(A_t,B_t)$, where $A_t,B_t$ denote the full families at that leaf. Thus $w_t^s<=H_(s,n,D)(A_t,B_t)$. Applying separate superadditivity from the leaves up to the root bounds $sum_t w_t^s$ by $H_(s,n,D)(underline(rho),underline(I))$. Taking the $s$-th root proves the upper bound on the transcript norm.

For the reverse inequality, every finite-depth iterate can be approximated by a finite tree of splittings. At each node choose a near-optimal split or stop and use the optimizing output measurement. It remains to realize a prescribed split physically. For Alice, undo the transpose and congruence by $sqrt(rho)$ on its support. This gives $E=U^*U=E_0+E_1$ with both summands positive semidefinite. Write $U=W sqrt(E)$ and define
$ K_j = W E^(-1\/2) E_j E^(-1\/2) W^*, quad j=0,1, $
on the image of $W$. Complete these effects to a POVM by adding the orthogonal complement to the first effect. Use their positive square roots as Kraus operators. Pulling the effects back by the accumulated map gives exactly $E_j$. The same construction works for Bob and for Alice's final private measurement. If $rho$ is singular first compress the other family to its support, preserving all pairings. Induction realizes any finite splitting tree. Its value sums the $s$-th powers of the correct leaf masses. Taking the supremum over depths gives #ref(<eq:leaf>).

Independent execution of two trees on disjoint coordinate blocks gives $w_(t,u)=w_t w'_u$ for the product leaf vector. Hence
$ V_(n+m,mu)(beta) >= V_(n,mu)(beta) V_(m,mu)(beta). $ <eq:V-super>
The norm of a product vector is the product of its norms. Hence $-log_2 V_(n,mu)(beta)$ is subadditive in $n$, and Fekete’s lemma gives
$ d_mu (beta) = lim_(n->infinity) -frac(1,n) log_2 V_(n,mu)(beta) = inf_(n>=1) -frac(1,n) log_2 V_(n,mu)(beta). $ <eq:d-limit>

== From a communication budget to a bound on success

Take any admissible protocol $Pi$ on $n$ coordinates with worst-path cost at most $q$. Teleport every qubit message with fresh EPR pairs and two classical bits per qubit, and incorporate the teleportation corrections and all public instrument outcomes into the classical tree. Since the total number of qubits used on every path is at most $q$, the resulting public tree has depth at most $2q$ and at most $2^(2q)$ leaves. The classical teleportation is exact, so the total success probability on the same inputs is unchanged. Let $w_t$ be the corresponding joint probability of reaching leaf $t$ and being correct. By Hölder,
$ sum_t w_t <= (sum_t w_t^s)^(1\/s) (2^(2q))^(1-1\/s) <= 2^(2 beta q) V_(n,mu)(beta). $ <eq:holder>
Therefore
$ P_(n,mu)(R) <= 2^(2 beta floor(n R)) V_(n,mu)(beta). $ Taking $-1\/n log_2$, then $n->infinity$, and using #ref(<eq:d-limit>), gives
$ E_mu (R) >= d_mu (beta) - 2 beta R, quad "and hence" quad d_mu (beta) <= inf_(R>=0)(E_mu(R)+2 beta R). $ <eq:forward-B>

== Encoding an entire transcript type

Fix $n$ and a tree $cal(T)$ from #ref(<eq:leaf>), with leaf vector $w$. Assume $w$ is not identically zero. Put
$ Q_t = frac(w_t^s, sum_u w_u^s), quad D_"KL"(Q parallel w) = sum_t Q_t log_2 frac(Q_t,w_t), $ <eq:tilt>
with the convention $0 log 0=0$. Direct expansion gives the Gibbs identity
$ -log_2 norm(w)_s = D_"KL"(Q parallel w) + beta H(Q) = min_(Q') [D_"KL"(Q' parallel w) + beta H(Q')]. $ <eq:gibbs>
For any law $Q'$ supported where $w_t>0$, subtracting the value at $Q$ leaves $(1-beta)D_"KL"(Q' parallel Q)$. Other laws have infinite cost.

Choose types $Q^((N))$ of denominator $N$ supported on the positive entries of $w$ and converging to $Q$. Run $N$ independent copies of the fixed tree. For each node $h$, the target count $N_h$ is the sum of the prescribed leaf counts in its subtree. Process nodes in a fixed order with parents before children. Skip nodes with zero target count.

At node $h$, the sender applies the prescribed instrument separately to the copies that have reached $h$. If the number taking branch zero differs from $N_(h 0)$, the sender announces an abort and the parties stop. Otherwise the sender transmits a continuation flag and the index of the actual subset taking branch zero among the $binom(N_h,N_(h 0))$ possibilities. Superdense coding costs half the logarithm of this number plus a constant for the flag and rounding. The total overhead depends only on the fixed tree.

The target counts are fixed before the experiment. The root list is public. By induction each transmitted subset and its complement determine the two child lists at both ends. Within a list the parties use the original instruments on disjoint registers, retaining the full local states. They never measure a quantum message to learn its contents. For any fixed assignment of leaves with the target counts, the unnormalized branch state equals the product of the original branch states, by induction in parent-before-child order. Distinct assignments have disjoint public records. A mismatch stops before the next index, so an abort prefix costs at most the complete scheduled sum including flags.
On every path that reaches a leaf, the subsets specify a partition of the copies. The product of the binomial coefficients over all internal nodes equals the multinomial coefficient for the leaf counts:
$ sum_(h " internal") log_2 binom(N_h,N_(h 0)) = log_2 frac(N!, product_t (N Q_t^((N)))!). $ <eq:multinomial>
By the standard entropy bound $log_2 frac(N!, product_t m_t!) <= N H((m_t/N)_t)$, the qubit cost on every path is at most
$ frac(N,2) H(Q^((N))) + O_(cal(T))(1). $ <eq:cost-N>
Every assignment of leaves with empirical distribution $Q^((N))$ passes all count tests. Summing over these assignments gives the following contribution to the all-correct probability under $mu^(n N)$.
$ frac(N!, product_t (N Q_t^((N)))! ) product_t w_t^(N Q_t^((N))) = 2^(-N[D_"KL"(Q^((N)) parallel w)+o(1)]), $ <eq:success-N>
Here the $o(1)$ tends to zero as $N->infinity$ and $Q^((N))->Q$. The entropy of $Q^((N))$ tends to $H(Q)$. For any $epsilon>0$, set $R=frac(H(Q),2n)+epsilon$. For all sufficiently large $N$ the protocol fits inside budget $floor(n N R)$. Consequently,
$ E_mu (R)+2 beta R <= frac(D_"KL"(Q parallel w)+beta H(Q),n) + 2 beta epsilon. $ Now let $epsilon->0$, optimize over trees and block lengths, and use #ref(<eq:gibbs>) to obtain
$ inf_(R>=0)(E_mu(R)+2 beta R) <= lim_(n->infinity) -frac(1,n) log_2 V_(n,mu)(beta) = d_mu (beta), $ <eq:backward-B>
completing the equality in the first assertion of Theorem B. Notice that the compression index is sent at every internal node before either party knows the final leaf; this is the interactive counterpart of a type-class code.

== Convexity, inversion, and the critical rate

The function $E_mu$ is nonnegative and nonincreasing. To compare two rates $0<=R<R'$, start from a protocol with budget $q'=floor(n R')$. Execute the first $q$ qubits normally, cutting a message if needed. Teleport only the remaining qubits. Once the accumulated physical budget reaches $q=floor(n R)$, replace all further messages by guesses from fresh public randomness, keep both parties running the original classical simulation on those guesses, and output at the end. On every original transcript that was correct, the guessed suffix matches with probability at least $4^(-(q'-q))$, because each guessed teleported qubit consumes two bits. Hence
$ P_(n,mu)(R) >= 4^(-(q'-q)) P_(n,mu)(R'), quad 0 <= E_mu(R)-E_mu(R') <= 2(R'-R). $ <eq:lipschitz>
Time-sharing protocols with rational weights and fresh resources, followed by continuity from #ref(<eq:lipschitz>), shows that $E_mu$ is convex on $[0,infinity)$. It tends to $0$ for large rate. Therefore its subdifferential at every interior point is contained in $[-2,0]$, with the endpoint slope $-2$ allowed at $R=0$ as a limit. The Legendre transform of a closed convex function on $[0,infinity)$ recovers
$ E_mu (R) = sup_(0<beta<1) (d_mu (beta) - 2 beta R), $ <eq:legendre>
which is the second assertion. Inserting this identity into Theorem A gives
$ E(R) = sup_(mu "full support") sup_(0<beta<1)(d_mu(beta)-2 beta R) = sup_(mu "full support", 0<beta<1)(d_mu(beta)-2 beta R). $ <eq:E-dual>

Finally, $d_mu$ is concave, $d_mu(0)=0$, and $d_mu(beta)\/(2beta)$ is nonincreasing in $beta$. Its limit as $beta->0^+$ is the least $R$ with $E_mu(R)=0$, namely $T_("exp",mu)$. Indeed, the dual formula equates $E_mu(R)=0$ with $R>=d_mu(beta)\/(2beta)$ for every $beta$ in the open unit interval. Combining this with #ref(<eq:d-limit>) and Theorem A gives #ref(<eq:T-exp-V>). #h(1fr) $square$

== Uniform certificates and low-entropy transcripts

The proof of Theorem B yields a criterion that does not mention protocols at all.

#stmt("Corollary B.1 (finite-block criterion)")[Fix $R>=0$. Suppose there exist a full-support prior $mu$, $beta in (0,1)$ and $eta>0$ such that for every $n>=1$ and every $D>=1$ one can choose a function $H$ satisfying #ref(<eq:def-H>) for all families of $D times D$ positive semidefinite matrices, and satisfying
$ H(underline(rho),underline(I)) <= 2^(-s n(2 beta R+eta)) quad "for every density matrix " rho. $ <eq:finite-criterion>
Then $P_n(R)<=2^(-n eta)$ for every $n$. Conversely, if $P_n(R)<=2^(-n eta)$ for every $n$ and some $eta>0$, then such a choice of $(mu,beta,eta')$ and $H$ exists. ]

*Proof.* If #ref(<eq:finite-criterion>) holds, minimality of $H_(s,n,D)$ gives $H_(s,n,D)(underline(rho),underline(I))<=2^(-s n(2beta R+eta))$ for all $D,rho$, so $V_(n,mu)(beta)<=2^(-n(2beta R+eta))$. Apply #ref(<eq:holder>) with $q=floor(n R)$ to get the first direction. Conversely, if $P_n(R)<=2^(-n eta_0)$, then $E(R)>=eta_0$. By Theorem A choose a full-support $mu$ with $E_mu(R)>3 eta_0\/4$. By Legendre inversion choose $beta in(0,1)$ with $d_mu(beta)-2beta R>=eta_0\/2$. Since $d_mu(beta)=inf_n -n^(-1)log_2 V_(n,mu)(beta)$, this implies $V_(n,mu)(beta)<=2^(-n(2beta R+eta_0\/2))$ for every $n$, and the pointwise minimal $H$ meets the bound. #h(1fr) $square$

The obstruction in Corollary B.1 is the construction of a family of majorants with common exponential constants for all $D,n$ and noncommuting matrix families. Checking the inequalities only on scalar functions or on simultaneously diagonalizable families loses the shared-entanglement phenomenon.

A second equivalent description of $T_("exp",mu)$ isolates what any counterexample would have to contain. Let the infimum run over all $n$, all $D$, all density matrices $rho$, and all finite positive-matrix splitting trees starting at $(underline(rho),underline(I))$, with leaf vector $w$ and a probability vector $Q$ on its leaves. Then
$ T_("exp",mu) = lim_(delta -> 0^+) inf { frac(H(Q),2n) : D_"KL"(Q parallel w) <= n delta }. $ <eq:failure-form>
To verify #ref(<eq:failure-form>), every candidate on the right gives, for a fixed $beta>0$, the bound $d_mu(beta)\/(2beta)<=H(Q)\/(2n)+delta\/(2beta)$ by #ref(<eq:gibbs>) and #ref(<eq:backward-B>). Letting $delta->0$ and then $beta->0$ yields one inequality. Conversely, take near-optimal trees in #ref(<eq:T-exp-V>) as $beta->0$, tilt them by #ref(<eq:tilt>), and use #ref(<eq:gibbs>); this gives $D_"KL"(Q parallel w)\/n=O(beta)$ and $H(Q)\/(2n)<=T_("exp",mu)+o(1)$. Thus #ref(<eq:failure-form>) is exact.

In this formula $w$ is a subprobability vector. Its total mass penalizes rare success, while the entropy term charges for identifying a transcript. A low-entropy choice of $Q$ is useful only if its divergence from $w$ is also small per coordinate.

The matrix description allows different inputs and histories to induce noncommuting effects. Restricting the optimization to simultaneously diagonalizable effects would remove this freedom.

#pagebreak(weak:true)
= A Hamming penalty and the order of limits

We now replace the all-correct indicator by a score that decreases with the number of errors. This allows us to compare the transcript optimization with single-copy information cost. The order in which we remove the tilt and optimize over block lengths is the central issue.

Fix a full-support joint prior $mu$ on $cal(U)=X times Y$. For an output string $z in Z^n$ and a true value $f^n(x,y)$, let $d_H(z,f^n(x,y))$ be the Hamming distance: the number of indices $i=1,dots,n$ with $z_i != f(x_i,y_i)$. For $lambda in [0,infinity)$ and $0<beta<1$, set $s=1\/(1-beta)$ and replace the definition of $L$ in Section 4 by
$ L_(lambda,beta)(A,B) = max_(M_(x z) succ.eq 0, sum_z M_(x z)=A_x) sum_(x,y,z) mu^n (x,y) 2^(-2 beta lambda d_H(z,f^n(x,y))) Tr(M_(x z) B_y). $ <eq:soft-L>
Keeping the three inequalities #ref(<eq:def-H>) and the remainder of the definition unchanged produces functions $H_(s,n,D)^lambda$, numbers $V_(n,mu)^lambda(beta)$, and
$ G_n^lambda(beta) = -frac(log_2 V_(n,mu)^lambda(beta), 2 beta n). $ <eq:G-beta>
At the endpoint $beta=0$ put
$ G_n^lambda(0) = frac(1,n) inf_Pi [ frac(1,2) H_P(T) + lambda bb(E)_P K ], $ <eq:G-zero>
where the infimum ranges over all finite public classical-signal trees with arbitrary finite prior entanglement and arbitrary quantum local operations; $P$ is the distribution of the true prior input, public record $T$, and output induced by $Pi$, and $K$ is the number of wrong output positions. Shared randomness may be fixed because one linear objective over a finite set of inputs is optimized.

For a fixed-order one-copy protocol $pi$ retaining its environment, define
$ J_mu^lambda = inf_pi [ J_mu(pi) + lambda Pr_mu[pi " errs"] ], quad j_mu(0) = lim_(e -> 0) inf_(Pr_mu[pi " errs"] <= e) J_mu(pi). $ <eq:J-lambda>

#stmt("Theorem C (soft endpoint and limit exchange)")[For every full-support prior $mu$, all logarithms being base two,
$ T_("exp",mu) = sup_(lambda<infinity) lim_(beta -> 0) inf_(n>=1) G_n^lambda(beta), $ <eq:C1>
$ j_mu(0) = sup_(lambda<infinity) inf_(n>=1) lim_(beta -> 0) G_n^lambda(beta), $ <eq:C2>
and, for every fixed finite $lambda$,
$ inf_(n>=1) lim_(beta -> 0) G_n^lambda(beta) = J_mu^lambda. $ <eq:C3>
Moreover, for every fixed $lambda$ and every sequence $(n_k,beta_k)$ with $beta_k n_k -> 0$,
$ G_(n_k)^lambda(0) - G_(n_k)^lambda(beta_k) -> 0. $ <eq:C-cont>
No uniform bound on the transcript alphabet, the number of rounds, or the dimension of the shared entangled state is required for #ref(<eq:C-cont>). ]

After taking suprema over full-support $mu$, the left sides of #ref(<eq:C1>) and #ref(<eq:C2>) are $T_"exp"$ and $Q_0(f)$. Thus the two limits differ only by exchanging $lim_(beta -> 0)$ and $inf_n$. Theorem C does not prove this exchange.

== Variational formula

Let $Pi$ be a tree and let $P$ denote its joint law of input, public record $T$, and final output under $mu^n$. For a leaf $t$, set
$ w_t = sum_(x,y,z) P(x,y,t,z) 2^(-2 beta lambda d_H(z,f^n(x,y))). $
The matrix proof of Theorem B gives $V_(n,mu)^lambda(beta)=sup_Pi norm((w_t)_t)_s$. Fix the marginal $Q_T$. On each leaf the minimizing conditional law is proportional to the original conditional law times the soft score. Expanding the divergence then gives
$ D_"KL"(Q_T parallel w) = inf_(Q: Q_T " fixed") [ D_"KL"(Q parallel P) + 2 beta lambda bb(E)_Q K ]. $ <eq:leaf-gibbs-soft>
Adding $beta H_Q(T)$ and dividing by $2 beta n$ yields
$ G_n^lambda(beta) = inf_(Pi, Q << P) { frac(H_Q(T),2n) + lambda frac(bb(E)_Q K,n) + frac(D_"KL"(Q parallel P),2 beta n) }. $ <eq:variational-C>
The infimum is over all finite public trees and all distributions $Q$ absolutely continuous with respect to the induced $P$. Consequently
$ 0 <= G_n^lambda(beta) <= G_n^lambda(0) <= lambda, $ <eq:G-bounds>
and $G_n^lambda(beta)$ is nondecreasing as $beta -> 0$. The last inequality uses $K<=n$.

The soft score $2^(-2 beta lambda K)$ is at least the all-correct indicator. On the other hand, randomize the final output coordinatewise: with $a=2^(-2 beta lambda)$, keep the original value with probability $1/(1+(|Z|-1)a)$ and choose each other value with probability $a/(1+(|Z|-1)a)$. For an output with $K$ errors the probability of becoming all-correct after randomization is exactly $a^K/(1+(|Z|-1)a)^n$. This does not alter the communication tree. Hence, writing $G_n^infinity(beta)$ for the all-correct version,
$ 0 <= G_n^infinity(beta) - G_n^lambda(beta) <= frac(log_2(1+(|Z|-1)2^(-2 beta lambda)),2 beta). $ <eq:soft-hard>
The bound is uniform in $n$. For fixed $beta$, letting $lambda->infinity$ makes the right side tend to zero, with no uniform convergence issue in $n$; since both parameters are suprema, #ref(<eq:soft-hard>) together with the definition of $T_("exp",mu)$ gives #ref(<eq:C1>).

== Pruning rare transcripts

The next lemma is used only to optimize entropy and expected distortion. It does not preserve worst-path cost.

#stmt("Lemma C.1 (record pruning)")[Consider any finite public classical-signal quantum tree and any set of $m>=1$ designated retained leaves. There is another tree of the same class such that, on every retained leaf, the unnormalized output distribution for every input is unchanged, while all other leaves may output arbitrary legal values. The new tree has at most $5m$ leaves. ]

*Proof.* Keep only the skeleton leading to the $m$ retained leaves. At every branching node with two live descendants, execute the original instrument as before. A maximal chain with one live descendant requires a fixed sequence of classical outcomes in order to reach the retained leaf. The two parties apply their own local contractions along that chain and implement the complementary failure Kraus operators. The sender first announces a success bit; conditioned on success the other party announces its success bit. Any failure terminates the tree immediately, and two successes enter the end of the chain. On the successful branch the local contractions of the two parties act on different systems and commute, so their product reproduces the original chain exactly, including in the presence of initial entanglement. The skeleton has at most $m-1$ binary nodes and at most $2m-1$ single-live chains; each chain contributes at most two failure leaves. Thus the total number of leaves is at most $m+2(2m-1)<5m$. #h(1fr) $square$

== Endpoint continuity without an alphabet bound

Fix $lambda<infinity$. Let $Pi$ be a finite tree and $(P,Q)$ a pair attaining a near-optimal value in #ref(<eq:variational-C>), so that the bracket is at most $lambda+epsilon$ with $0<epsilon<=1$. Put $u=frac(1,2) norm(Q-P)_1$. From $H_Q(T)<=2n(lambda+1)$ and Pinsker's inequality,
$ H_Q(T)<=2n(lambda+1), quad u<=sqrt(ln 2 beta n (lambda+1)). $ <eq:pinsker>
If $u=0$, there is nothing to prove. Otherwise set $M=n/sqrt(u)$ and retain only those public leaves with $Q_T(t)>=2^(-M)$. The number $m$ of retained leaves satisfies $m<=2^M$, and by the entropy tail bound the total $Q$-mass $b$ of discarded leaves obeys
$ b<=frac(H_Q(T),M)<=2(lambda+1)sqrt(u). $ <eq:discard-Q>
The actual $P$-mass of discarded leaves is at most $a<=b+u$, which tends to zero with $u$.

Collapse the discarded leaves to one symbol separately under $P$ and $Q$, obtaining $P^c,Q^c$. Apply Lemma C.1 with the retained leaves and call the resulting tree $Pi'$; its actual record distribution is $P'$. On retained leaves the per-input output law is unchanged. By the entropy continuity estimate for a distribution of support at most $5m$,
$ H_(P')(T') <= H(P^c) + a log_2(5m) <= H(Q^c) + h_2(u) + u(M+1) + (b+u)(M+log_2 5). $
Using $H(Q^c)<=H_Q(T)-b M+b log_2(1\/b)$ and cancelling the $b M$ term gives
$ H_(P')(T') - H_Q(T) <= h_2(u) + u(2M+1) + (b+u)log_2 5 + b log_2(1\/b). $ <eq:entropy-cont>
The expected Hamming error on the retained region transfers from $Q$ to $P'$ at total-variation cost $u$, while the discarded region contributes at most $a$; therefore
$ frac(bb(E)_(P') K,n) <= frac(bb(E)_Q K,n) + u + a. $ <eq:error-cont>
Since $Pi'$ is a legal tree, #ref(<eq:G-zero>) and #ref(<eq:entropy-cont>) give
$ G_n^lambda(0) <= G_n^lambda(beta) + epsilon + o(1), $ <eq:endpoint-cont>
After division by $n$, the error tends to zero with $u$ uniformly for $n>=1$, including bounded block lengths. Taking the optimization tolerance to zero proves #ref(<eq:C-cont>).

Directly estimating the entropy of an arbitrary transcript by its total variation from $Q$ produces an uncontrolled $log(5m)$ factor. The pruning lemma removes this factor by replacing the tail by $O(m)$ leaves.

== Identifying the endpoint with information cost

We prove
$ inf_(n>=1) G_n^lambda(0) = J_mu^lambda. $ <eq:fixed-endpoint>
For the lower bound, take any finite tree on $n$ coordinates and retain all environments of the local operations. Store each public history in two matched orthogonal labels, one at each party, in a fixed time order. Each sender keeps a coherent copy of its orthogonal signal label. Tracing out the sender makes the signal and earlier record classical. Conditional on the past, half the conditional mutual information of a classical public message is at most one half of its classical conditional entropy. Hence the total message information of the block tree is at most $frac(1,2)H_P(T)$ by the chain rule.

On the purification of $mu^n$, split the conditional mutual information of Alice's messages coordinatewise in forward order and Bob's messages in reverse order. At step $i$, assign the earlier reference factors to Bob and the later factors to Alice; all other inputs and reference systems are supplied by the pre-shared state and remain untouched by the additional reference. Each embedded protocol reproduces the marginal error probability of coordinate $i$ on the single-copy prior $mu$. Therefore
$ n J_mu^lambda <= frac(1,2) H_P(T) + lambda bb(E)_P K, $
which yields $G_n^lambda(0)>=J_mu^lambda$ for every $n$.

For the opposite inequality, take a near-optimal finite fixed-order one-copy protocol $pi$. Apply the fixed-source simulation lemma of Touchette [1] to the diagonal input distribution and its purification. For every fixed small simulation error and rate slack it gives, for all sufficiently large $n$, a block protocol with total communication at most $n(J_mu(pi)+epsilon)$ and error fraction at most $Pr_mu[pi " errs"]+epsilon$. Teleporting each qubit uses two classical bits, so the entropy of the resulting public record is at most $2n(J_mu(pi)+epsilon)$. Deterministic padding to maximum length does not increase this bound. Thus
$ inf_n G_n^lambda(0) <= J_mu(pi)+epsilon + lambda(Pr_mu[pi " errs"]+epsilon). $
Taking the infimum over $pi$ and letting $epsilon -> 0$ gives #ref(<eq:fixed-endpoint>).

Finally $J_mu^lambda$ increases to $j_mu(0)$. The upper bound follows by taking the error to zero at each fixed penalty. Near minimizers have error at most $(j_mu(0)+1)/lambda$, giving the reverse limit. Identifying the supremum over full-support priors with $Q_0$ uses the minimax and exactification results in [2,3].

== Necessary conditions for a gap

Let $G^lambda(beta)=inf_n G_n^lambda(beta)$. A sufficient condition for the unrestricted strong converse is
$ lim_(beta -> 0) G^lambda(beta) = J_mu^lambda quad "for every full-support " mu " and every finite " lambda. $ <eq:strong-condition>
If #ref(<eq:strong-condition>) holds, then #ref(<eq:C1>), #ref(<eq:C3>) and the definition of $j_mu(0)$ give $T_"exp"=Q_0$. The condition may be strictly stronger than the desired statement because it controls every finite penalty separately rather than the worst-input threshold directly.

Suppose instead that $T_"exp"<Q_0$. Since $Q_0=sup_(mu "full support") sup_(lambda<infinity) J_mu^lambda$, choose a full-support $mu$ and a finite $lambda$ such that $J_mu^lambda>T_"exp"$. Put $J=J_mu^lambda$ and choose $0<eta<(J-T_"exp")\/3$. Take the optimization errors tending to zero. By #ref(<eq:C1>) and the monotonicity of $G_n^lambda(beta)$ in $beta$, for every sequence $beta_k -> 0$ one can choose $n_k$, a finite tree $Pi_k$, and a tilted joint law $Q_k<<P_k$ in #ref(<eq:variational-C>) such that
$ frac(H_(Q_k)(T_k),2n_k) + lambda frac(bb(E)_(Q_k) K_k,n_k) + frac(D_"KL"(Q_k parallel P_k),2 beta_k n_k) <= J - eta. $ <eq:gap-seq>
More precisely, choose the objective value within $o(1)$ of $G^lambda(beta_k)$. Evaluating the same candidate at $2 beta_k$ decreases its objective by $frac(D_"KL"(Q_k parallel P_k),4 beta_k n_k)$. This decrease is at most $G^lambda(beta_k)-G^lambda(2 beta_k)+o(1)$, which tends to zero. Hence
$ frac(D_"KL"(Q_k parallel P_k),beta_k n_k) -> 0. $ <eq:D2-small>
If $norm(Q_k-P_k)_1->0$ along a subsequence, the pruning argument of #ref(<eq:entropy-cont>) gives $G_(n_k)^lambda(0)<=J-eta+o(1)$, contradicting $inf_n G_n^lambda(0)=J$. Hence
$ liminf_k norm(Q_k-P_k)_1 > 0. $ <eq:TV-nonzero>
Pinsker's inequality therefore bounds the divergence away from zero for all sufficiently large indices. Together with #ref(<eq:D2-small>) this gives
$ n_k beta_k -> infinity. $ <eq:nbeta-large>
Thus every hypothetical failure of the unrestricted strong converse would have to contain tilted block solutions satisfying simultaneously
$ n_k beta_k -> infinity, quad D_"KL"(Q_k parallel P_k)=o(beta_k n_k), quad liminf_k norm(Q_k-P_k)_1>0. $ <eq:necessary-triplet>
These conditions restrict a counterexample, but do not by themselves exclude it. They also show why a numerical search at one fixed value of $beta$ over individual block lengths cannot settle #ref(<eq:strong-condition>).


= A fourth-moment bound for finite blocks

The matrix formula in Section 4 asks for a certificate at every dimension and block length. We now derive a bound that requires only the operator norms of finitely many submatrices of a single function table.

Choose a nonempty subtable $X_0 times Y_0 subset X times Y$ and write $d=|X_0| dot |Y_0|$. Define the 0-1 matrix $G$ with rows indexed by $(x,z) in X_0 times Z$ and columns indexed by $y in Y_0$:
$ G_((x,z),y) = 1 quad "if " z=f(x,y), quad G_((x,z),y)=0 quad "otherwise". $ <eq:G-table>
Delete empty rows. Write $N(y)$ for the set of neighbors of column $y$ and $N(i)$ for the set of neighbors of a row $i=(x,z)$. For every edge $(i,j)$ of $G$, let $C_(i j)$ be the submatrix of $G$ with rows $N(j)$ and columns $N(i)$, and put
$ m := max_(G_(i j)=1) norm(C_(i j))_"op". $ <eq:m-def>

#stmt("Theorem D (fourth-moment bound)")[On $X_0 times Y_0$, draw input pairs independently and uniformly and repeat $n$ times. Every admissible protocol of worst-path cost $q$ qubits satisfies
$ p_"worst" <= p_"av" <= 2^(q\/2) (frac(m^2,d))^(n\/4). $ <eq:D-bound>
Consequently, at every rate $R<R_4:=frac(1,2)log_2(d\/m^2)$, the negative logarithm of the optimal per-block success probability is at least $(R_4-R)n\/2$. ]

The proof separates the communication-dependent factor $2^(q\/2)$ from a fourth-moment bound for the terminal correct-output support. We retain all local environments and regard the shared randomness as fixed.

== Coefficient matrices and input-controlled isometries

Teleport every qubit message into two public classical bits using pre-shared EPR pairs. The total public depth is at most $2q$. At each public node $h$ write $Z_h$ for the coefficient matrix of the unnormalized bipartite pure state, with rows indexed by Alice's computational basis including her input string $x in X_0^n$ and columns indexed by Bob's basis including $y in Y_0^n$. For a fixed $(x,y)$, the $(x,y)$-block of $Z_h$ is the amplitude matrix along history $h$ multiplied by $d^(-n\/2)$, where $d=|X_0| dot |Y_0|$. Thus
$ norm(Z_h)_2^2 = Pr[(x,y) " reaches " h] $ <eq:Z-mass>
when $(x,y)$ is uniform on $X_0^n times Y_0^n$. The registers of either party may have arbitrary finite dimension; we pad matrices by zero if necessary.

Let $sigma$ be a positive semidefinite matrix of trace one that is block diagonal with respect to Alice's input labels $x$, and let $tau$ be an analogous trace-one matrix block diagonal with respect to Bob's input labels $y$. Define
$ M(Z) = sup_(sigma,tau) norm(sigma^(1\/8) Z tau^(1\/8))_(4\/3). $ <eq:M-def>
All inverses below are taken on supports and can be replaced by positive-definite approximations.

*Controlled isometries.* If $U$ is block diagonal with respect to Alice's input labels and $U^* U=I$, then $M(U Z)=M(Z)$. Indeed, operator concavity of the matrix power gives
$ U^* sigma^(1\/4) U prec.eq (U^* sigma U)^(1\/4). $
The compression $U^* sigma U$ has trace at most one and can be completed to a density matrix. Multiplying on the left and right by $tau^(1\/8)Z^*$ and its adjoint, and using monotonicity of eigenvalues, yields $M(U Z)<=M(Z)$. Choosing $sigma=U sigma_0 U^*$ gives the converse. The analogous assertion holds for column isometries and for the transpose appearing in Bob's local operations.

== Initial value and single-branch inequality

At the root, write $Z_"root"=U Gamma V^*$ with $norm(Gamma)_2=1$, where $U$ and $V$ append uniform input superpositions on Alice's and Bob's sides. Put $a=|X_0|^n$ and $b=|Y_0|^n$. Then
$ U^* sigma^(1\/4) U = a^(-1) sum_x sigma_x^(1\/4) prec.eq a^(-1\/4) (sum_x sigma_x)^(1\/4). $
The same estimate holds on Bob's side. Two polar decompositions and Schatten Hölder with exponents $8,2,8$ give
$ M(Z_"root") <= (a b)^(-1\/8) = d^(-n\/8). $ <eq:root-M>
Equality is obtained by distributing $Gamma Gamma^*$ and $Gamma^* Gamma$ equally over all input labels; the value is independent of the entanglement spectrum.

#stmt("Lemma D.1 (single-branch inequality)")[Suppose an $r$-outcome purified instrument on Alice's side produces matrices $Z_1,dots,Z_r$ whose vertical concatenation is a controlled isometry of $Z$. Then
$ (sum_(j=1)^r M(Z_j)^2)^(1\/2) <= r^(1\/8) M(Z). $ <eq:branch-ineq>
The transposed, horizontal version holds for Bob. ]

*Proof.* Choose positive matrices $sigma_j,tau_j$ and matrices $Y_j$ with $norm(Y_j)_4=1$ such that the real parts of $Tr(Y_j^* sigma_j^(1\/8) Z_j tau_j^(1\/8))$ approximate $M(Z_j)$ arbitrarily closely. Take positive weights $w_j$ with $sum_j w_j^2=1$. Set
$ sigma = frac(1,r) "blockdiag"(sigma_1,dots,sigma_r), quad tau = sum_j w_j^2 tau_j, $ <eq:sigma-tau-choice>
and let $Y$ be the vertical concatenation of the blocks $w_j Y_j tau_j^(1\/8) tau^(-1\/8)$. The matrix $sigma$ is still block diagonal with respect to Alice's inputs. We claim $norm(Y)_4<=1$. Write $Y_j=U_j |Y_j|$. For $0<=op("Re") z<=1$ consider the analytic family whose blocks are
$ w_j U_j |Y_j|^(2(1-z)) tau_j^(z\/4) tau^(-z\/4), $ <eq:Yz>
with complex powers defined as zero on zero eigenvalues. On the left boundary the Hilbert–Schmidt norm of each block is $w_j$, so the concatenation has norm one. On the right boundary, writing $z=1+i t$, one has
$ Y(z)^* Y(z) prec.eq tau^(-(1-i t)/4) (sum_j w_j^2 tau_j^(1\/2)) tau^(-(1+i t)/4) prec.eq I, $ <eq:right-boundary>
because the square root is operator concave. Hence the Schatten 4 norm at the midpoint is at most one. Equivalently, for every $D$ with $norm(D)_(4\/3)=1$, write $D=V|D|$ and pair the analytic family with $|D|^((2\/3)(1+z))V^*$; the scalar three-lines theorem and duality give the same bound.

Use this $Y$ as a dual matrix for the vertical concatenation of the $Z_j$. Adjacent factors $tau^(1\/8)$ and $tau^(-1\/8)$ cancel cyclically in the trace, so
$ M(Z) >= r^(-1\/8) sum_j w_j M(Z_j). $
Taking the supremum over the weights proves #ref(<eq:branch-ineq>). Notice that different matrices $tau_j$ have not been assumed to commute. #h(1fr) $square$

Applying #ref(<eq:branch-ineq>) at every binary node and squaring gives, by induction over the depth $2q$, a sum over all terminal histories $h$:
$ sum_h M(Z_h)^2 <= 2^(q\/2) d^(-n\/4). $ <eq:sum-terminals>
Early stopping is handled by an identity continuation, and Alice's private output is written by a controlled isometry into an orthogonal output register without changing $M$.

== A fourth moment on the support of correct answers

The following inequality holds for an arbitrary 0-1 bipartite support matrix $G$ and arbitrary block sizes. Let $W$ be a block matrix indexed by the rows and columns of $G$, zero outside the edges, and normalized by $norm(W)_2=1$. Set
$ sigma_i = sum_j W_(i j) W_(i j)^*, quad tau_j = sum_i W_(i j)^* W_(i j), $ <eq:sigma-tau-W>
and let $sigma$ and $tau$ be the block-diagonal matrices with blocks $sigma_i$ and $tau_j$. Then
$ norm(sigma^(-1\/8) W tau^(-1\/8))_4^4 <= m, $ <eq:terminal-bound>
where $m$ is defined by #ref(<eq:m-def>).

#stmt("Lemma D.2 (terminal support bound)")[Inequality #ref(<eq:terminal-bound>) holds for every such $W$. ]

*Proof.* Restrict row space $i$ to the support of $sigma_i$ and column space $j$ to the support of $tau_j$. This preserves $W$. Removing empty vertices only deletes rows and columns of the local matrices. For every ordered quadruple $(i,j,k,l)$ such that $i j$, $k j$, $k l$, $i l$ are all edges, allowing $i=k$ or $j=l$, define on the strip $0<=op("Re") z<=1$ the bounded analytic function
$ B_(i j k l)(z) = Tr[ W_(i j) tau_j^(-(1-z)/2) W_(k j)^* sigma_k^(-z\/2) W_(k l) tau_l^(-(1-z)/2) W_(i l)^* sigma_i^(-z\/2) ]. $ <eq:B-analytic>
The sum of $B_(i j k l)(1\/2)$ over all allowed quadruples is precisely the left side of #ref(<eq:terminal-bound>). For real $t$ put
$ R_(i j l)(t) = norm(W_(i l)^* sigma_i^(-(1+i t)/2) W_(i j))_2, quad S_(j i k)(t) = norm(W_(i j) tau_j^(-(1-i t)/2) W_(k j)^*)_2. $ <eq:R-S>
Since the remaining factors are unitary, Hilbert–Schmidt Cauchy–Schwarz gives
$ |B_(i j k l)(1+i t)| <= R_(i j l)(t) R_(k l j)(t), quad |B_(i j k l)(i t)| <= S_(j i k)(t) S_(l k i)(t). $ <eq:B-boundary>
The pointwise normalizations are
$ sum_(i,j,l) R_(i j l)(t)^2 = sum_i Tr[sigma_i^(-(1-i t)/2) sigma_i sigma_i^(-(1+i t)/2) sigma_i] = 1, $ <eq:R-normal>
and similarly $sum_(j,i,k) S_(j i k)(t)^2=1$.

For each of the two boundary edges, the harmonic measure of the midpoint is $1\/2$, and conditionally on either edge it is
$ d nu(t) = frac(d t, cosh(pi t)). $ <eq:nu>
Indeed, $z|->e^(i pi z)$ maps the strip to the upper half-plane, sends the midpoint to $i$, and the Poisson kernel after mapping $i$ to the origin is $d u\/(pi(1+u^2))$ on the real line; substituting $u=+-e^(-pi t)$ gives #ref(<eq:nu>). Apply the circle subharmonic mean to $log |B|$ after mapping back, and Jensen's inequality to the factors. Zeroes are handled by applying the estimate to $log(|B|+epsilon)$ and letting $epsilon->0$; the functions are bounded and the point at infinity has measure zero. With
$ r_(i j l) = (integral R_(i j l)(t)^2 d nu(t))^(1\/2), quad s_(j i k) = (integral S_(j i k)(t)^2 d nu(t))^(1\/2), $ <eq:r-s>
the resulting estimate is
$ |B_(i j k l)(1\/2)| <= sqrt(r_(i j l) r_(k l j) s_(j i k) s_(l k i)). $ <eq:B-midpoint>
Symmetry under $t->-t$ and taking adjoints give $r_(i j l)=r_(i l j)$ and $s_(j i k)=s_(j k i)$. Moreover the two arrays have squared Euclidean norms one by #ref(<eq:R-normal>). One cannot take a separate supremum on the two boundary lines; the normalization #ref(<eq:R-normal>), retained before this step, is essential.

Apply the arithmetic-geometric mean to the two products inside the square root of #ref(<eq:B-midpoint>), and relabel $(i,j,k,l)$ with $(k,l,i,j)$. This yields
$ sum_(i,j,k,l) |B_(i j k l)(1\/2)| &<= sum_((i,j):G_(i j)=1) sum_(k in N(j), l in N(i)) G_(k l) r_(i j l) s_(j i k) \
 &<= m sum_((i,j):G_(i j)=1) norm((r_(i j l))_l)_2 norm((s_(j i k))_k)_2 <= m. $ <eq:sum-B>
The last step is Cauchy–Schwarz and #ref(<eq:R-normal>). This proves #ref(<eq:terminal-bound>). #h(1fr) $square$

== Combining communication and support

At a terminal history $h$, let $P$ be the orthogonal projection retaining those blocks whose output equals $f^n(x,y)$ for Alice's input $x$ and the row label $z$. If $P Z_h!=0$, set $W=P Z_h\/norm(P Z_h)_2$. Its rows are indexed by $(x,z)$, so the block-diagonal matrix $sigma$ from #ref(<eq:sigma-tau-W>) is block diagonal with respect to Alice's inputs. Direct trace pairing gives
$ norm(P Z_h)_2 = |Tr(W^* Z_h)| <= norm(sigma^(-1\/8) W tau^(-1\/8))_4 M(Z_h). $ <eq:terminal-pairing>
Every edge matrix of the $n$-fold support is the Kronecker product of the corresponding one-copy matrices, because the neighborhoods of a product vertex are products of neighborhoods. Thus Lemma D.2 gives
$ norm(sigma^(-1\/8) W tau^(-1\/8))_4 <= m^(n\/4). $ <eq:m-product>
The zero projection case is immediate. Squaring #ref(<eq:terminal-pairing>) and summing over all terminal histories, using #ref(<eq:sum-terminals>), gives
$ sum_h norm(P Z_h)_2^2 <= m^(n\/2) sum_h M(Z_h)^2 <= 2^(q\/2) (m^2\/d)^(n\/4). $ <eq:sum-P>
The left side is the average success probability over uniform inputs on $X_0^n times Y_0^n$. Averaging over shared randomness preserves the bound, and the average is at least the worst-input probability. This proves #ref(<eq:D-bound>). #h(1fr) $square$

== Examples and scope

If every row vertex of $G$ has degree $a$, every column vertex has degree $b$, and $G$ contains no four-cycle on four distinct vertices, then after reordering every edge matrix has ones exactly on the union of its first row and first column. Computing the rank-two matrix spanned by these directions gives
$ m^2 = frac(a+b-1+sqrt((a-b)^2+2a+2b-3),2). $ <eq:m-cycle-free>
When $a=b=k$, this becomes $m^2=k-1\/2+sqrt(k-3\/4)$.

As an application, take the finite-field evaluation table $f(x,(u,v))=u x+v$ over a field of size $k$. Two distinct affine lines meet at most once, so $a=b=k$ and $d=k^3$. Theorem D gives
$ p_"av" <= 2^(q\/2) (frac(k-1\/2+sqrt(k-3\/4),k^3))^(n\/4). $ <eq:field-bound>
Hence for any fixed $Delta>0$, at rate $R=log_2 k-Delta$ the negative logarithm of the success probability is at least $(Delta\/2-O(k^(-1\/2)))n$. The zero-error protocol that sends the pair $(u,v)$ uses rate $log_2 k$. This example establishes a per-block exponent and makes no claim to improve the exact zero-error threshold of the table.

For the six-cycle endpoint function the support graph is a cycle of length 12, so $a=b=2$ and $d=12$. Then $m^2=(3+sqrt(5))\/2$ and $R_4$ is approximately $1.098$. This leaves a gap to the direct zero-error rate of half the logarithm of six.

If one first restricts to a subtable on $b$ coordinates and repeats it $n$ times, one obtains a per-coordinate exponent starting at $R_4\/b$. To recover a bound on the original $n$-coordinate function one fixes the remaining input coordinates in the protocol and scores only the complete $b$-block, while still charging cost against the original worst-path budget $q$.


#pagebreak(weak:true)
#set par(leading:0.52em)
= Refinement by joint type and applications to graphs

The largest local norm in Theorem D may belong to a rare edge. By restricting the terminal projection to one joint type, we can replace its logarithm by an average.

#stmt("Theorem E (type refinement)")[
Let $P$ be any joint law on $X times Y$. Write $Z=f(X,Y)$ and use the support of $((X,Z),Y)$ as the incidence matrix $G$. Write $c_(i j)=norm(C_(i j))_"op"^2$ on its edges. Put
$ B(P)= H_P(X,Y)-3 I_P(X:Y)-bb(E)_P log_2 c_((X,Z),Y). $
Then $E(R)>=frac(max(0,B(P)-2R),4)$. If $B(P)>2R$, the average success under $P^n$ also decays exponentially.
]

*Proof.* Fix an $n$-type $Q$ supported on $P$. Take the Cartesian product of its two marginal type classes. Denote the size of this rectangle by $d_n$ and the size of the joint type class by $e_n$. Use the uniform law on the rectangle at the root. At the end retain only the correct blocks whose input pair has type $Q$. The resulting graph $G_Q$ is a subgraph of the product incidence graph. The proof of Theorem D applies to this single rectangle with the reduced terminal mask, because Lemma D.2 allows arbitrary supports. Conditioning on the joint type gives
$ p_("av"|Q) <= frac(d_n,e_n) 2^(q\/2) d_n^(-1\/4) m(G_Q)^(1\/2). $
For each edge of $G_Q$, its local matrix is dominated entry by entry, after zero padding, by the Kronecker product of the corresponding one-coordinate local matrices. Taking absolute values of test vectors shows monotonicity of the operator norm for nonnegative matrices. Every retained edge has the same empirical law, so
$ m(G_Q)^2 <= 2^(n bb(E)_Q log_2 c_((X,Z),Y)). $
Keep the local constants fixed on the support of $P$, also when $Q$ has smaller support. The usual type-size bounds now give
$ p_("av"|Q) <= (n+1)^(|X| dot |Y|) 2^(q\/2-n B(Q)\/4). $
Indeed, $3(H_Q(X)+H_Q(Y))/4-H_Q(X,Y)=(-H_Q(X,Y)+3I_Q(X:Y))/4$. Approximating $P$ by types gives the worst-input claim. Summing over types under $P^n$ gives
$ E_P(R) >= min_(Q << P) (D_"KL"(Q parallel P)+frac(max(0,B(Q)-2R),4)). $
The expression is continuous on the support face and both summands are nonnegative. When $B(P)>2R$ they have no common zero. #h(1fr) $square$

== Simple bipartite graphs

Bob has an edge of a simple bipartite graph. Alice chooses a side and must output the incident vertex on that side. For an endpoint of degree $a$, the local matrix has two rows. The first contains $a$ ones and the second has a single one, since two distinct edges cannot share both endpoints. Its squared norm is
$ L(a)=frac(a+1+sqrt((a-1)^2+4),2). $

Suppose each side has a constant degree, possibly different on the two sides. Let the side sizes be $u,v$ and let the smaller degree be $t>=2$. Take a uniform edge and an independent side with probabilities proportional to the side sizes. The output vertex including its side is uniform. Given the vertex, the edge is uniform among its neighbors. Consequently
$ B(P)=log_2(u+v)-bb(E) log_2 (frac(L(a),a)). $
Rationalizing the square root shows $L(a)-a<=1/(a-1)$. Thus
$ frac(1,2)log_2 frac(u+v,1+1/(t(t-1))) <= T_"exp" <= R_"van" <= frac(1,2)log_2(u+v). $
For the last inequality, Alice sends the type and the index within the type class of her side string. Bob encodes the answer using the corresponding mixed radices. If the fraction choosing the first side is $p$, the total bit cost is at most
$ n(h_2(p)+p log_2 u+(1-p)log_2 v)+O(log n)<=n log_2(u+v)+O(log n). $
Superdense coding halves the leading term. This yields an additive gap of order at most $t^(-2)$, taking the block limit separately for each fixed graph.

== A connected example with 64 columns

Take two disjoint complete bipartite graphs with side sizes $(4,8)$ and $(8,4)$. Identify one left vertex of the first with one left vertex of the second. This graph has 64 edges. Its connectedness implies that a label recoverable from either endpoint alone must be constant. Choose each side and each edge independently and uniformly. Among the 128 incidences, 60 have degree four, 56 have degree eight and 12 have degree twelve. Hence
$ C = (L(4)^60 L(8)^56 L(12)^12)^(1\/128), quad T_"exp" >= frac(1,2) log_2 (128/C) approx 2.17630. $
Even replacing $L(a)$ by $a+1$ gives a rate above $frac(1,2)log_2 18$, as certified by
$ 5^60 9^56 13^12 18^128 < 128^128. $

*Phase completion bound.* On $b$ copies choose independent row and column laws $alpha,nu$, each arbitrary across coordinates. For each row string $x$, assign random unit phases to answer strings. Form the expected outer product of the vector with entries $sqrt(nu_y)$ times the phase of the answer at $(x,y)$, averaging also over $x$. A Hermitian completion must preserve entries for column pairs agreeing on some positive-mass row. We show that its operator norm $s$ satisfies $1/s<=18^b$.

Let $t$ record the original component of each edge, indexing each component by its smaller side. On row $x$, columns of type $t$ yield at most $4^b 2^(d_H(t,x))$ answers. Some answer class therefore carries at least the group mass $nu_t$ divided by this count. For $alpha_x>0$ the principal submatrix on this class is fixed. Its contribution from $x$ has norm $alpha_x$ times the class mass, and every other contribution is positive semidefinite. Summing the bounds on $nu_t$ gives
$ 1/s <= 4^b sum_t 1/M_t, quad M_t=max_x alpha_x 2^(-d_H(t,x)). $
Let $pi_t$ be proportional to $1/M_t$. For every coupling of $X,T$ with marginals $alpha,pi$, the entropy identity bounds the logarithm of the sum by $H(X)+H(T)+bb(E)d_H(X,T)$. At each step use a common fresh uniform draw to couple the next bits with probabilities $p,q$ given their respective pasts. By the chain rule the bound is at most $b log_2(9/2)$, since
$ h_2(p)+h_2(q)+|p-q| <= log_2(9/2) $
by separate maximization on $p>=q$ and $q>=p$. Thus $-frac(log_2 s,2b)<=frac(1,2)log_2 18$ for all $b$. Theorem E strictly improves this bound. The exact threshold remains open.

#pagebreak(weak:true)
#set par(leading:0.64em)
= Limits of reversing the success projection

Both examples use a fixed unitary implementation. They concern what can be deduced from its reversed state, leaving open the possibility of choosing a different implementation.

== A constant function with a nonlocal reversed state

Take $f_0 equiv 0$, $X=Y=Z={0,1}$, and let $mu$ be the independent uniform prior. For block length $n$, Alice must output the $n$-bit zero vector. Consider the following single-message protocol with no shared entanglement.

First Alice sets an output flag $F$ to $|0>$, with all remaining output positions set to zero. Bob uses local controlled-NOT gates to copy his read-only input $y^n$ into an $n$-qubit register $C$ and sends $C$ to Alice. Alice applies the controlled phase $(-1)^(sum_(j=1)^n x_j y_j)$ on $F$, controlled by $C$ and her read-only input $x^n$, then applies a Hadamard gate to $F$ and measures it. The output is $(F,0,dots,0)$. Let $U=H_F Z_F^(sum_j x_j y_j)$ be the corresponding unitary dilation.

For every input pair the probability that $F=0$ is exactly $1\/2$. Hence
$ p=frac(1,2), quad nu=mu^(⊗ n), quad q=n, $ <eq:constant-protocol>
where $q$ is the single-message cost. Since Bob copies a read-only classical register, after tracing out the sender the $n$-qubit message is classical in the computational basis. Thus
$ J_(mu^n)(Omega;U) <= frac(1,2) log_2 dim C = frac(n,2). $ <eq:constant-J>
Here $Omega$ is the reversed success trajectory defined below.

To state the quantitative obstruction, let $Psi$ purify the input together with any prior entanglement. For a protocol with average success probability $p>0$ and full unitary dilation $U$ preserving the public history, inputs, and auxiliary registers, let $P$ project onto all-correct outputs and put
$ |Omega> = frac(U^* P U |Psi>,sqrt(p)). $ <eq:Omega-def>
Under the tilted input distribution $nu(u)=mu^n(u) Pr(u " succeeds")\/p$ one has $D(nu norm mu^n)<=log_2(1\/p)=o(n)$ whenever $p>=2^(-o(n))$, and the message-information sum along $Omega$ is at most $q$.

For each coordinate $i$, retain the $i$-th pair of inputs and redistribute the remaining reference factors: earlier factors to Bob and later factors to Alice. Let $v^i_(x,y)$ be the normalized resulting family and define
$ d_i = inf_(Gamma,U_x,V_y) max_(x,y) norm(v^i_(x,y) - (U_x ⊗ V_y) Gamma)_2. $ <eq:d-i>



In the constant-function protocol, reversing the output projection and the encoding leaves the input distribution unchanged and produces the flag state
$ |v(x^n,y^n)>_F = frac(|0> + (-1)^(sum_j x_j y_j)|1>,sqrt(2)). $ <eq:constant-reverse>
Fix coordinate $i$. Among the four normalized target vectors indexed by $(x_i,y_i)in {0,1}^2$, the vectors for $(00),(01),(10)$ are equal and the vector for $(11)$ is orthogonal to them. Any local-isometry family $W_(x,y)=(U_x ⊗ V_y)Gamma$ satisfies
$ norm(W_11-W_01) = norm(W_10-W_00), $ <eq:isometry-difference>
because $V_0$ and $V_1$ are isometries, so the squared norm of $(A ⊗ V_y)Gamma$ is independent of $y$. If all four target vectors are approximated within distance $d_i$, then $sqrt(2)-2d_i <= norm(W_11-W_01)=norm(W_10-W_00)<=2d_i$, and therefore
$ d_i >= frac(sqrt(2),4)=frac(1,2sqrt(2)) quad "for every " i. $ <eq:constant-di>







This example does not violate the strong converse because $Q_0(f_0)=0$ and the rate satisfies $q\/n=1>Q_0$. It excludes a candidate message-ledger lemma, not the desired theorem. A related audit point is that conditional mutual information is not equal to a recovery relative entropy even for pure states. For
$ |psi> = frac(|00>_(R Y)|a>_B + |11>_(R Y)|b>_B,sqrt(2)), quad <a|b>=frac(1,2), $
the pure-state formula gives $I(R:B|Y)=S(B)=h_2(3\/4)$. The recovery isometry $|0>|->|0>|a>$, $|1>|->|1>|b>$ yields a recovered state whose restriction to the span of the two components has diagonal entries $1\/2$ and off-diagonal entries $1\/4$. The original pure state is the eigenvector of eigenvalue $3\/4$, so
$ inf_(cal(R)) D_"KL"(psi_(R B Y) norm cal(R)(psi_(R Y))) <= -log_2(3\/4) < h_2(3\/4). $
The counterexamples here use no recovery identity.

== A near-optimal protocol for XOR

Now take $f(x,y)=x ⊕ y$ with $X=Y=Z={0,1}$ and the independent uniform prior. The exact zero-error single-copy threshold is $1\/2$. Indeed, given $x$ the correct answer uniquely determines $y$. After teleporting all messages, guessing the skipped signals with public randomness retains at least $4^(-q)$ of every success mass; with no communication Alice cannot recover uniform $y^n$ with average probability exceeding $2^(-n)$. Thus $p_"min"<=p_"av"<=2^(2q-n)$, and sending $2q<=n$ bits of $y$ achieves the same order. In particular the full exponential strong converse holds for the XOR function.

Let $n=k+m$ with $m>=2$ even, and split the inputs into a head block $H$ of length $k$ and a tail block $T$ of length $m$. Bob sends $y_T$ to Alice by superdense coding in a single message of $q=m\/2$ qubits. Alice coherently decodes the computational-basis string. She keeps a $k$-bit guess register $G$ initialized to $|0>$, applies Hadamard gates to all $k$ qubits of $G$, and applies $H_"Had" Z_F^(sum_(i in T) x_i y_i)$ to a flag initialized to zero, with the phase applied before the Hadamard. Finally she forms the output from $G$ and $y_T$ by the following rule: on the head she outputs $x_H ⊕ G$, and on the tail she outputs $x_T ⊕ y_T ⊕ (F e_1)$, where $e_1$ flips the first tail coordinate. This is obtained by XORing the retained registers into a fresh output register. For every fixed input, the head is correct exactly when $G=y_H$ (probability $2^(-k)$), and the tail is correct exactly when $F=0$ (probability $1\/2$, independent of the head). Hence
$ q=frac(m,2), quad Pr("all correct" | x,y)=2^(-k-1). $ <eq:xor-protocol>
This is within a factor two of the optimal success at the same budget. For $k=o(n)$ the success is $2^(-o(n))$ and the rate tends to $1\/2$; for $k>0$ every block has rate strictly below $1\/2$.

Let $U$ be this specified unitary dilation and $P$ the all-correct output projection. The normalized reversed state $U^* P U|Psi>\/sqrt(p)$ has exactly the uniform input distribution, and all originally fixed registers are restored. Its only input-dependent part is on Alice's side and equals
$ |v(x,y)> = H^(⊗ k)|y_H>_G ⊗ frac(|0>_F + (-1)^(sum_(i in T) x_i y_i)|1>_F,sqrt(2)). $ <eq:xor-reverse>
For every $i in T$, among the four normalized target vectors the three cases with $x_i y_i=0$ coincide and the case $(1,1)$ is orthogonal. The same isometry-difference argument as #ref(<eq:isometry-difference>) gives
$ d_i >= frac(sqrt(2),4) quad "for all " i in T. $ <eq:xor-di>

One can also compute the message information of the reversed trajectory exactly. Let $C$ be the transmitted $m\/2$ qubits, $A$ the receiver's system before reception, and $R$ the input reference. After tracing the sender, conditioned on $y_T$ the register $C$ together with Alice's half forms a pure Bell string, so $S(C|A R)=-m\/2$. Without conditioning on $R$, the orthogonal Bell strings behave as a classical label, and thus $S(C|A)=H(y_T|X F G)-m\/2$. Given $X$, the flag reveals one parity bit unless $x_T=0$, an event of probability $2^(-m)$. The head carries no tail information. It follows that
$ J(Omega;U) = frac(1,2) I(C:R|A) = frac(m-1+2^(-m),2). $ <eq:xor-J>
Thus the message information is within half a qubit of the physical cost $m\/2$.

For completeness we compute two comparison costs. For Alice, trace out Bob and compare the remaining state of Alice and the reference with states obtained from the original input purification by a channel on Alice's input alone, tracing out Bob. Let $C_A$ be the infimum of the relative entropy in nats. Define $C_B$ symmetrically and $C=C_A+C_B$. The independent uniform inputs force each candidate to be a product with the remote reference label. By the product-reference identity the cost in bits is at least the mutual information with that label. This is attainable. Alice samples a uniform remote string and coherently prepares the work state in #ref(<eq:xor-reverse>) controlled by her own input. Bob dephases the head and applies either the identity or a uniform random phase flip string on the tail with equal probability. Both append their original local entanglement marginal. These channels reproduce the required average marginals.
    
Write $|chi_t> = 2^(-m\/2) sum_u (-1)^(t dot u) |u u>$ for the Fourier basis on the matched tail labels. The two conditional comparison divergences have closed forms. Put $D=2^m$ and let $s_m$ be the Shannon entropy of a distribution on $D$ symbols with one probability $(D+1)\/(2D)$ and $D-1$ probabilities $1\/(2D)$. In bits,
$ frac(C_A,ln 2)=k+s_m, quad frac(C_B,ln 2)=s_m-1+frac(1,D), quad frac(C,ln 2)=n+1+o(1). $ <eq:xor-C>
To see this, condition on $y$. Alice and her local reference contain an orthogonal record of the head and the pure tail state $(|0>|chi_0>+|1>|chi_(y_T)>)\/sqrt(2)$. The normalized Gram matrix of the $D$ equiprobable tail states has diagonal $1\/D$ and off-diagonal entries $1\/(2D)$. Its spectrum gives entropy $s_m$. On Bob’s side, conditioning on $x$ gives an equal mixture of $|chi_0>$ and $|chi_(x_T)>$ on the tail. Its entropy is one bit unless $x_T=0$. Averaging first over $x$ gives entropy $s_m$, so the difference is $s_m-1+1\/D$.

For $k=o(n)$, the protocol achieves half the optimal success probability and uses a rate approaching $1\/2$. Yet on every tail coordinate the reversed state stays a constant distance from any locally prepared family. The two comparison costs also sum to a quantity linear in $n$. These statements concern the specified implementation. Removing its flag operation eliminates the tail obstruction. In particular, the example does not address a fixed rate gap below $1\/2$.


#pagebreak(weak:true)
= The remaining threshold question

The open question is whether $T_"exp"=R_"van"$ for every finite total function. In light of [2], it suffices to prove $E(R)>0$ whenever $R<Q_0(f)$. Corollary B.1 gives a necessary and sufficient certificate at each such rate. The functions in the certificate may depend on block length and dimension, but the exponential constants must be uniform.

For a fixed error $0<epsilon<1$, let $q_n(epsilon)$ denote the infimum of worst-path cost subject to worst-input block error at most $epsilon$. Directly from the definitions,
$ T_"exp" <= liminf_n frac(q_n(epsilon),n) <= limsup_n frac(q_n(epsilon),n) <= R_"van". $
Equality of the outer terms would determine the amortized rate for every fixed error. Theorem E narrows this interval for biregular graphs. For general functions, Theorem C isolates a sufficient analytic step. One must control the effect of the tilt after taking the infimum over block lengths. The pruning argument handles $n beta -> 0$, whereas a gap would require near minimizers with $n beta -> infinity$. Controlling this latter regime remains open.

*Disclosure.* Generative AI was used extensively in developing the arguments, drafting the manuscript, and writing verification scripts. The results are research claims and have not undergone peer review. The general exponential strong converse remains open.

== References

[1] D. Touchette. #link("https://arxiv.org/abs/1404.3733")[Quantum Information Complexity and Amortized Communication.] arXiv:1404.3733.

[2] Project companion manuscript. _Zero-error quantum information and reliable interactive computation._ 27 December 2026. Included as #raw("Companions/rate.pdf").

[3] Project companion manuscript. _Strong converses for quantum replies after classical interaction._ 28 December 2026. Included as #raw("Companions/converse.pdf").

