#set document(title:"Strong converses for quantum replies after classical interaction")
#set page(paper:"a4",margin:(x:24mm,y:24mm),numbering:"1",header:context if counter(page).get().first()>1 {set text(size:9pt,fill:rgb("#235962"));smallcaps[Interactive quantum communication];h(1fr);[Strong converses];line(length:100%,stroke:0.4pt)})
#set text(size:11.2pt,lang:"en")
#set par(justify:true,leading:0.7em)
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

#set math.equation(numbering:"(1)")
#let IC=math.op("IC")
#let tv=math.op("TV")
#let T=math.cal("T")
#let XX=math.bold("X")
#let DD=math.bold("D")
#let NN=math.cal("N")
#let cc=math.cal("C")
#let supps=math.cal("S")
#let piop=math.op("id")
#align(center)[
#text(size:19pt,weight:"bold")[Strong converses for quantum replies#linebreak()after classical interaction]
#v(4pt)
#text(size:10pt)[Research draft · 28 December 2026]
]
#block(inset:(x:5mm))[
*Abstract.* We bound block success for a finite total function after an arbitrary classical conversation and a joint entanglement-assisted quantum reply. Under independent inputs the converse rate is at least half the classical zero-error internal information complexity. We give a correction for correlated inputs, which vanishes when the answer identifies the posterior law of the row given the column. The proof tests one reply on several sampled rows, charges for the entire answer table and transfers this cost to a one-copy protocol. A separate result covers fully interactive quantum continuations subject to a norm bound on the observable counting correct answers.
]
= Setting and main result
Alice holds a row $x in X$, Bob a column $y in Y$, and only Alice outputs $f(x,y) in Z$. The alphabets are nonempty and finite. For $n$ copies let $K$ count incorrect coordinates. Logs are binary except that Sections 7–13 use relative entropy in nats. For a full-support law $mu$ define
$ I_mu^0(f)=inf_Pi [I(X;T|Y)+I(Y;T|X)]. $
The infimum ranges over finite classical protocols exact on every pair. The transcript $T$ includes public coins. Private coins are allowed. The same letters denote alphabets and random variables when unambiguous.

The prefix is an arbitrary classical tree using local inputs, public history and classical coins. Speaker, widths and termination are determined by public history and the public seed. Fixing the coins gives a rectangle at each leaf $t$ of length $ell_t$ bits. Bob then sends $b_t$ qubits from arbitrary input-independent finite prior entanglement. The resource can depend on the leaf. Local preprocessing can be deferred. The hypothesis excludes an input-dependent quantum resource left by the prefix unless it can be generated in this manner. Dense coding is allowed. On every path $ell_t+2b_t <= 2 n R$.

#stmt[Theorem 1][Let $D=g(Y)$ satisfy $X perp Y$ conditionally on $D$, and put $Z=f(X,Y)$. If
$ 2R < I_mu^0(f) - H_mu(D| X,Z), $
there are $a,c,gamma>0$ such that for all large $n$ the probability under $mu^n$ of $K<=a n$ is at most $2^(-c n)$. The conclusion even allows a fixed schedule at each leaf with up to $gamma n$ additional qubits sent by Alice and at most $b_t$ total qubits sent by Bob.]

One may choose $g(y)=mu_(X|Y=y)$, the coarsest deterministic label with the required independence. For independent inputs the label is constant. Section 15 gives a cubic lower bound on the exponent in terms of the rate gap. The correction also vanishes whenever $g(y)$ is recoverable from $x,f(x,y)$. The bound on average implies the same upper bound on the minimum whole-block success over inputs. It leaves unrestricted coherent interaction open.
#pagebreak()
= A classical simulation lemma
We give the part of Suruga's construction [1, §5] that we need. Write $P$ for the distribution of the two strings and a deterministic transcript $T$ under $mu^n$. Let $Q$ be any law supported on this graph. For a uniform index $i$ let
$ V=(i,X_(<i),Y_(>i),T), quad q=cal("L")_Q (X_i,Y_i,V). $
There is a classical protocol with input law $mu$ producing a public record $V$, of joint law $S$, such that
$ D_2(q parallel S) <= D_2(Q parallel P)/n. $ <sim>
If $D_2(Q parallel P)=o(n)$, the information of the protocol is at most
$ (I_Q(X^n;T|Y^n)+I_Q(Y^n;T|X^n))/n + o(1). $ <info>
Here $D_2$ denotes ordinary relative entropy in bits. The estimates are uniform in the alphabet of the record.

*Construction.* Publicly sample $i$ and the prefix $X_(<i)$ according to $Q$. Alice samples and sends $Y_(>i)$ according to $Q(Y_(>i)|X_(<=i))$. Generate the transcript one bit at a time from the $Q$-conditional distribution given the speaker's current letter, the common prefix and suffix, and all earlier bits. Use arbitrary valid transitions off support. Fresh independent coins suffice.

*Likelihoods.* Write $S_i,q_i$ for the two laws at fixed $i$. Evaluate them on the projections of a point $(x^n,y^n,t)$ of positive $Q$-mass. The context sampling factors in $product_i S_i$ telescope to $product_(i<n) Q(x_(<=i),y_(>i))$. For each $i<n$, the Alice bits of simulation $i$ and the Bob bits of simulation $i+1$, in transcript order, generate the conditional probability of $t$ given that context. The two unpaired endpoint factors equal one because the full speaker input fixes each bit. Thus
$ product_i S_i=P(x^n,y^n,t) product_(i<n) Q(x_(<=i),y_(>i),t). $
Dividing $product_i q_i$ by this last product of context and transcript probabilities gives a probability law on the support, possibly with additional mass off that support. Indeed sample $q_n$ first and then $y_i$ in decreasing order from $Q(y_i|x_(<=i),y_(>i),t)$. Taking log ratios and expectations proves @sim by nonnegativity of relative entropy.

