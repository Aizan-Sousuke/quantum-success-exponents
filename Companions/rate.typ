#set document(title:"Zero-error quantum information and reliable interactive computation")
#set page(paper:"a4",margin:(x:24mm,y:24mm),numbering:"1",header:context if counter(page).get().first()>1 {set text(size:9pt,fill:rgb("#235962"));smallcaps[Interactive quantum communication];h(1fr);[Information and reliability];line(length:100%,stroke:0.4pt)})
#set text(size:11pt,lang:"en")
#set par(justify:true,leading:0.64em)
#set heading(numbering:"1.")
#show heading.where(level:1): set text(size:16pt,fill:rgb("#174653"))
#let E=math.bb("E")
#let ket(v) = $|#v angle.r$
#let bra(v) = $angle.l #v|$
#let Tr=math.op("Tr")
#let err=math.op("err")
#let supp=math.op("supp")
#let rate=math.cal("R")
#let stmt(name,body)=block(inset:(left:9pt),stroke:(left:1.2pt+rgb("#29736d")),[*#name.* #body])
#align(center)[
#text(size:19pt,weight:"bold")[Zero-error quantum information and#linebreak()reliable interactive computation]
#v(5pt)
#text(size:10pt)[Research draft · 27 December 2026]
]
#block(inset:(x:7mm))[
*Abstract.* For a finite total function with one output party, we characterize the amortized entanglement-assisted communication rate under vanishing worst-case block error. It equals the infimum, over protocols exact on one copy, of the maximum quantum information cost over input laws. Every strictly larger rate permits exponentially small block error. The converse at lower rates bounds success away from one. We also give a distributional formula for the entire worst-input expected Hamming distortion curve. Two ingredients address the zero-error endpoint. A coherent correction removes small error at vanishing additional information cost. A deterministic family of groups lets the parties repair every sparse set of errors with sublinear communication when its density vanishes. We prove an exponential converse under a degree approximation condition on the observable counting correct answers after inverse evolution. A hierarchy of bounded corrections attains rates arbitrarily close to the unrestricted threshold under this condition.
]
= Introduction

Computing a list of function values is sensitive to the error criterion. Even a small constant probability of failure on each independent instance can make the probability of a correct list exponentially small. Conversely, a protocol may correlate all its errors. Marginal error estimates alone give little control over the list.

We study finite classical inputs, a single output party, unlimited finite prior entanglement, and arbitrary finite interaction. Communication is charged on the worst path. We use Touchette's quantum information cost and fixed-source simulation [1]. Our target is a worst-input computation problem. A finite cover of the input simplex lets us choose among fixed-source simulations. We only have to control their expected fraction of mistakes. A separate repair step gives reliability for the entire list.

#stmt("Main result")[Let $Q_0$ denote the least worst-prior information cost of exact single-instance computation, with infima understood. For every $R>Q_0$ we achieve worst-input block failure $2^(-Ω(n))$ at rate $R$. For $0<=R<Q_0$, worst-input success has limsup at most $R/Q_0$, with a quadratic improvement at small ratios in Section 8.1.]

The second statement is a weak converse. Whether success must decay exponentially at every lower rate is left open. This distinction matters for the two-way question raised in [2]. Sections 8–10 give a reduction and a positive result under a structural condition. Sections 11–12 refine the message and directional budgets. Section 13 proves the same threshold for all fixed block errors within a class defined by operator approximation. Its achievable rates approach the unrestricted vanishing-error rate.
#pagebreak()
= Model and statements

Fix a total function $f:X times Y -> Z$ on finite nonempty sets. Alice holds $x$, Bob holds $y$, and Alice alone must output $f(x,y)$. For $n$ copies the inputs are arbitrary strings and the target is the ordered vector $f^n$. All logarithms are binary unless marked $ln$.

*Operational protocols.* Each block uses a finite public tree. The next speaker, the type and width of a message and termination depend only on public history and input-independent shared randomness. Classical signals are paid for, one qubit per bit, with dense coding also allowed as an explicit protocol. A quantum message is private to the parties and does not by itself create a public branch. No timing or private stopping information is free. We allow arbitrary local operations and any input-independent finite entangled resource, with no uniform dimension or round bound. Costs are maximum path lengths in qubits. Public seeds may select finite trees. A general seed can be discretized to arbitrary accuracy on the finitely many input pairs by sampling a finite list of seeds, retaining the same budget.

Write $rate(d)$ for the infimum of $limsup_n q_n/n$ over protocol sequences whose maximum, over inputs, of the expected fraction of errors has limsup at most $d$. Write $R_v$ and $R_e$ for the corresponding infima when the maximum block error tends to zero or is at most $2^(-c n)$ for some $c>0$ and all sufficiently large $n$.

*Information protocols.* Use fixed finite message schedules, pure initial entanglement, local isometries with all environments retained, and a final local readout. Purify the diagonal input of law $mu$ by a reference $R$ carrying the pair of input labels. For message $C_i$ let $B_i$ denote the full receiver's memory just before receipt. Set
$ J_mu(Pi)=frac(1,2) sum_i I(C_i:R|B_i), quad
j_mu(d)=inf_(Pi: err_mu(Pi)<=d) J_mu(Pi). $
The error here is the probability of a wrong answer under $mu$. Define $Q_epsilon$ by taking the infimum of $max_mu J_mu(Pi)$ over protocols with error at most $epsilon$ on every input. In particular $Q_0$ requires exactness on the full domain.

#stmt("Theorem 1")[
For $0<=d<=1$,
$ rate(d)=sup_mu j_mu(d). $
Moreover,
$ R_e=R_v=rate(0)=Q_0=lim_(epsilon ↓ 0) Q_epsilon. $]

Section 3 treats the zero-error boundary. Section 4 gives the information lower bounds. Section 5 establishes achievability for expected distortion. Sections 6 and 7 prove block reliability and the success bound. None of these equalities assert a minimizing finite protocol.
#pagebreak()
= Eliminating small error coherently

#stmt("Lemma 2")[An information protocol with worst error $epsilon$ can be made exact, with at most four extra messages, increasing $J_mu$ for every $mu$ by at most
$ 2h_2(t)+2t log(|X| |Y|), quad s=2(|Y|-1)sqrt(epsilon), quad t=s/(1+s). $
Here $h_2$ is binary entropy. No bound on the physical width of the extra messages is claimed.]

*Input labels.* Keep untouched local copies of the computational basis inputs and run the given protocol on working copies. This cannot increase information cost. At any transmission, with $A$ the sender's remaining memory and $B$ the receiver's memory, purity gives
$ I(C:R|B)=S(C|A)+S(C|B). $
After tracing out the reference, the original marginals are recovered by tracing out the additional labels. Strong subadditivity therefore decreases or preserves both terms. Dilate the final measurement locally to a projective readout. If $s=0$ the result is immediate. We henceforth take $s>0$.