*Information.* We have $n H_q(X_i|Y_i)<= E_Q[-log mu^n(X^n|Y^n)]$ by cross entropy. Also $n H_q(X_i|Y_i,V)>= H_Q(X^n|Y^n,T)$ by the forward chain rule. Subtract and use the conditional divergence bound $D_2(Q parallel P)$. Interchange the roles and reverse the order to bound the other term. By @sim and Pinsker the distance of $S$ and $q$ in total variation is $o(1)$. Conditional entropy of a fixed finite alphabet is uniformly continuous in this distance, independently of the conditioning alphabet. This follows by splitting off the common mass and charging the binary entropy of that split. This proves @info. For a deterministic transcript, each bit contributes to at most one of the two information terms, so their sum is at most the expected length.
#pagebreak()
= Repeated tests on one reply
It suffices first to exclude success $p=2^(-o(n))$ on any subsequence, with no return traffic and no errors allowed on the success event. Fix classical coins so that success does not decrease. In this section lower-case $x,y$ can denote whole strings. After deferring Alice's operations, her state at a leaf $t$ is $rho_(t y)$, independent of $x$, and her decoding POVM on row $x$ has effects $E_(t,x,z)$. For a state $sigma_t$ independent of $y$ we have
$ rho_(t y) ≼ 2^(2 b_t) sigma_t. $ <dom>
Indeed if the received register has dimension $d$, pinching in its computational basis dominates the original state after multiplication by $d$, by Cauchy–Schwarz. Each diagonal block is dominated by the sum of all blocks, Alice's fixed prior marginal $tau_t$. Thus $sigma_t=I_d/d ⊗ tau_t$ works. The proof only needs @dom and the indicated dependence of the states and measurements.

*Sampling within a stratum.* Let $P$ now include the record $t$ and the label string $DD=g^n(Y^n)$. Conditional on $t,DD$ the two strings are independent, by the hypothesis on $g$ and the rectangle property. Define
$ B=floor(-log P(DD|t,X^n)). $
There are $O_mu(n+1)$ possible strata, since a positive joint atom has mass at least $mu_"min"^n$. Draw $(t,DD,B)$ with its true marginal. Given these values draw the column string $Y^n$ according to $P(Y^n|t,DD)$ and independently draw $k$ row strings $X_j$ from $P(X^n|t,DD,B)$. Write $XX=(X_1,...,X_k)$ and denote the law by $P_*$, dropping $B$ when it can be recovered. Every single row paired with the column, record and label has marginal $P$.

*Instrument.* For a chosen row use the effects themselves as Kraus operators, with a failure operator $(I-sum_z E_(t,x,z)^2)^(1/2)$. Apply these instruments successively to the same reply. Let $W$ mean that all $k$ outputs are correct, $w=Pr(W)$. Fix $t,DD,B,y$, abbreviate the correct effect by $E_x$, and let $H=E[E_x]$ where the expectation is over a row. Independence of the rows, convexity of squared Hilbert–Schmidt norm and Jensen in the spectral measure of $H$ give
$ E norm(E_(X_k) dots E_(X_1) rho_(t y)^(1/2))_2^2
 >= norm(H^k rho_(t y)^(1/2))_2^2
 >= (Tr rho_(t y) H)^(2 k). $
Averaging yields $w>= p^(2 k)$. The instruments may fail, and successive effects need not commute. The procedure is an experiment for the proof. It never provides more than one copy of the reply.

Choose integers $k$ tending to infinity so slowly that
$ k^2 (1+log(1/p)) + k log(n+1)=o(n). $
Let $Q$ be the input and record law conditional on $W$. Write $u=log(1/w)$. Then $D_2(Q parallel P_*)<=u$ and $k u=o(n)$.
#pagebreak()
= Charging for the label and all test answers
Let $overline(P)$ use the same sampling as $P_*$ without stratification. On the support of $P_*$ its likelihood ratio to $overline(P)$, in that order, is $P(B|t,DD)^(1-k)$. Conditional cross entropy of $B$ under $Q$ is at most $log |cal("B")|+u$, for stratum alphabet $cal("B")$. Hence
$ D_2(Q parallel overline(P)) <= u+(k-1)(log |cal("B")|+u)=o(n). $ <dp>
Write $Q_j$ for the marginal on row $j$, column, record and label. Its divergence from $P$ is $o(n)$ uniformly in $j$. All sampled rows have conditional label surprisals within one bit of each other. By replacing cross entropies with entropies at cost at most $D_2(Q_j parallel P)$, we obtain
$ H_Q(DD|t,X_j)<= H_Q(DD|t,X_1)+1+o(n). $ <bin>
The first row has a special role in the next estimate. Stratifying before testing makes @bin valid even though conditioning on success may destroy permutation symmetry.

Let $A_(j i)=f(X_(j i),Y_i)$ and let $A_1$ denote the first row of this table. Use the guessing kernel
$ r(d|x,z)=product_i mu(D=d_i|X=x_i,Z=z_i) $
for strings. Since the one-coordinate log loss is bounded on the true support and the sum of the one-coordinate divergences is $o(n)$ by @dp,
$ E_Q[-log r(DD|X_1,A_1)]=n H_mu(D|X,Z)+o(n). $ <loss>

Run the same instruments on $sigma_t$. Write $L(a|t,x_1,...,x_k)$ for the resulting subprobability of an answer table without failure. Use the first answer alone to guess $d$ via $r$ and denote the subprobability of this guess by $L_1(d|t,x_1)$. As later instruments have total mass at most one, $L^d(a)=L(a) r(d|x_1,a_1)/L_1(d|t,x_1)$ is a subprobability on tables. Only positive denominators on the successful support are needed.