*Cancelling the unwanted overlaps.* Fix Alice's input $x$. Omit both untouched labels and write $phi_y$ for the normalized bipartite vector immediately before readout. Use $A,B$ for Alice's and Bob's workspaces here. For distinct answers let
$ G_(y y')=Tr_A (ket(phi_y) bra(phi_(y'))). $
Then $norm(G_(y y'))_1 <= 2 sqrt(epsilon)$. Indeed, split Alice's space by the correct projector for $y$ and its complement. The cross terms vanish under the partial trace. In each diagonal term one vector has norm at most $sqrt(epsilon)$, and the trace norm of a partially traced outer product is bounded by the product of the vector norms.

Build a positive block matrix $H$ on the direct sum of copies of $B$ indexed by $y$. For each unordered pair with different answers, add the following matrix to the corresponding two blocks, where $M=G_(y y')/s$:
$ mat((M M^*)^(1/2), -M; -M^*, (M^* M)^(1/2)). $
It is positive by singular value decomposition. Each affected diagonal trace increases by $norm(M)_1$. Thus every diagonal trace is at most one. Add a multiple of a fixed rank-one projector to each diagonal block to make its trace one.

Purify $H$ as an unnormalized vector and expand on the block index. The resulting normalized vectors $chi_y$ obey $Tr_A(ket(chi_y) bra(chi_(y')))=H_(y y')$. We may enlarge Alice's workspace, padding the original states with zeros. Use a common workspace for all $x$.

#pagebreak()
== Implementation and information accounting

Keep a flag $F$ only at Alice at the end. Our target on the workspaces is
$ ket(psi_y)=sqrt(1-t) ket(0)_F ket(phi_y)+sqrt(t) ket(1)_F ket(chi_y). $
For distinct answers the cross operator obtained by tracing out Alice, including $F$, is
$ (1-t)G_(y y')+t H_(y y')=0. $
Writing $psi_y=sum_b v_(y b) ⊗ ket(b)$ in a basis of Bob's workspace shows that every $v_(y b)$ is orthogonal to every $v_(y' c)$ for different answers. The untouched Bob label only tensors the cross operator with $ket(y) bra(y')$. Hence for each $x$ a local projective measurement can identify the answer exactly.

To realize these states, first run the original isometries including the readout dilation, with no measurement. Alice prepares $F$ with amplitudes $sqrt(1-t),sqrt(t)$.

+ Alice coherently copies $F$ in the computational basis to a qubit $D$ and sends $D$ to Bob.
+ Controlled by $D=1$, Bob swaps all his workspace except the untouched input label and $D$ into a blank payload, and writes a copy of $y$ into an address field. He sends both fields to Alice. In branch zero both fields are blank.
+ In branch one, Alice uses $x$ and the address field to select a unitary taking $phi_y$ to $chi_y$ on her workspace and the payload. One unitary per pair suffices because the controls are orthogonal. She returns both fields, retaining no extra copy of the address. In branch zero she acts trivially.
+ Bob reverses the controlled swap and address copy, then returns $D$. Alice clears it by a controlled XOR from $F$. All temporary fields are now blank. In particular Bob retains no extra branch label.

For the first and last transmissions the message entropy is $h_2(t)$, since $F$ is retained and its two values remain orthogonal. Use $I(C:R|B)<=2S(C)$. At each of the two payload transmissions both parties still possess the flag. Tracing out the sender leaves a classical flag at the receiver. The conditional information is an average over that flag. In branch zero it vanishes. In branch one it is at most $2log dim R$ by the conditional entropy bounds for $R$. This proves Lemma 2. #h(1fr) $square$

#stmt("Consequence")[We have $lim_(epsilon ↓ 0) Q_epsilon=Q_0$. For any fixed $mu$, $j_mu(d)$ is right-continuous at zero. Indeed, average error $d$ bounds the maximum error on the support by $d/min_(u in supp(mu))mu(u)$. Apply the same construction using only supported columns in each row. For missing pairs complete the controlled unitaries arbitrarily.]
#pagebreak()
= Information lower bounds

*Public schedules.* For any block protocol and law $nu$, a fixed-schedule information protocol with identical output statistics has information cost at most the expected path cost under $nu$. To see this, teleport every qubit using two classical bits and fresh entanglement. Split all classical messages into bits. At each depth schedule two slots, one per direction. The inactive slot carries zero. Dilate local instruments, retaining environments. Simulate public coins by a pure shared state with the same basis label on both sides. Both parties permanently retain copies of past public bits. The sender of a bit keeps a copy of it as well. This preserves output statistics by orthogonality of the record copies.

At each slot, tracing out the sender makes both the receiver's history and the message classical in the reduced state used to compute conditional mutual information. Conditional on the history an inactive slot costs zero. An active slot costs at most one half, since $S(C|B R)>=0$ for a classical message and $S(C|B)<=1$. Summing proves the claim. Padding here is charged by information, not by the physical length of the padded protocol. For a general public seed take arbitrarily accurate finite approximations as in Section 2.

*Embedding.* Under $mu^(⊗ n)$ let $d$ be the expected error fraction. For a finite public seed, the mean path cost is at least $n j_mu(d)$. Indeed, embed coordinate $i$ into the preceding fixed schedule. Supply all other input pairs and their purifications as prior entanglement. Give the unused references $R_(<i)$ to Bob and $R_(>i)$ to Alice and never act on them. The output at $i$ has its original marginal law. On each Alice-to-Bob transmission the embedded information term is
$ frac(1,2) I(C:R_i | B R_(<i)). $
On transmissions to Alice the ordering reverses. The chain rule therefore sums these terms over $i$ to the original cost, as in [1, Lemma 4]. Mixing the embedded protocols with a shared uniform label gives a single protocol of error $d$ and average information cost. Such finite mixtures preserve information averages because both parties retain their labels. Different schedules may be placed in separate fixed slots with blank messages on other branches.

*Minimax.* For fixed $Pi$, $J_mu$ is continuous and concave in $mu$ by the entropy identity in Section 3, since after tracing out the reference the relevant marginals are affine. Let $c>sup_mu inf_(Pi " exact") J_mu(Pi)$, with exactness on all inputs. Open neighborhoods on which a chosen exact protocol costs below $c$ cover the simplex. Restrict to a finite subcover and apply convex-concave minimax to mixtures of those protocols and the input simplex. A mixture has worst cost below $c$. Mixing any prior with a fraction $lambda$ of the uniform law retains at least a $1-lambda$ fraction of every protocol's cost. Thus
$ Q_0=sup_(mu " full support") j_mu(0)=sup_mu j_mu(0). $
#pagebreak()
= From a known source to worst inputs

The function $j_mu(d)$ is finite, nonincreasing and convex in $d$ by finite mixing. It is right-continuous for $0<=d<1$ by convexity in the interior and Lemma 2 at zero. The embedding bound gives $rate(d)>=sup_mu j_mu(d)$ by first allowing a positive distortion slack and then removing it. At $d=1$ both sides vanish.

Fix $0<=d<1$, $r>sup_mu j_mu(d)$, and an accuracy parameter $0<xi<1-d$. For each $mu$ choose a protocol of average error at most $d$ and information cost strictly below $r$.

#stmt("Fixed-source simulation [1, Lemma 2]")[For a fixed finite protocol, fixed input state, and positive simulation error and rate slack, sufficiently large tensor powers can be simulated at a communication rate at most the information cost plus slack. The trace norm error is on the output together with the purifying reference.]

Apply this to the diagonal input of law $mu$. Measuring the reference in its label basis identifies the desired classical input experiment. The expected fraction of errors is a bounded test on the resulting joint output. Thus for some finite length $m$ we have a simulator costing at most $m r$ on every path, with expected error fraction below $d+xi/4$ under $mu^(⊗ m)$. Leave slack for rounding message sizes. The chosen length may depend on the prior.

For each fixed simulator its mean error fraction on an independent source is a polynomial in the input probabilities. The open sets on which these fractions are below $d+xi/2$ cover the simplex. Choose a finite subcover and let $M$ be its largest length. By compactness some $tau>0$ allows, for each estimated law, a choice of simulator whose good set contains the entire relative ball of total variation radius $2tau$ about that estimate.

For any fixed input strings, publicly sample $ceil(sqrt(n))$ positions without replacement. Exchange the corresponding letters, solve them exactly and choose the simulator from their empirical joint law. With probability $1-o(1)$ this law is within $tau$ of the empirical law of the remaining pairs, uniformly in the strings. This follows by the hypergeometric variance bound for each letter and the finite alphabet.

Randomly permute the rest and use the chosen simulator in disjoint blocks of its length. Solve the remainder directly. Conditional on the sample, each complete block differs in total variation from independent draws from the remaining empirical law by at most $binom(M,2)/(n-ceil(sqrt(n)))$, by coupling draws of positions with and without replacement. Only expectations are added. No independence of the blocks is needed. Hence eventually the worst expected error fraction is at most $d+xi$, and the worst cost is at most $n r+o(n)$. The schedule is public after the sample exchange. Taking a diagonal sequence in $xi$ and then the infimum in $r$ proves the formula for $rate(d)$.
#pagebreak()
= Guaranteed repair of sparse errors

#stmt("Lemma 3")[Suppose Alice holds a candidate vector. For $1<=k<=n/512$, every set of at most $k$ errors can be corrected exactly at worst cost
$ O_f(sqrt(n k) log^2 (2n/k)). $
The protocol never introduces an error, even outside the promise. It need not certify that the promise holds.]

*Isolating groups.* At a stage with upper bound $k$ set $s=floor(n/(256 k))$. We claim that $r=ceil(4log(e n/k))$ partitions into groups of size $s$, with a possibly smaller last group, suffice for the following property. For every set of $u$ marked positions with $k/2<u<=k$, in some partition at least half of them are alone in their group among the marked positions.

Take a uniform permutation and expose the slots of the marked positions in order. The conditional probability that the next slot belongs to an already occupied group is at most $u s/(n-u)<=1/128$. If fewer than half are alone, there must be at least $u/4$ such collisions. A group with $a>=2$ marks contributes $a-1>=a/2$. A union bound over collision times gives probability at most $2^u 128^(-u/4)<=2^(-3k/8)$. Raise to power $r$ for independent partitions and sum over at most $(e n/k)^k$ subsets, using the binomial expansion at $k/n$. The result is less than one. Fix a family in advance. No cost-efficient local construction is required.

*One group.* For size $h=1$ compute the answer directly. Otherwise let $j$ be the least nonnegative integer such that $theta=pi/(4j+2)<=arcsin(1/sqrt(h))$. Give each real position amplitude $sin theta$ and a dummy position the remaining norm. Mark an incorrect position by a sign, leaving the dummy unchanged. If exactly one is marked, the initial angle to the unmarked subspace is $theta$. A marking followed by reflection about the initial state adds $2theta$ in the two-dimensional search plane [4]. After $j$ iterations the angle is $pi/2$. Measure the position and always recompute its true answer, doing nothing for the dummy. Thus a unique error is repaired with certainty, and multiple errors cannot cause new ones.

Alice sends the coherent local index to Bob, who returns it with the indexed input letter. Alice marks the disagreement using her input and candidate and then undoes the lookup by reverse communication. The dummy has a reserved code. Each iteration costs $O_f(log(2h))$ qubits. The final recomputation also pays for communication with the same padding. With $j=O(sqrt(h))$ the group costs $O_f(sqrt(h) log(2h))$.

#pagebreak()
*Iteration.* Apply all the partitions of a stage successively. Positions isolated in a good partition for the initial error set will either have been corrected earlier or still be isolated. The number of errors after this stage is at most $floor(k/2)$. This is automatic if it was already at most that small. No party needs to know which partition worked.

The cost per stage is $O_f(r n log(2s)/sqrt(s))$, using $s>=n/(512k)$. Repeat with upper bounds $k_j=floor(k/2^j)$ until zero. For positive $k_j$ we have $k/2^(j+1)<=k_j<=k/2^j$, and $sum_(j>=0)2^(-j/2)(1+j)^2$ converges. This proves Lemma 3. #h(1fr) $square$

= Reliability and a weak converse

*Reliability above the threshold.* Fix $R>Q_0$, choose $Q_0<r<R$, and take $d>0$ small enough that $d<1/512$ and the repair rate from Lemma 3 for $floor(d n)$ is less than $(R-r)/2$ for large $n$. By Section 5 fix a finite block protocol of length $m$, worst cost at most $m r$ and worst expected error fraction at most $d/2$.

Use fresh independent resources for each of $M=floor(n/m)$ blocks and solve leftover positions directly. Conditional on any fixed input, the block error fractions are independent, bounded by one and have means at most $d/2$. Hoeffding's inequality bounds the probability of more than $floor(d n)$ errors by $exp(-M d^2/2)$. Apply Lemma 3 on every path. The cost is at most $n R$ eventually. Thus $R_e<=Q_0$, and $rate(0)<=R_v<=R_e$ completes Theorem 1.

*Weak converse.* For a protocol with worst block success $p>0$ and budget $q$, test $s=ceil(sqrt(n))$ independent uniform coordinates after the output is obtained. Bob sends those letters and Alice announces acceptance if all checks pass. The test costs $O_f(s)$ and accepts with probability at least $p$ on every input. The joint probability of acceptance and more than $k=floor(n^(3/4))$ errors is at most $exp(-s k/n)$. On acceptance perform Lemma 3 for this $k$, costing $o(n)$. The conditional block error is at most $exp(-s k/n)/p$.

Along a subsequence with $p$ bounded below, repeat on the same input until acceptance, with at most $n$ attempts. The maximum expected cost is at most $(q+o(n))/p$. The maximum error is bounded by $(1-p)^n+exp(-s k/n)/p=o(1)$. The embedding bound of Section 4 applies directly to expected cost. For every fixed full-support $mu$ it gives $q/n>=p j_mu(0)-o(1)$ by continuity. Taking the supremum after the limit gives $limsup p<=min(1,R/Q_0)$ for budget $floor(n R)$ when $Q_0>0$.
#pagebreak()
= The unresolved strong converse

Let $P_n(q)$ be the supremum of worst-input block success at budget $q$. Independent concatenation gives supermultiplicativity for $P_n(floor(n R))$ as a function of $n$. Guessing the entire output gives a positive exponential lower bound, so the limit
$ E(R)=lim_(n -> ∞) -frac(1,n) log P_n(floor(n R)) $
exists. The remaining question is whether $E(R)>0$ for every $R<Q_0$. Theorem 1 establishes $E(R)=0$ for $R>Q_0$.

#stmt("Proposition 4")[The infimum of rates with $E(R)=0$ equals the infimum of limiting upper rates along unbounded block lengths allowing a public accept flag, with minimum acceptance $2^(-o(n))$ and maximum conditional block error tending to zero. Every path, including rejection, is charged.]

For the forward implication let $p>=2^(-o(n))$ be an achieved minimum success, set $h=ln(1/p)+ln(n+1)$ and $d=sqrt(h/n)$. Use the test of Section 7 with $ceil(h/d)$ samples. On acceptance repair $floor(d n)$ errors. All extra costs are $o(n)$. Acceptance is at least $p$, and the probability of accepting a candidate outside the repair radius is at most $exp(-h)=p/(n+1)$. For the opposite implication fill in a default answer on rejection. The ordinary minimum success is at least the minimum acceptance times one minus the maximum conditional error. Existence of the exponent and arbitrarily small rate slack give the result. #h(1fr) $square$

The factor $1/p$ in the expected cost of retrying is the obstruction in this argument. Repetition on distinct inputs would identify a successful block without solving all the other blocks. The classical strong converse of Suruga [5] does not supply a quantum conditioning step. The related prior-free simulation problem is studied in [3]. Theorem 1 uses the fixed-source simulation from [1]. Section 12 uses the exponential estimate in [6].


#pagebreak()
== A stronger unrestricted success bound

Let $Q_0>0$, $rho=R/Q_0$, and $p=limsup_n P_n(floor(n R))$. The following refinement does not impose any degree condition. For every real $ell>=1$,
$ rho>=frac(1,2ell)(1-frac(1-2p,1+4(ell^2-1)p(1-p))). $
For $rho<=1/4$ it follows that $p<=(1-sqrt(1-16rho^2))/2=4rho^2+O(rho^4)$.

Take a subsequence realizing minimum successes $p_n->p>0$. Include the sampling test from Section 7 in a unitary $U$ with all classical inputs retained as controls. Call its input-independent initial work state $Gamma$ and the acceptance projector $P$ on Alice's test bit. At a given input the acceptance probability $a$ is at least $p_n$. Let $theta=arcsin sqrt(a)$. After $j$ iterations alternating $I-2P$ with $U(2 ket(Gamma)bra(Gamma)-I)U^*$ the acceptance probability is $sin^2((2j+1)theta)$ [4]. Its accepted component, when nonzero, has the original direction up to phase. In particular the conditional probability of exceeding the repair radius is still at most $exp(-s k/n)/p_n$ with $s,k$ from Section 7.

*Distributed reflection.* Supply $N-1$ extra copies of $Gamma$, where $N=n^4$. The target and the additional copies form $N$ bipartite registers. Prepare a uniform label on Alice's side. Perform a cyclic shift of the registers by this label on both sides. Alice sends the label and gets it back. Reflect the label about its uniform state and undo the shifts, again sending the label and getting it back. This costs at most $4 ceil(log N)$ qubits. The action is exact on $Gamma$. For a target orthogonal to $Gamma$, the shifted vectors are mutually orthogonal, so the projection onto the uniform label has norm $1/sqrt(N)$. The action differs from minus identity by at most $2/sqrt(N)$ on this subspace, also with an external reference. Use fresh copies each time. The state error within a trial with fixed $j$ is $O(j/sqrt(N))$ in trace distance at every original message slot.

*Information in both directions.* In a fixed quantum schedule each traversal costs at most $q+O_f(s)$ by dimension. For public trees use the records in Section 9.1. The terminal vectors at the end of each ideal forward traversal and start of each inverse traversal are in the span of the accepted and rejected parts of the ordinary terminal state, separately at each input. They have legal public records.
#pagebreak()
In reverse, a record bit is returned to its original sender. The earlier history is still copied on both sides and hence classical after tracing out the reverse sender. Given that history, the receiver has a basis copy of the current bit. Thus $S(C|B)<=0$ and $S(C|B R)>=-1$. Inactive slots cost zero. As in the forward direction, summing half the activity probabilities charges at most $q+O_f(s)$. The argument allows correlations with the retained work of previous trials.

At trace distance $delta$, the change in a conditional entropy with target $C$ is at most
$ 2delta log dim C+(1+delta)h_2(delta/(1+delta)). $
Indeed, mix the two states with the normalized opposite parts of their difference to obtain a common state. The increase over the mean conditional entropy under mixing is between zero and the entropy of the mixing label. Apply this to each conditional entropy of a bit. There are $O_j(q+s)$ bit slots in the padded schedule. Comparing to an ideal trial starting with the same prior history adds $o(n)$ to the trial cost. The shift labels cost only $O_j(log n)$. Thus the total is at most $(2j+1)q+o(n)$ in information.

Draw $j$ independently in each trial from a finite law $w$ with mean traversal count $ell_w=sum_j w_j (2j+1)$. The choice is shared and kept outside the reflected registers. Write
$ S_w(a)=sum_j w_j sin^2((2j+1)arcsin sqrt(a)), quad
 sigma=min_(p<=a<=1) S_w(a). $
If $sigma>0$, announce acceptance and retry up to $n$ times. Conditional on any preceding failures, the acceptance probability is at least $sigma-o(1)$ uniformly in the inputs. The probability of acceptance with excess errors is $o(1)$ per attempted trial. Sum over first acceptance and repair once by Lemma 3. The resulting error vanishes. Retaining branch labels on both sides in a padded schedule gives total information at most $(ell_w q+o(n))/(sigma-o(1))+o(n)$. Apply the embedding and continuity argument of Section 7 to obtain $rho>=sigma/ell_w$, trivially also true for $sigma=0$.

Finally take normalized truncations of $w_j=(1-z)z^j$ with $z=(ell-1)/(ell+1)$. Take the length limit first. The traversal means converge to $ell$ and the acceptance polynomials converge uniformly. Summing the cosine series gives
$ S_w(a)=frac(1,2)(1-frac(1-2a,1+4(ell^2-1)a(1-a))), $
increasing in $a$. This proves the displayed bound. For $0<p<=rho<=1/4$, set $ell=1/(2sqrt(p(1-p)))$. Using $x/(1+x^2)<=1/2$ at $x=1-2p$ gives $rho>=sqrt(p(1-p))/2$, as claimed.

#pagebreak()
= A converse for coherent protocols

We next prove an exponential converse for a class defined by how the observable counting correct answers depends on the inputs. It allows interaction, shared quantum memory and correlated errors.

Let $u=(u_1,...,u_n)$ be the string of input pairs. Keep the basis labels as immutable controls. Use a unitary implementation $U_u$ of the protocol on its work registers, including the readout dilation. Ancillas are allocated in advance, so the initial pure work vector $Gamma$ is independent of $u$. Sending a register changes its owner. All unitary extensions preserve the input controls. Let $K$ be the number of wrong answers. Define
$ W_u=frac(1,n) sum_(i=1)^n bold(1){z_i=f(u_i)}, quad T(u)=U_u^* W_u U_u. $
Here $W_u$ is diagonal on the answer register. Both operators are positive contractions. We say $T$ has degree at most $D$ if it is a sum of operator-valued functions each depending on at most $D$ pairs. The sets of pairs may overlap. The condition applies to the full operator, including its action outside the initial work state.

#stmt("Theorem 5")[
Fix $0<=R<Q_0$. There exist a full-support input law $mu$ and constants $c,C>0$ depending only on $f,R$ such that the following holds. Suppose a protocol of cost $q<=n R$ admits an implementation as above of degree at most $D>=1$, with $n/D>=C$. Use either a fixed quantum schedule or the coherent public history implementation described below. Then
$ Pr_(mu^(⊗ n),Pi)[K<=c n]<=exp(-c n/D). $
In particular, for any fixed degree bound this gives exponential decay of worst-input block success. There is no restriction on the number of messages.]

For example, each final correctness projector may, when pulled back through the circuit, involve gates controlled by only a bounded number of input pairs including the target pair. These sets may share common controls across all outputs, and the initial entanglement may be global. An initial unitary independent of the inputs can mix all work registers. No factorization of the optimal strategy or of its errors is required. Section 10 also gives a version allowing high degrees.

#pagebreak()
== Information cost of a changed initial state

Fix a full-support $mu$. Consider any vector function $v(u)$ satisfying $E_(mu^(⊗ n)) norm(v(u))^2=1$. Replace $Gamma$ by $v(u)$ in the input purification, retaining the original square roots of input probabilities. Call this normalized vector $Omega$. It need not be physically preparable for free. Let $Delta$ be the mean error fraction after applying $U_u$ to this state.

For a fixed quantum schedule, the sum of half conditional mutual informations along this trajectory is at most $q$ by the message dimensions. For a public tree use the following construction. Require that at the end the two copies of the public history agree and form a legal path, with all inactive slots zero. The weights used in Section 9.3 will preserve this requirement.

Use the two slots per depth of Section 4 after teleportation. At each slot the sender keeps a record bit and copies it by a controlled XOR into a fresh message bit. That bit itself becomes the receiver's record. Inactive bits are zero on ordinary inputs. All later local unitaries use these records and the public seed only as controls, also on the extended spaces. The two copies of the seed and all earlier records are therefore preserved. One can undo the later gates from any final state with legal histories. Just after the given transmission, the past records and the two copies of this slot's bit must still agree and be legal. The argument makes no assumption about unused private ancillas. The signal register itself serves as the receiver's record until the end. Tracing out the sender makes the past and current bit classical at the receiver. The cost is at most one half times the probability of activity. These probabilities are marginals of a single distribution over final paths. The sum is at most $q$.

Split the other references as in Section 4, writing the expansion at coordinate $i$ as
$ ket(Omega)=sum_(x,y) sqrt(mu(x,y)) ket(x y)_(R_i) ket(x)_(A_i) ket(y)_(B_i) ket(v^i_(x y)). $
Here $A_i,B_i$ are the immutable input labels. The other labels, references and work registers are included in the last vector. Denote the associated information terms summed over slots by $L_i$. The two chain rules still give $sum_i L_i<=q$, even for correlated input weights. The issue is how to start from these vectors.

#stmt("Lemma 6")[
Suppose each family $v^i_(x y)$ is within vector norm $u_i$ of a common unit vector $w_i$ for all $x,y$. Write $b=log(|X| thin |Y|)$ and $t=u/(1+u)$. Then
$ j_mu(Delta)<=q/n+frac(1,n)sum_i g(u_i), $
$ g(u)=2h_2(t)+2t b+(1-(1+u)^(-2))b. $]
#pagebreak()
== Exact preparation on an accepted branch

Fix a coordinate and abbreviate $u_i$ to $u$, $w_i$ to $w$. The same construction works when $w$ is prepared by local input-controlled isometries on independent shared entanglement. If $u=0$ simply use $w$. Otherwise let $r_(x y)=(v^i_(x y)-w)/u$, of norm at most one. Prepare the following normalized state, omitting the immutable labels. Both flags are ultimately held by Alice and $xi$ is a fixed unit vector.
$ frac(ket(0)_F ket(w)ket(0)_G + sqrt(u) ket(1)_F
 (ket(r_(x y))ket(0)_G+sqrt(1-norm(r_(x y))^2) ket(xi) ket(1)_G),sqrt(1+u)). $

Alice creates flag $F$ and a copy $D$ with branch probabilities $1-t,t$. She sends $D$ with a payload which is blank in branch zero. In branch one it contains her entire share of $w$ and a copy of $x$. Bob has the full pure work state and uses the labels to implement the required branch-one unitary. He returns Alice's part, the address and $D$, leaving no branch record on his side. Alice clears the address and copy. Padding with blank registers accommodates all dimensions.

In the first packet $D$ is classical after tracing out Alice, and independent of Bob's prior memory and the reference jointly. Only the branch-one payload contributes, at most $t b$. For the reply first evaluate the information of the payload alone. Tracing out $D$ makes $F$ classical, giving at most $t b$ again. The final chain-rule term for $D$ costs at most $h_2(t)/2$. Indeed $S(D|F)<=0$ since measuring $F$ reveals $D$, and $S(D)=h_2(t)$. The other conditional entropy is at least $-S(D)$.

Alice tests the two flags by projecting onto
$ (ket(0)_F+sqrt(u) ket(1)_F) ket(0)_G / sqrt(1+u). $
The resulting work vector before normalization is exactly $v^i_(x y)/(1+u)$. Thus the average acceptance is $a=(1+u)^(-2)$, and the normalized accepted state is precisely the required embedding of $Omega$. Announcing acceptance coherently with a retained copy costs at most $h_2(a)/2<=h_2(t)$, using two independent bits of bias $t$ to represent the probability $(1-t)^2$.

On acceptance run the trajectory, at conditional cost $L_i$. On rejection Bob sends $y$ directly at information cost at most $b$. The flags are retained on both sides, so costs average. Mixing the coordinates gives error at most $Delta$ and the claimed bound. Exact preparation avoids summing a continuity error over the rounds. #h(1fr) $square$
#pagebreak()
== Filtering the number of correct answers

Let $m>=1$ be an integer and set
$ Z_m=E norm(T(u)^m Gamma)^2 = E(1-K/n)^(2m), quad
 v(u)=T(u)^m Gamma / sqrt(Z_m). $
If $Z_m=0$ all answers are wrong almost surely. Otherwise the terminal vector is proportional to $W_u^m U_u Gamma$, preserving every legal public record. Put $L=1-K/n$ and tilt the ordinary probability law by $L^(2m)/Z_m$. With $E_m$ denoting tilted expectation, nonnegativity of relative entropy gives
$ Delta_m=E_m(1-L)<=-E_m ln L <= ln(1/Z_m)/(2m). $

On the Hilbert space of work-vector-valued functions with measure $mu^(⊗ n)$ let $E_i$ average the $i$th input pair. The projections commute. Write
$ v_S=product_(i in S)(I-E_i)product_(j in.not S) E_j v, quad V_i=norm((I-E_i)v)_2^2. $
An ordered product of functions has degree at most the sum of their degrees by taking unions of input sets. Noncommuting values cause no problem. Thus $v_S=0$ for $|S|>m D$, and orthogonality gives
$ sum_i V_i=sum_S |S| norm(v_S)_2^2 <=m D. $

In the coordinate embedding the vectors carry square roots of the remaining input probabilities and orthogonal labels. Hence the variance of $v^i_(x y)$ about its mean is $V_i$, and the mean has squared norm $1-V_i$. Normalize it to obtain $w_i$, using any unit vector if it vanishes. The maximum distance is at most $u_i=C_mu sqrt(V_i)$ with $C_mu=1+mu_"min"^(-1/2)$.

Choose $mu$ of full support so $j_mu(0)>R$. Choose $0<epsilon<1$ and $eta>0$ with $j_mu(epsilon)>R+2eta$ by right continuity. Put $G=2+3b$, bounding $g$. Choose $rho>0$ such that $g(u)<=eta$ on $[0,rho]$. Fix $0<lambda<1$ so $G C_mu^2 lambda/rho^2<=eta$. Whenever $sum_i V_i<=lambda n$, Lemma 6 gives $j_mu(Delta_m)<=R+2eta$, forcing $Delta_m>epsilon$.

Take $m=floor(lambda n/D)$ with $n/D>=2/lambda$. The variance bound applies, so $Z_m<exp(-2m epsilon)$. Setting $a=1-exp(-epsilon/2)$ gives
$ Pr[K<=a n]<=(1-a)^(-2m) Z_m <= exp(-m epsilon). $
This proves Theorem 5 with $C=2/lambda$ and $c=min{a,lambda epsilon/2}$. #h(1fr) $square$


*Exceptional outputs.* One may discard up to $epsilon n/2$ outputs before forming the average of the remaining correctness projectors. Use the same filter for that average. The actual mean error is bounded by the tilted retained error plus $epsilon/2$. Thus the retained error must exceed $epsilon/2$. Replacing $epsilon$ by $epsilon/2$ in the last moment estimate and halving the event radius suffices. This covers a bounded average of the individual degrees, by discarding the largest ones.
#pagebreak()
= Extensions and limits of the converse

*Weighted degree growth.* On the same function space put $N=sum_i (I-E_i)$ and let $cal(T)$ multiply a vector function pointwise by $T(u)$. For $s>0$ let
$ Lambda_s=ln max{1,norm(e^(s N) cal(T) e^(-s N))}. $
The initial constant vector is in the kernel of $N$. By Jensen's inequality for its spectral decomposition on $v$, and by submultiplicativity,
$ 2s sum_i V_i=2s angle.l v,N v angle.r <= ln norm(e^(s N) v)^2
<= 2m Lambda_s + ln(1/Z_m). $
With the constants of Section 9.3, take $m=floor(lambda n s/(Lambda_s+epsilon))$ when the quantity being rounded is at least two. If $Z_m>=exp(-2m epsilon)$ then $Delta_m<=epsilon$ and $sum_i V_i<=lambda n$, contradicting Lemma 6. Thus
$ Pr[K<=a n]<= exp(-lambda epsilon s n/(2(Lambda_s+epsilon))). $
For any fixed $s>0$, bounded $Lambda_s$ suffices for exponential decay. For example, if $T=sum_j T_j$ with each summand depending on $S_j$, it suffices that $sum_j e^(s|S_j|)sup_u norm(T_j(u))$ be bounded. The exponentials on the other coordinates cancel, and on $S_j$ the two norms are at most $e^(s|S_j|)$ and one.

*Arbitrary advice with few values.* The conclusion survives selecting among $2^(o(n))$ implementations with a common constant degree bound, even by a hypothetical selector knowing both inputs. The average probability of the low-error event is bounded by the sum over implementations. More generally suppose the final vector is a linear combination of $M$ such final vectors in common registers, with coefficients of absolute value at most one, possibly depending on the input. Applying the success projector and Cauchy–Schwarz costs at most a factor $M^2$ in the bound.

*Global controls on a few qubits.* Consider fixed schedules with arbitrary input-dependent gates on a total of $k$ specified work qubits, counting repeated uses. Assume that after replacing these gates by any fixed Pauli strings, every resulting protocol meets the degree hypothesis with the same bound. Expand each gate in the Pauli basis. The coefficients have squared moduli summing to one by normalized Hilbert–Schmidt orthogonality. The final expansion has at most $4^k$ terms and the same unit squared sum. The preceding argument now loses at most $4^k$. In particular $k=o(n)$ is harmless at fixed degree.

*Why the restriction matters.* For the constant zero function Alice can flip every output on odd input parity without communicating. The expected fraction correct itself then has degree $n$ under uniform binary inputs. Even the scalar expectation therefore precludes a uniform degree bound for this implementation. This example does not disprove the unrestricted strong converse.

#pagebreak()
== A limitation of direct projection

One could instead project onto complete success and pull that vector back through the unitary. If success has probability $p>0$, the resulting normalized input weights follow the original law conditioned on success. Denote their distribution by $nu$. Its marginals satisfy
$ sum_i D(nu_i || mu)<=D(nu || mu^(⊗ n))<=log(1/p), quad
 norm(v^i_(x y))^2=nu_i(x,y)/mu(x,y). $
Here $D$ is relative entropy in bits. Thus $p>=2^(-o(n))$ controls the vector norms at most coordinates. Lemma 6 also needs control of the directions.

Consider the constant zero function with independent uniform binary inputs. Alice prepares a qubit $F$ in zero. Bob sends his string to Alice and receives it back unchanged. Between the two transmissions Alice applies a phase to $F$ controlled by the inner product modulo two. She then applies a Hadamard and outputs the bit followed by zeros. This costs $2n$ qubits. Its success probability is $1/2$ at every input. Projection onto success followed by inverse evolution gives the flag
$ frac(ket(0)+(-1)^(sum_j x_j y_j) ket(1),sqrt(2)). $
The remaining workspace can be restored to its initial state. In every coordinate embedding, three of the vectors $v^i_(00),v^i_(01),v^i_(10)$ are identical, while $v^i_(11)$ is orthogonal to them. This follows term by term on the orthogonal labels of the other coordinates.

For any local isometries $A_x,B_y$ applied to an input-independent state $w$, let $w_(x y)=(A_x ⊗ B_y)w$. Then
$ norm(w_(11)-w_(01))=norm(w_(10)-w_(00)). $
The triangle inequality forces the maximum distance from the target family to be at least $sqrt(2)/4$. Thus the direct projection for this particular implementation can fail even the local-isometry version of Lemma 6 at every coordinate. The protocol spends far above the zero rate of its task. The example concerns a proposed proof technique.

A general proof along these lines could instead use any normalized initial vector with small mean output error, legal public records, and small local preparation errors at most coordinates. Finding such a vector for arbitrary low-rate protocols with subexponential success remains unresolved.

#pagebreak()
= Preserving the number of messages

A stronger form of Lemma 2 is useful for individual message budgets. Consider a fixed alternating schedule ending with a transmission to Alice. Write $J_i$ for the cost of slot $i$ at any prior. Using the same $t$ as in Lemma 2, one can leave the number of messages unchanged, increasing no earlier cost and replacing the last two costs by at most
$ (1-t)J_(r-1)+t b, quad (1-t)J_r+t b+frac(1,2) h_2(t), $
where $b=log(|X| thin |Y|)$. With one transmission only the second formula is needed. The widths can grow. A final transmission away from Alice can be dropped if it does not affect her readout.

*Last exchange.* Use the corrected vectors of Section 3, with the normal vectors taken just before Alice's final local decoding. An isometric dilation of her decoder leaves Bob's cross operator unchanged. Run the prefix up to the penultimate transmission. In branch zero of the two-packet construction of Section 9.2 execute the ordinary last exchange. In branch one Alice transfers her work and a copy of $x$ to Bob. For fixed labels the joint work state at that point is a known pure vector. Bob can map it to the required $chi_y$ by a controlled unitary, returning Alice's part and the address with the flag copy. He retains the same physical output workspace in both branches and no extra branch record. Padding all other fields with blanks is allowed. Alice clears the auxiliary labels. The cross-operator cancellation is unchanged. The information calculation in Section 9.2 now has the normal costs $J_(r-1),J_r$ in branch zero, giving the bounds.

*One transmission.* Postpone Alice's initial local processing until after receipt. It commutes with Bob's operations and is an isometry on the conditioning system. The pre-decoding vectors now depend only on $y$. For every pair of distinct function columns choose a distinguishing row to obtain the cross bound of Section 3. A single completion works for all rows. Bob sends two copies of the branch bit in his only packet. In branch zero he sends the usual message. In branch one he sends his entire original share of the prior entanglement and locally prepares $chi_y$, sending Alice's part as well. The original entangled state is then entirely on Alice's side and contributes a scalar one to the partial trace. For the cost, remove one copy of the flag by the chain rule. The other copy is classical and independent of the receiver and reference jointly. The last copy costs at most $h_2(t)/2$ as before.

The same reasoning works on a specified support, using only pairs distinguished by a row allowed for both columns. All bounds hold simultaneously over priors.

#pagebreak()
= Separate communication budgets

Give the two directions separate worst-path budgets. Write $J_mu^A,J_mu^B$ for the sums of information terms sent by Alice and Bob. Define
$ cal(D)_mu=overline({(a,b)>=0: exists Pi " exact on the full domain", quad
 J_mu^A(Pi)<=a, quad J_mu^B(Pi)<=b}), $
$ cal(D)=inter.big_mu cal(D)_mu. $

#stmt("Theorem 7")[
The region of rate pairs allowing vanishing worst-input expected error fraction on public trees is $cal(D)$. It also equals the closure of the rate pairs allowing exponentially small block error with a fixed schedule. For every $(a,b) in cal(D)$ and $eta>0$, the pair $(a+eta,b+eta)$ is attainable using a constant number of messages independent of $n$.]

*Necessity.* For a full-support prior, split the embedding of Section 4 by direction. Both bounds hold for the same mixture of coordinates. Vanishing average error implies vanishing worst error on the single copy. Lemma 2 adds vanishing information in both directions. This proves membership in $cal(D)_mu$. Mixing an arbitrary law with a small uniform component and using concavity of each directional cost gives the claim for every prior.

*Fixed-source coding.* Choose an exact protocol for a fixed prior $mu$ with both directional costs below $a+eta/8,b+eta/8$ respectively. By [6, Theorem 4 and the construction on pp. 9–10], on every sufficiently large length $m$ each ideal transmission can be simulated on its independent source at a rate arbitrarily close from above to half its conditional mutual information, with exponentially small error. Use fresh entanglement per slot. Keep all the original work registers and the input reference in the comparison. Contractivity and a telescoping sum over finitely many slots bound the final trace distance by an exponential. Reserve slack for integer widths. Measuring the reference and output gives average block error at most $2^(-c_mu m)$ at directional rates below $a+eta/4,b+eta/4$. The constant $c_mu>0$ may depend on the choice of protocol and prior.

*Avoiding the boundary.* In each block of $L$ actual positions insert $ceil(beta L)$ public dummy pairs of nearly equal frequencies, for a small constant $0<beta<1$. Include their full communication costs and discard their answers. For large $L$, every augmented empirical law belongs to the compact set
$ K={tau: tau(u)>=beta/(4|X| thin |Y|) " for every pair " u}. $

#pagebreak()
== Uniform reliability and a fixed schedule

For each $mu in K$, use the simulator above. The sets $D(tau || mu)<c_mu/2$ cover $K$. Take a finite subcover. The probability of a type $tau$ of length $m$ under $mu^(⊗ m)$ is at least
$ (m+1)^(-|X| thin |Y|) 2^(-m D(tau || mu)). $
For example, under $tau^(⊗ m)$ the prescribed counts are a mode, and the likelihood ratio is constant on the type. Uniformly permuting an augmented block makes its conditional distribution uniform on its type class. In the corresponding open set its error is therefore at most $(m+1)^(|X| thin |Y|) 2^(-m c_mu/2)$.

Publicly sample a small constant fraction $alpha$ of the real inputs, exchange their letters and solve them exactly. Split the remaining positions by a uniform permutation into $k$ equal blocks, solving fewer than $k$ leftovers directly. Insert the same number of dummies in each block. The empirical sample law with the known dummy proportions estimates every augmented block law. For any fixed precision the failure probability is exponentially small by the sampling-without-replacement bound applied to each letter of each subsample, with $k$ fixed. Choose a single simulator from the sample using a Lebesgue number of the cover. Except on the preceding failure event all blocks belong to its good set. The final permutations within blocks are fresh and independent of the simulator choice.

Pad the finite list of schedules to $S$ stages each consisting of an Alice slot followed by a Bob slot, allowing empty slots. Run stage $i$ of block $j$ at time $i+j-1$. In one time step a given stage index appears at most once. Concatenate the Alice messages at that time into one packet and then the Bob messages into one packet. Their widths can be fixed at $ceil(m(a+eta/4))$ and $ceil(m(b+eta/4))$ throughout. The sample specifies how to parse them.

There are $k+S-1$ times. Apart from samples and leftovers, the first directional rate is bounded by
$ (1+(S-1)/k)(1+beta)(a+eta/4)+o(1) $
and similarly for the second. First take $alpha,beta$ small, then the finite cover, then $k$ sufficiently large. The sample costs fit within the slack. Each $m$ is linear in $n$, so the union bound preserves exponential reliability. #h(1fr) $square$

#pagebreak()
== Consequences for message counts

For a public tree with just a total budget, the same finite cover can use exact protocols with total information cost strictly below any $R>Q_0$. Their schedules may differ. The paid sample determines the schedule, so a single augmented block suffices. This proves exponential reliability with a number of messages bounded independently of block length. The simpler proof of Theorem 1 uses only fixed-source simulation at fixed accuracy.

For $r$ prescribed alternating slots ending at Alice, take the analogue of $cal(D)$ with one information bound per slot, using exactly this schedule. Membership is necessary for vanishing distortion on fixed quantum slots by the embedding and Section 11. With strictly positive slack per slot, one additional initial message of arbitrarily small positive rate suffices for exponential reliability. Indeed, the first receiver sends the sample letters to the first sender. The first sender chooses the simulator and returns the other sample letters together with the first simulated packet. The latter can be stored until the receiver knows which decoder to use. All resources can be allocated for every choice in the finite list. There is no need for the staggered schedule. This does not settle the same question without the extra initial message.

*Scope.* The exact information endpoint, the distortion formula and the achievability statements concern unrestricted finite-dimensional entanglement and worst-path billing. The constant in the message bound can depend on the rate slack. The exponential converse requires a degree or operator-growth hypothesis. The unrestricted fixed-positive-error threshold remains open.
#pagebreak()
= A class attaining the unrestricted vanishing-error rate

We now give one structural condition under which the exponential converse holds and the rate $Q_0$ can be approached for every finite total function. The condition concerns a sequence of implementations.

#stmt("Approximation condition")[
For each $0<delta<1$ there is a finite $D_delta$ such that for all $n$ there is a family of terminal positive contractions $B_u$ satisfying three requirements.
+ $B_u$ commutes with $W_u$ and preserves the subspace of legal public records.
+ $norm(B_u-W_u)<=delta$ in operator norm on the entire work space, uniformly over inputs.
+ $U_u^* B_u U_u$ has input degree at most $D_delta$.
]

#stmt("Theorem 8")[
For any $R<Q_0$ there are a full-support $mu$ and $a>0$ depending on $f,R$ such that every sequence satisfying this condition at eventual cost at most $n R$ obeys $Pr_(mu^(⊗ n),Pi_n)[K<=a n]<=exp(-c n)$ eventually, for some $c>0$. Conversely for every $R>Q_0$ there is a sequence satisfying the condition with eventual cost at most $n R$ and worst-input block error at most $exp(-n^(1-o(1)))$.]

Consequently the infimum rate within this class of sequences is $Q_0$ for every fixed block error in $(0,1)$. The exponent depends on the degree bound at one accuracy. It is uniform for a common bound. Taking a new unrestricted supremum over profiles at each individual length would lose that assertion.

*Converse.* Take $epsilon,lambda$ from Section 9.3, put $delta=epsilon/8$, $D=max(1,D_delta)$ and $m=floor(lambda n/D)$. Filter with $B_u$ in place of $W_u$, with squared normalization $Z_m$. The same variance estimate and Lemma 6 imply tilted mean error greater than $epsilon$ if $Z_m>0$. The tilted expectation of $1-B_u$ thus exceeds $epsilon-delta$, giving $Z_m<exp(-2m(epsilon-delta))$. The joint spectrum on the event $K<=n epsilon/8$ has $B_u>=1-epsilon/4$. Therefore
$ Pr[K<=n epsilon/8]<=exp(-2m[epsilon-delta+ln(1-epsilon/4)]). $
The bracket is positive since $-ln(1-epsilon/4)<=epsilon/3$. The zero normalization case gives probability zero directly.
#pagebreak()
== A hierarchy of bounded changes