Fix $C=(t,DD,XX)$. Write $P_0(a|C)$ for the pretest law of the true table and $w_C$ for the conditional probability of success. Group the possible columns by their true table. Dominating each measurement probability by @dom gives
$ Q(a|C) <= (2^(2 b_t) P_0(a|C) L^d(a) L_1(d|t,x_1))/(w_C r(d|x_1,a_1)). $
Take logs and average. The entropy of $Q(A|C)$ on the left cancels against the cross entropy for $L^d$ up to a nonnegative divergence. The remaining two cross entropies are at least their respective conditional entropies. Since $E_Q log(1/w_C)<= u$, @loss gives
$ H_Q(A|t,DD,XX)+H_Q(DD|t,X_1)
 <= 2 E_Q b_t+n H_mu(D|X,Z)+o(n). $ <cost>
Keeping $P_0$ in the likelihood bound is essential. Domination of the output distribution alone gives no entropy upper bound of this form.
#pagebreak()
= Sharing the set of rows that actually occurred
Let $T=(t,DD)$ be the virtual transcript, with its final field sent by Bob. Choose a uniform $J in [k]$ and a uniform $i in [n]$, independently of the experiment. Under $Q$ define
$ X'=X_(J i), quad Y'=Y_i, quad V=(J,i,T,X_(J,<i),Y_(>i)),
  quad S_i={X_(1 i),...,X_(k i)}. $
Let $q$ be the law of $X',Y',V,S_i$. Write $r=|X|$ and $d=D_2(Q parallel overline(P))/n$. We will simulate $S_i$ by a message from Alice. It always contains her letter and has at most $2^r$ possible values. The fact that its information cost per tested row is small needs proof, since conditioning on success may couple all the rows.

*Alice's information.* For fixed $i$, expand and then enlarge the conditioning in the subtracted terms. This gives
$ & sum_j I_Q(X_(j i);S_i|Y_(>=i),T,X_(j,<i)) \
  & quad <= sum_j E_Q[-log P(X_(j i)|T,X_(j,<i))] - H_Q(XX_i|XX_(<i),Y^n,T) + r . $
Indeed the positive entropies are at most the displayed cross entropies. For the negative ones, condition on the complete row past, all columns, $T$ and $S_i$, then lower bound the sum of individual entropies by the joint entropy. Dropping $S_i$ costs at most $r$ bits. The product transition in the cross entropies uses the unstratified one-row law. Summing over $i$, the difference between cross entropy and entropy is the conditional divergence of $XX$ given $Y^n,T$ against $overline(P)$. Thus
$ I_q(X';S_i|Y',V) <= (r+d)/k. $ <share>

*What Alice does not know.* Given $T$, the rows and column are independent under $overline(P)$. Consequently
$ sum_i I_Q(Y_i;XX|T,Y_(>i))=I_Q(Y^n;XX|T)<=n d. $ <extra>
For fixed $i,j$ the row prefix through position $i$ and $S_i$ are functions of $XX$. The chain rule in @extra therefore gives $I_q(Y';S_i|X',V)<=d$.