Choose $Q_0<r<R$. Pick $d_j=d_1 2^(1-j)$ with $d_1<1/512$ so small that
$ sum_(j>=1) C_f sqrt(d_j) log^2(2/d_j)<(R-r)/2. $
Take $C_f$ large enough to cover Lemma 3, allowing for rounding. Start with a fixed block length $m_0$ with worst cost at most $r m_0$ and worst expected error fraction at most $d_1/4$, by Theorem 1.

For level $j$ choose $m_j$ a sufficiently large multiple of $m_(j-1)$. Run independent level $j-1$ protocols and repair the combined candidate with radius $k=floor(d_j m_j)$. Cap the number of actual changes at $k$. On promised inputs each change removes one mistake, so the cap does not affect success there. Alice can ignore excess changes while continuing to execute the prescribed schedule. Bob need not learn whether the cap was reached.

For fixed inputs the subblock error fractions are independent and have means at most $d_j/4$. Hoeffding's inequality bounds failure by
$ exp(-m_j d_j^2/(2m_(j-1))). $
Choose $m_j$ so this is at most $d_(j+1)/4$. This implies the inductive mean bound. The cumulative rate stays below $(R+r)/2$.

Take increasing thresholds $N_j$. For $N_j<=n<N_(j+1)$, use independent blocks of level $j-1$ with a directly solved remainder of fewer than $m_(j-1)$ positions, then apply a final capped repair on all $n$ positions with radius $floor(n d_j)$. For each fixed $j$, choose $N_j$ large enough that the remainder fits in the slack and that for every $n>=N_j$ the failure bound satisfies
$ exp(-floor(n/m_(j-1))d_j^2/2)<=exp(-n^(1-1/(j+1))). $
All constants in this choice were fixed before taking the threshold. The level tends to infinity with $n$. Solve a finite initial segment directly.

The construction uses fresh resources for separate blocks. In the analysis of a public tree dedicate separate padded slots to each subblock, charging only active transmissions. Earlier termination in one block need not rearrange the unitary implementation of another.

#pagebreak()
== Checking the approximation on the full space

Keep the initial classical candidate registers and use them only as controls. For each level retain a new update register on Alice's side. Its entire computational basis is interpreted as lists of at most $k$ edits, including blank slots. Invalid addresses mean no action. On the ordinary computation Alice can store all proposals privately, recording at most $k$ effective changes in the list. Later stages only read completed lists. The final measurement is a deterministic projective readout of the original candidate and the lists. This implementation avoids assumptions about the contents of any unused output ancilla.

Fix $h$ and consider lengths at final level greater than $h$. Define $B_u$ by scoring the candidate at level $h$ from these same retained registers, including the directly computed tail. Both scores are diagonal in the same basis and preserve every public record. Even on arbitrary private basis contents the number of changes after level $h$ is at most $n sum_(j>h)d_j$. Thus the norm difference is at most the tail sum. Undoing later stages leaves the earlier score unchanged, since they only use its registers as controls. Up to level $h$, disjoint blocks of size $m_h$ evolve separately and the direct tail is computed one letter at a time. The pulled-back score therefore has degree at most $m_h$. Take $h$ so the tail sum is below $delta$. The finitely many shorter lengths are covered by enlarging $D_delta$ and using $B_u=W_u$. This proves Theorem 8. #h(1fr) $square$