*The reply.* Let $G$ list $f(x,Y')$ for all $x in S_i$ in canonical order, padding absent entries by blanks. Conditioning on the whole row array lowers its entropy by at most $d$ on average. Indeed $G$ is a function of $Y'$ and the known set, so use @extra again, this time keeping $S_i$ and the selected row prefix in the conditioning. The table and rows determine all entries of $G$. The reverse chain rule gives
$ H_q(G|X',V,S_i)
 <= 1/n sum_i H_Q(A_(⋅,i)|XX,T,Y_(>i))+d
 <= 1/n H_Q(A|XX,T)+d. $ <tuple>
The last inequality uses that all later table columns are functions of $XX,Y_(>i)$. The set need never be estimated by a cutoff on rare letters.
#pagebreak()
= Completion and examples
Publicly choose $j$ and apply Section 2 to $Q_j$ and the virtual transcript $T$. The resulting law of $X',Y',V$ is at divergence at most $d$ from the target, in the direction of @sim. Alice samples a set according to $q(S_i|X',V)$ and sends it. On a null context use the singleton containing her letter. Denote the distribution after this message by $tilde(q)$. The chain rule and Section 5 give
$ D_2(q parallel tilde(q))<=d+I_q(Y';S_i|X',V)<=2d. $ <transfer>
Bob sends the tuple $G$ for the received set and his actual column. Alice reads her entry. This is exact on every input, even on histories that had zero mass in the experiment.

*Information accounting.* The simulated prefix and the set together cost
$ I_(tilde(q))(X';V,S_i|Y',J)+I_(tilde(q))(Y';V|X',J). $
The public $J$ is independent of the simulated inputs. We keep it in the conditioning when switching laws. Alice uses fresh coins given her letter and $V$, so the set contributes in one direction. By @transfer, replace these two terms by the corresponding $q$ terms up to $o(1)$, using only conditional entropies of the original letters. By @share the set adds at most $(r+d)/k$ in $q$. Apply the information estimate of Section 2 to each row. Each original bit costs at most one bit in the sum of the two directions. The virtual label is determined by the column. Hence this combined cost is at most
$ (E_Q ell_t)/n+1/(n k) sum_j H_Q(DD|t,X_j)+o(1). $
The tuple costs at most @tuple up to $o(1)$ by conditional entropy continuity on its fixed alphabet. Applying @bin and @cost yields $E_Q(ell_t+2b_t)/n+H_mu(D|X,Z)+o(1)$. This contradicts Theorem 1's hypothesis and proves a uniform whole-block exponent $c_0>0$. Section 15 gives a finite bound.

*Slack.* Teleport Alice's extra $h$ qubits with publicly guessed correction bits. At fixed guesses Bob can prepare all his outgoing registers together. Alice then processes them in order. Summing the unnormalized branches with all guesses correct retains $4^(-h)$ times the original success. Also Alice can guess uniformly in the Hamming ball about her output. For $|Z|>=2$ choose $0<a<1/2$ and $gamma>0$ with $2 gamma+h_2(a)+a log(|Z|-1)<c_0$. The difference is a valid exponent. For a singleton alphabet the rate hypothesis is empty.

*Example.* For a simple bipartite graph of maximum degree two, Bob holds an edge and Alice selects an endpoint. Under independent uniform inputs, every exact classical leaf has posterior support of size at most two. One row admits at most two edges, and both rows admit at most one. Prior and posterior independence identify internal information with the drop in joint entropy. Thus $I_mu^0=log |E(G)|$, attained by sending the edge. Dense coding matches the converse. In particular the six-cycle threshold in the stated class is $log(6)/2$ qubits per copy.
#pagebreak()
= A second converse for interactive quantum continuations
We now allow fully quantum continuations. For each leaf the continuation starts from fresh prior entanglement. Its cost $q_t$ in qubits satisfies $ell_t/2+q_t<=n R$ on every path. Messages may depend coherently on the local input and there is no uniform bound on their number. This part uses quantum relative entropy $D$ in nats and information costs in bits.

Use safe copies of classical inputs, purify the input distribution in a reference, retain local environments, and use finite isometric schedules. For each message $C$ let $B$ be the receiver's full memory before receipt. Define
$ J_mu(Pi)=1/2 sum I(C:"ref"|B), quad
 j_mu(e)=inf_(Pi:Pr_mu["error"]<=e) J_mu(Pi). $
The threshold here is $Q_0=inf_(Pi " exact") max_mu J_mu(Pi)$. We give the one-copy facts needed below so that this converse does not depend on a coding theorem.

Use a full unitary implementation $U_u$ on the work registers for fixed input strings $u=(x,y)$. Let $W_u$ count the fraction correct on the output register. Set $T_u=U_u^dagger W_u U_u$. On each leaf rectangle use
$ norm(T)_pi=inf sum_l |c_l|, quad T_u=sum_l c_l A_l(x) ⊗ B_l(y), $
where both factors are contractions for every local input. The partition is at the start of the continuation. The equality is on the full work space, including initially blank registers. The norm can depend on the chosen implementation.

#stmt[Theorem 2][Fix $R<Q_0$. There is a fixed full-support $mu$ and constants $a,c,s_0>0$ such that, if every leaf has $norm(T)_pi<= M$ with $M>=1$ and $s=n/(1+ln M)>=s_0$, then
$ Pr_(mu^n)[K<=a n]<=exp(-c s). $
The bound is uniform in the prefix, leaf count and finite work dimensions. In particular bounded $M$ suffices for an exponential converse.]

*Schedules.* Fixed message schedules are allowed. For an adaptive public tree, first teleport qubits and transmit classical bits. Store two matching copies of each public bit, one on each side, as permanent controls, padding each depth with one slot in each direction. Public randomness in the continuation is held in matching seed registers. Use unitaries including the initially blank targets and preserve earlier controls even on unused histories. The norm hypothesis is imposed on this implementation. In the actual final state, histories match, follow legal paths and have zero inactive bits. Any power of $W_u$ preserves this support. Undoing later gates keeps the matching prefix after each transmission. This fact is needed because reversing from a reweighted final state may change blank registers at the start.

The following sections establish the proof. An empty classical prefix is allowed. Theorem 2 imposes no conditional independence on the hard law.
#pagebreak()
= Exact preparation and the zero-error endpoint
Write $b=log(|X||Y|)$. Suppose the parties hold a known pure state $w_(x y)$ conditional on their classical inputs. It may have been produced by interaction. Suppose unit target vectors $xi_(x y)$ on the same work space satisfy $norm(xi_(x y)-w_(x y))<=v$ on the required pairs. Blank ancillary spaces may be appended. For $v>0$ let $r=(xi-w)/v$ and $t=v/(1+v)$.

#stmt[Preparation lemma][There is a branch of probability $(1+v)^(-2)$ on every required pair that leaves exactly $xi_(x y)$ without additional input-dependent garbage. Including the announcement and a fallback in which Bob sends $y$, the added information is at most
$ g(v)=2h_2(t)+2 t b+(1-(1+v)^(-2)) b. $
Only information is bounded. The physical messages may be large.]

Alice creates matching flags $F,D$ in the superposition with weights $1-t,t$. She sends $D$ and, only on flag one, all her work and a copy of $x$. Bob now knows the full pure state in that branch and has both address controls. With a unitary controlled on $x,y$ he can replace it by
$ r ket(0)_G + sqrt(1-norm(r)^2) xi_0 ket(1)_G $
for a fixed blank unit vector $xi_0$. Bob returns the Alice work, address, $G$ and $D$, using identical wire layouts and blank padding on both branches. No additional copy of the flag is kept at Bob. Alice erases the address and duplicate flag. The two terms at $G=0$ have amplitudes $w/sqrt(1+v)$ and $sqrt(v) r/sqrt(1+v)$. Projection on $G=0$ and $(ket(0)+sqrt(v) ket(1))/sqrt(1+v)$ on $F$ gives $xi/(1+v)$. Alice keeps and sends the acceptance bit. On rejection Bob sends his input.

*Accounting.* In the first packet the flag is classical after tracing out Alice and independent of Bob's prior memory jointly with the reference. The payload costs at most $t b$. For the reply, first count its payload, tracing out $D$ so that $F$ is classical, again costing at most $t b$. The final flag term costs at most $h_2(t)/2$, since $S(D|F)<=0$ by measuring $F$, and $S(D)=h_2(t)$. Announcing the decision costs at most $h_2((1-t)^2)/2<=h_2(t)$. Matching decision flags make later costs average. This proves the lemma, including $v=0$ by taking the target directly.

*Endpoint.* If the worst error is $epsilon<1$, purify the terminal readout and normalize its projection on the correct answer for each input. Its distance to the actual pure state is at most $sqrt(2 epsilon)$. The lemma gives an exact protocol at vanishing extra information, uniformly over priors. For full-support $mu$, average error $e$ implies worst error at most $e/mu_"min"$, so $j_mu(0)=lim_(e ↓ 0) j_mu(e)$.
#pagebreak()
= Reweighting each continuation
For a fixed protocol, purity writes each conditional mutual information as the sum of two conditional entropies of the message, conditioned respectively on the receiver and the sender's remaining registers. Their states after tracing out the reference are affine in the input law. Thus $J$ is nonnegative, continuous and concave in that law. Finite public mixtures of exact protocols give convex combinations of costs by keeping matching flags and padding. Consequently $Q_0=sup_(mu " full") j_mu(0)$. To see this, if every prior admits an exact protocol with cost below a given level, compactness gives a finite such cover. Finite minimax with a mixed protocol and a concave payoff gives one mixture below the level uniformly. Equivalently, discretize the finite list's costs uniformly, apply finite matrix minimax and use concavity at the barycenter. Mixing any prior with a small uniform component loses at most the corresponding factor by nonnegativity.

Choose full-support $mu$ with $j_mu(0)>R$. If Theorem 2 fails, take a sequence with $s -> infinity$, $a_n ->0$ and $p=Pr[K<= n a_n]=exp(-o(s))$ by diagonalization. Fix prefix coins and let $P$ be the resulting joint input and transcript law. Choose integers $m -> infinity$ with $m=o(s)$ and $ln(1/p)=o(m)$. Start each continuation with unit work vector $Gamma_t$. Define
$ Z_t=E_(P|t) norm(T_u^m Gamma_t)^2, quad
 Z=sum_t P(t) Z_t >= p(1-a_n)^(2m). $
Under the actual output distribution reweight by $(1-K/n)^(2m)/Z$. Let $Q$ be the resulting law of inputs and prefix. Then
$ D(Q parallel P)<=ln(1/Z)=o(m), quad
 sum_t Q(t)ln(1/Z_t)<=ln(1/Z). $
The new expected error fraction is at most $ln(1/Z)/(2m)=o(1)$, by nonnegative relative entropy and $1-l<=-ln l$ for scores $l>0$.

*Two comparisons.* At a leaf of positive new probability use the input purification
$ ket(omega)=sum_(x,y) sqrt(P(x,y|t)) ket(x y)_(R^n) ket(x)_(X^n) ket(y)_(Y^n), $
and append the work vectors $v_u=T_u^m Gamma_t/sqrt(Z_t)$ coherently to the corresponding summands, obtaining a unit vector $Omega$. Write $A=X^n A'$ and $B=Y^n B'$. There is a label-preserving channel $NN_B:Y^n -> B$ with
$ D_B=D(Omega_(R^n B) parallel (piop ⊗ NN_B)(omega_(R^n Y^n)))
 <= 2m ln M+ln(1/Z_t). $ <comp>
Arbitrarily small slack suffices. Alice has the analogous bound. Here $R_i$ holds copies $hat(X)_i,hat(Y)_i$. These are coherent references. Tracing out Alice leaves off-diagonal terms in $hat(Y)_i Y_i$.
#pagebreak()
= Ordered relative entropy and local preparation
*Proof of @comp.* Multiply the product expansions in their actual order. The normalized vector has an expansion in products of local contractions on $Gamma_t$ with coefficient sum $S<=M^m/sqrt(Z_t)$ in absolute value, up to arbitrarily small slack. Apply each product coherently to $omega ⊗ Gamma_t$, incorporating coefficient phases, obtaining vectors $psi_l$. For weights $w_l=|c_l|/S$ of the new expansion, Cauchy–Schwarz gives
$ ket(Omega) bra(Omega) ≼ S^2 sum_l w_l ket(psi_l) bra(psi_l). $
Tracing out Alice can only increase the right side if her local contractions are first removed. This follows by testing against any positive operator on the retained systems. Bob uses his marginal of $Gamma_t$ as an ancilla and completes his controlled contraction with a failure Kraus operator, also controlled on the unchanged label. The mixture with weights $w_l$ is a channel of the required form. Operator monotonicity of the logarithm gives @comp. In particular $E_(Q(t))[D_A+D_B]=o(n)$.

*Chain and context.* Fix a leaf. In Bob's comparison take the difference of relative entropies on $R_(<=i) B$ and $R_(<i) B$. Alice uses $R_(>=i) A$ and $R_(>i) A$. Define $H_i=(X_(<i),Y_(>i))$. In both Bob marginals the registers $hat(X)_(<i),Y_(>i)$ are classical, since the matching $X_(<i),hat(Y)_(>i)$ have been traced out. The roles are exchanged for Alice. This holds also for the label-preserving comparison channels. In each difference the scalar divergence of the two context laws cancels. If the conditional differences at $v=(i,H_i,t)$ are $b_v,a_v$, respectively, summing the original differences telescopes, giving
$ E_(Q,i)[a_v+b_v] <= E_(Q(t))[D_A+D_B]/n=o(1). $ <inc>
The two terms at the same $i$ use the same context. The contexts for successive $i$ need not coincide. No measurement of the whole reference is made.

*Filtering.* Conditional on $v$ the original local law is proportional to $mu(x,y) alpha(x) beta(y)$. Indeed fixing $H_i$ leaves two separate sets of completions in the leaf rectangle. On the current reference apply the diagonal success filter $F|x y angle.r=sqrt(mu_"min"/mu(x,y)) |x y angle.r$, completing it to an instrument. Its true success probability is at least $1/kappa$. Given success the Bob comparison splits as $tau_(hat(X)_i) ⊗ sigma_L$ with $L=hat(Y)_i R_(<i) B$ and $tau$ proportional to $alpha$. To see this, condition on the unchanged context before the comparison channel. The filter cancels the current factor of $mu$ in squared amplitudes. Summing over Alice's traced-out inputs now leaves the $x$ factor independent of the remaining systems. Alice has the symmetric splitting. The filtered true states on both sides are reductions of the same conditional pure state.
#pagebreak()
= Local alignment and the information budget
Apply data processing first to the instrument, then discard the current reference within each flag and lastly discard the flag. The total loss is $b_v$, since forgetting the reference and flag restores the smaller marginal. The within-success loss is therefore at most $kappa b_v$. In the subtracted relative entropy keep $hat(Y)_i$ as well, which can only increase the term subtracted. By the comparison splitting, for the normalized success marginal $rho$ this gives
$ D(rho parallel rho_(hat(X)_i) ⊗ rho_L)<= kappa b_v. $ <dec>
Let $q_v$ be the current input law under $Q$ given $v$, and $r$ its filtered version. Denote the unit conditional work vectors by $xi_(x y)$, including all remaining inputs and references. Put $R_(<i)$ with Bob and $R_(>i)$ with Alice. Fill in null letters arbitrarily. Measuring the current reference in @dec yields $D(r parallel r_X r_Y)<=kappa b_v$.

*Coherent alignment.* The block at $x$ has purification $sum_y sqrt(r(y|x)) ket(y y) xi_(x y)$, where the two labels are $hat(Y)_i,Y_i$. A common purification of $rho_L$ can be written $sum_y sqrt(r_Y(y)) ket(y y) w_y$. By Uhlmann's theorem in each $x$ block and the root fidelity bound $-2 ln F<=D$, Alice has unitaries $U_x$ such that
$ sum_x r_X(x) sum_y norm(sqrt(r(y|x)) xi_(x y)-sqrt(r_Y(y)) U_x w_y)^2 <= kappa b_v. $
These unitaries act on the purifying work and never read $y$. Replacing the second amplitude by the first costs a factor at most four in squared distance by the reverse triangle inequality. Alice's comparison gives Bob unitaries $V_y$ and vectors $w'_x$ with the analogous bound $4 kappa a_v$.

Replace $r$ by $r_X r_Y$ in these two squared errors at additive cost at most $4 sqrt(kappa b_v/2)$ each. Call the resulting errors $e_A,e_B$. Take an independent anchor $x_0,y_0$ from the product. From $xi_(x_0 y_0)$ apply $V_y V_(y_0)^dagger$ and then $U_x U_(x_0)^dagger$. Each move is bounded by the two endpoint errors against its common vector. By Cauchy–Schwarz the mean squared error is at most $8(e_A+e_B)$. Fix an anchor no worse than this average, restore $r$ by Pinsker, then $q_v$ using $q_v<=kappa r$. By @inc the resulting locally generated vectors $w_(x y)^v$ satisfy
$ E_(Q,i) sum_(x,y) q_v(x,y) norm(xi_(x y)-w_(x y)^v)^2=o(1). $ <align>
The order of the references also splits the forward information. Expand $I(C:R^n|B)$ in increasing order for Alice's messages and in decreasing order for Bob's. Both parties have a copy of the context. If $L_v$ is the cost from the conditional initial vectors with current law $q_v$, then $E_(Q,i)L_v <= E_(Q(t)) q_t/n$. In a fixed schedule this follows from message dimensions. In the padded tree the next bit is classical after tracing out the sender, inactive bits are fixed and each active bit costs at most half a bit. Matched histories from Section 7 give the path bound.
#pagebreak()
= Returning to the true one-copy input
Apply Section 2 to the deterministic prefix with the tilted law $Q$. Its simulated joint distribution $S$ is within $o(1)$ of the target law $q$ of the current input and $v$. Implement each classical transition coherently by creating
$ sum_m sqrt(p(m|x,h)) ket(m)_"kept" ket(m)_"sent" $
for a message from Alice at history $h$, and symmetrically for Bob. Keep matched public coins and all message labels. Each message costs half its classical internal information contribution. Indeed after tracing out the sender, the sender's reference input is classical, and given it and the history the message is independent of the remaining reference and receiver. Thus the conditional entropy given receiver and reference is $H(M|X,h)$ averaged over histories. Given the receiver alone it is $H(M|Y,h)$, again averaged. The total prefix cost is at most $E_Q ell_t/(2n)+o(1)$.

*Truncation.* Write $s_v$ for the current pair law given $v$ in the simulation. Discard contexts of total $S$-mass $o(1)$ so that on the rest, for some $tau -> 0$,
$ S(v)<=(1+tau)q(v), quad norm(s_v-q_v)_1<=tau, quad
 sum_(x,y) q_v(x,y) norm(xi_(x y)-w_(x y)^v)^2<=tau. $
Indeed the mean positive mass deficit divided by $S(v)$ is the total variation distance. The mean conditional one-norm distance is at most four times that distance. The last quantity is bounded by four with vanishing mean by @align. Apply Markov's inequality with a common slowly vanishing cutoff.

Discarded contexts use direct transmission of $y$. Else each party flags marginal probabilities below $tau^(1/4)$, again using direct transmission on a flag. Both the flag information and the fallback cost tend to zero. The posterior is proportional to $mu(x,y) u(x) w(y)$ for nonnegative functions $u,w$. Normalizing them separately shows $s_v(x,y)>=kappa^(-3) s_(v,X)(x) s_(v,Y)(y)$, where $kappa=mu_"max"/mu_"min"$. On retained pairs $G_v$ we get $s_v(x,y)>= kappa^(-3) sqrt(tau)$. Hence uniformly $s_v(x,y)<=(1+o(1)) q_v(x,y)$ and the vector errors tend to zero. Generate the local approximant and use Section 8 with a common error bound. On acceptance it gives exactly the conditional vector with no extraneous private records.

*Arbitrary round count.* The continuation cost $J_v(nu)$ starting from these fixed pure vectors is nonnegative and concave in the current law, by the same pure-state identity as in Section 9. Therefore
$ s_v(G_v) J_v(s_v( ⋅ |G_v)) <= (1+o(1)) J_v(q_v)=(1+o(1)) L_v $
by decomposing $q_v$ as a mixture, with a zero left side for an empty retained set. This argument avoids one continuity error per message. Since the context masses obey the same domination, the complete protocol costs at most $E_Q(ell_t/2+q_t)/n+o(1)<=R+o(1)$. Its error is at most $1+o(1)$ times the tilted error fraction. This contradicts Section 8 and proves Theorem 2. #h(1fr) $square$
#pagebreak()
= Allowing coherent preprocessing
#stmt[Corollary 3][Fix the rate in Theorem 2. At each leaf, before the norm-bounded continuation, the parties may additionally interact coherently in a fixed schedule of up to $gamma n$ qubits for some $gamma>0$. The constants, including $gamma$, can be taken independently of $M$. The norm refers only to the continuation.]

To see this, it suffices to prove a stronger version. Replace $Gamma_t$ at the start of the continuation by any pointwise unit family
$ Gamma_(t,u)=sum_l d_l (A_l(x) ⊗ B_l(y)) Gamma_t, quad sum_l |d_l|<=exp(eta n) $
for contractions with common input and output spaces and a sufficiently small fixed positive $eta$ depending on the rate gap. In a contradiction to the existence of constants, choose $eta<=1/j$, $s>=j$, $a_n<=1/j$ and exponent coefficient at most $1/j$ at stage $j$. Thus the new logarithmic cost is $o(n)$. Section 9 reweights the actual output starting from this family. The expansion in Section 10 has coefficient sum at most $exp(eta n)M^m/sqrt(Z_t)$. Consequently @comp increases by only $2 eta n$ on each side. @inc still tends to zero. Section 12 prepares the initial vectors of the continuation directly, without replaying the preprocessing. All other estimates are unchanged. This proves existence of a fixed tolerance $eta>0$ for all sufficiently large $s$.

A transmission of a register of dimension $d$ can be written, between its old and new bipartite layouts, as a sum of $d$ products. One factor contracts with a basis bra and the other appends its corresponding ket. Each is a contraction. Multiplying in transmission order, including the intervening local isometries, gives coefficient sum at most $2^h$ for $h$ qubits. Hence one can take $gamma=eta/ln 2$. This argument charges preprocessing once even when the continuation is raised to a high power.

*Approximations.* Theorem 2 also gives an exponential converse for any fixed uniform approximation profile. Suppose that at each fixed accuracy $delta>0$ every leaf has a positive contraction $C$ commuting with $W$, preserving legal final histories, with $norm(C-W)<=delta$ on the full space and $norm(U^dagger C U)_pi<=M_delta<infinity$. On a putative subsequence with near-perfect answers of probability $p=exp(-o(n))$, let $delta$ decrease so slowly that $(1+ln(1/p))(1+ln^+ M_delta)=o(n)$. Use $C$ for the reweighting. The lower bound for $Z$ becomes $p(1-a_n-delta)^(2m)$. The error fraction is bounded by $ln(1/Z)/(2m)+delta$. These estimates give the same contradiction. The constants in this variant can depend on the whole profile.
#pagebreak()
= Scope and obstructions
*Correlated example.* Let Bob hold an edge of the disjoint union of the complete bipartite graphs with side sizes $(2,4)$ and $(4,2)$. Alice selects a side and receives its endpoint as output. Choose the component $D$ uniformly and then an edge uniformly. Independently given $D$, select the larger side with probability $alpha$. The answer reveals $D$. Each exact classical leaf determines $D$ as well, by rectangularity. Within a component the input players are independent both before and after conditioning on the transcript. Thus the internal information equals
$ H(D|X)+H(X,Y|D)-H(X,Y|T,D). $
A leaf retaining only the larger side admits at most two edges. A leaf retaining only the smaller side admits at most four. With both sides retained at most one edge is possible, leaving at most one bit of row uncertainty. Averaging gives $H(X,Y|T,D)<=2-alpha$. Theorem 1 gives an exponential converse below $(2h_2(alpha)+1+alpha)/2$, equal to $log(2+sqrt(2))$ at $alpha=2-sqrt(2)$. This calculation uses no spectral completion.

*Two limitations.* When $Y$ is a fair bit and the tested rows are independent copies of $Y$ flipped with probability $1/4$, a second row reveals $h_2(3/8)-h_2(1/4)>0$ bits beyond the first. This explains why the conditional independence in Section 5 needs a separate argument for correlated laws.

Nor does low rate imply a bounded norm. For the binary task $f(x,y)=y$, Bob can send the first $r=floor(n/3)$ column bits by dense coding. Alice repeats the mod-two inner product of the two prefixes as every output bit. Fix the column suffix to zero. The scalar score has correlation at least $1/6$ with the order-$2^r$ Hadamard sign matrix under uniform prefixes. Indeed the variable coefficient of that sign is $(1-2|y|/n)/2>=1/6$. Each product contraction, even evaluated on shared entanglement, has correlation at most $2^(-r/2)$ by the operator norm of that matrix and Cauchy–Schwarz. An approximation within $1/12$ thus has norm at least $2^(r/2)/12$. The example concerns the method, and gives no counterexample to the unrestricted conjecture.

*A check on reference coherence.* In Section 10, interpreting the entire reference as a classical record would change the conclusion. Take uniform bits $x,y$ and work vectors $(ket(00)+(-1)^(x y) ket(11))/sqrt(2)$. Given $x$, the unconditional work marginal of Bob is maximally mixed. But the joint system of Bob and the column reference retains off-diagonal terms. Let $P_(+),P_(-)$ project onto $(ket(00) ± ket(11))/sqrt(2)$ on the paired column labels. The two conditional states at Bob are
$ rho_0=P_(+) ⊗ I/2, quad rho_1=(P_(+) ⊗ ket(0)bra(0)+P_(-) ⊗ ket(1)bra(1))/2. $
Each entropy is one bit, and the average has nonzero eigenvalues $1/2,1/4,1/4$. The divergence from the best independent comparison is therefore half a bit per side. The average state is feasible by appending a fair bit and dephasing the column label only when that bit is one. The comparison sees the phase in this example.
#pagebreak()
= A finite bound for Theorem 1
Here all divergences are in bits. Put $r=|X|$, $s=|Y|$, $m=(|Z|+1)^r$, $L=log(1/mu_"min")$ and $B_n=1+floor(n L)$. For an integer $k>=1$ and $t>=0$ define
$ C_j=2/(ln 2) sqrt((ln j)^2+2ln j+2), quad A=L+sqrt(2)(2C_r+2C_s+C_m), $
$ Phi_k(t)=5t+(r+t)/k+A sqrt(t ln 2). $
#stmt[Proposition 4][Let $Delta=I_mu^0(f)-H_mu(D|X,Z)-2R$. If $t_0>0$ satisfies $Phi_k(t_0)+1/n<Delta$, then for $h$ extra reverse qubits and any integer radius $l in [0,n]$,
$ Pr[K<= l] <= 2^(1+2h) V_l B_n^((k-1)/(3k-1)) 2^(-n t_0/(3k-1)), $ <finite>
where $V_l=sum_(j=0)^l binom(n,j) (|Z|-1)^j$. For fixed alphabets and prior, the certified exponent before the reverse and Hamming-ball costs is $Omega(Delta^3)$ as $Delta$ tends to zero.]