== Positive distortion

Fix $0<d<1$. Within the same class the threshold for the event $K<=d n$ is $rate(d)$ with exponential bounds on both sides. For $R<rate(d)$ choose a full-support $mu$ and $e>d$ with $j_mu(e)>R$. Indeed first take $d<e<e'<1$ and a prior $nu$ with $j_nu(e')>R$ by right continuity. Mix in a small uniform fraction $t$ with $e/(1-t)<=e'$. Concavity gives $j_mu(e)>=(1-t)j_nu(e')$. Now take $2delta<e-d$ and repeat Section 9.3 for the approximant with these new constants. Jensen's inequality gives $ln Z_m/(2m)<=E_m ln B<=ln E_m B<ln(1-e+delta)$ in the joint spectrum. Hence
$ Pr[K<=d n]<=((1-e+delta)/(1-d-delta))^(2m). $
For $R>rate(d)$ use continuity of the finite convex distortion curve in the interior. A fixed block at rate below $R$ has worst expected distortion strictly below $d$. Independent repetition and direct solution of leftovers give exponential reliability by Hoeffding, with degree bounded by the fixed block length.

#pagebreak()
= Related work and open questions

The passage from single-copy information to communication in this paper uses the fixed-input-state simulation and the embedding of [1]. The compression theorem in [3] concerns simulation of a given interactive protocol on classical inputs. Here the protocol can depend on the source at the design stage. We take a finite collection and pay for the choice on worst inputs. Section 12 uses the stronger fixed-source reliability guarantee of [6] for a separate purpose, to control the number of messages and the two budgets.