*Stratum cutoff.* First take $h=l=0$ and let $p>0$ be a lower bound on success after fixing the coins. In Section 3 ignore strata with $P(B|t,DD)<p/(2B_n)$ by requiring their complement in $W$. They account for at most $p/2$ of one-test success. Applying Jensen to the correct original probability times the retained indicator gives $w>=(p/2)^(2k)$. Now on the conditioned support the log likelihood ratio of $P_*$ to $overline(P)$ is at most $(k-1)log(2 B_n/p)$. Thus @dp and $u$ are both bounded by $n t$ for
$ t=((3 k-1) log(2/p)+(k-1) log B_n)/n. $ <price>

*Continuity estimate.* A divergence at most $t$ gives Euclidean distance at most $z$ between the vectors of square roots, by Jensen applied to the affinity. Thus total variation is at most $z$, and the change in the square root of any event probability is at most $z$. For a $j$-valued letter $U$ and arbitrary finite $V$, the change of $H(U|V)$ is at most $C_j z$. Indeed extend the conditional entropy homogeneously to probabilities of total mass at most one. Its gradient in the square roots $a_(u v)$ has entries $-2 a_(u v) log p(u|v)$. Under any distribution on $j$ points, $Pr[-ln p(U)>s]<=min(1,j exp(-s))$. Integration gives second moment at most $(ln j)^2+2ln j+2$. Integrate the gradient on the line segment in the unit ball, using continuity at zero.
#pagebreak()
= Collecting the losses
*From tests to a one-copy protocol.* Use $t$ from @price. In Sections 5 and 6 we now have $d<=t$. All costs below are in bits per copy beyond the communication budget $2R$ and the label correction $H_mu(D|X,Z)$.

- Section 2 charges at most $2t$ for the two directed input divergences, conditionally on $J$ and then averaged. The passage from the target to the simulated law uses @transfer once for each of four conditional entropies. This costs at most $(2C_r+2C_s)sqrt(2t ln 2)$.
- Alice's set costs at most $(r+t)/k$ by @share. No information charge is needed for sending an actual answer on a missed row, because every set sent contains the selected row.
- Replacing any selected row by the first in @bin costs at most $1/n+t$, by conditional cross entropy and the common stratum.
- The table and first label in @cost cost an additional $u/n<=t$. In @loss the change of the bounded mean log loss costs at most $L sqrt(t ln 2)$.
- Revealing the other row strings in @tuple costs at most $t$. Transferring the conditional entropy of the tuple costs at most $C_m sqrt(2t ln 2)$.

Consequently $Delta<=Phi_k(t)+1/n$. Under the hypotheses, monotonicity forces $t>t_0$. Solving @price for $p$, then applying Section 6 to the reverse messages and the Hamming ball, proves @finite.

*Explicit choice.* For $0<Delta<=1$ take
$ k=ceil(4r/Delta), quad t_0=min(Delta/24,Delta^2/(16A^2 ln 2)). $
Then $r/k<=Delta/4$, $5t_0+t_0/k<=Delta/4$ and $A sqrt(t_0 ln 2)<=Delta/4$. Thus $n>4/Delta$ suffices for the parameter test. The polynomial prefactor in @finite does not change the limiting exponent at fixed gap. The displayed choice gives $t_0/(3k-1)=Omega(Delta^3)$ for fixed alphabets and prior. #h(1fr) $square$

*References and dependencies.* Section 2 uses [1]. The conditional relative entropy approach and the projective norm argument are motivated by [2] and [3]. We use the information convention of [4]. See [5] for the one-way and simultaneous-message settings. No channel coding theorem is used here.

#set text(size:9.6pt)
[1] D. Suruga. #link("https://arxiv.org/abs/2611.01339")[The Exact Communication Threshold for Parallel Repetition.] §5.

[2] R. Jain. #link("https://arxiv.org/abs/2610.21410")[Parallel Repetition for Entangled Games via Conditional Relative Entropy.] §§3–4.

[3] S. Beigi and M. Tomamichel. #link("https://arxiv.org/abs/2609.11771")[Strong Converses for Quantum Channel Capacities from Blowing-Up Lemmata.]

[4] D. Touchette. #link("https://arxiv.org/abs/1404.3733")[Quantum Information Complexity and Amortized Communication.]

[5] D. Suruga. #link("https://arxiv.org/abs/2609.14658")[Exact Asymptotic Rates and an Exponential Strong Converse for Quantum SMP and One-Way Communication.]