Suruga's results on quantum simultaneous messages and one-way communication [2] ask about two-way extensions. The classical zero-error information characterization [7] and subsequent exponential converse [5] motivate the distinction between reliable computation and the decay of success below its threshold. The present arguments do not require a classical transcript representation of general quantum operations.

*Remaining question.* At a fixed gap below $Q_0$, can a protocol with subexponential success always be replaced by one admitting the approximation in Section 13 at the single accuracy used in its converse? An alternative is to find a low-error trajectory with small preparation costs as in Lemma 6. The direct full-success projection can fail that test. Either route would require more than a bound on the scalar probability of success.

#block[#text(size:13pt,weight:"bold")[References]]
#set text(size:9.6pt)
[1] D. Touchette. #link("https://arxiv.org/abs/1404.3733")[Quantum Information Complexity and Amortized Communication.] arXiv:1404.3733, Lemmas 2 and 4.

[2] D. Suruga. #link("https://arxiv.org/abs/2609.14658")[Exact Asymptotic Rates and an Exponential Strong Converse for Quantum SMP and One-Way Communication.] arXiv:2609.14658, open problems.

[3] L. Desruisseaux, S. Ducharme, G. Padda and D. Touchette. #link("https://arxiv.org/abs/2606.24746")[Asymptotic Compression of Interactive Quantum Communication using Type-Constrained de Finetti Reduction.] arXiv:2606.24746.

[4] G. Brassard, P. Høyer, M. Mosca and A. Tapp. #link("https://arxiv.org/abs/quant-ph/0005055")[Quantum Amplitude Amplification and Estimation.] arXiv:quant-ph/0005055.

[5] D. Suruga. #link("https://arxiv.org/abs/2611.01339")[The Exact Communication Threshold for Parallel Repetition.] arXiv:2611.01339.

[6] M. Berta, M. Christandl and D. Touchette. #link("https://arxiv.org/abs/1409.4338")[Smooth Entropy Bounds on One-Shot Quantum State Redistribution.] arXiv:1409.4338, Theorem 4.

[7] D. Suruga. #link("https://arxiv.org/abs/2608.04141")[Zero-error information equals amortized communication complexity.] arXiv:2608.04141.
