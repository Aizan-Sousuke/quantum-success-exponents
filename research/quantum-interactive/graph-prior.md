# Choosing a joint input law for the 64-edge graph

This supplement applies Theorem E of the [preprint](../../Paper.pdf), Section 7, to the same connected graph with a different prior. The bound improves from 2.176299 to 2.192754 qubits per coordinate, rounded to six decimals. Both are lower bounds on the threshold for exponential decay.

## Optimizing over a fixed support

Fix the allowed input pairs $S$ and compute the positive local constants $c_{xy}$ from its incidence graph as in Theorem E. Hold these constants fixed. Write $w_{xy}=c_{xy}^{-1/4}$ on $S$ and zero elsewhere. For the functional

$$
B_S(P)=H_P(X,Y)-3I_P(X;Y)-\mathbb E_P\log_2 c_{XY},
$$

the supremum over distributions with support exactly $S$ equals

$$
\log_2\max_{a\in\Delta(X)}\sum_y\left(\sum_x a_x^{3/4}w_{xy}\right)^4.
$$

To see this, introduce probability vectors $a,b$ and form $v_{xy}=a_x^{3/4}b_y^{3/4}w_{xy}$. For strictly positive $a,b$ the entropy identity is

$$
4H(P)+4\mathbb E_P\log_2 v_{XY}
=B_S(P)-3D(P_X\Vert a)-3D(P_Y\Vert b).
$$

Maximizing first over $a,b$ recovers the original functional. Maximizing first over $P$ gives $4\log_2\sum_{xy}v_{xy}$ by subtracting four times the relative entropy to the normalized weights. Both operations are suprema. For fixed $a$, put $s_y=\sum_x a_x^{3/4}w_{xy}$. By Hölder's inequality the maximum of $\sum_y b_y^{3/4}s_y$ is $(\sum_y s_y^4)^{1/4}$, attained at $b_y\propto s_y^4$. Continuity allows boundary points in this last maximization. A change in the incidence graph requires recalculating the local constants.

## A concrete witness

Join one left vertex of $K_{4,8}$ to one left vertex of a disjoint $K_{8,4}$ by identifying the two vertices. Bob holds an edge and Alice chooses one endpoint. Write

$$
L(d)=\frac{d+1+\sqrt{(d-1)^2+4}}{2},\qquad w_d=L(d)^{-1/4}.
$$

At either end the local squared norm is $L(d)$ for that endpoint's degree $d$. Use $a=(1/2,1/2)$, take $b$ as above and normalize $v$ to obtain a joint law. The two relative entropies in the identity are nonnegative, so this choice alone gives $B_S(P)\ge\log_2 Z$ without optimizing $a$. The 12 edges at the merged vertex have opposite degrees 4 and 8 with multiplicities 8 and 4. All other edges have degrees 4 and 8. Thus

$$
Z=\frac{52(w_4+w_8)^4+8(w_{12}+w_4)^4+4(w_{12}+w_8)^4}{8}.
$$

Theorem E gives $E(R)\ge\max(0,\log_2 Z-2R)/4$. In particular $T_{\rm exp}\ge\frac12\log_2 Z>2.1927$. This argument needs no claim of global optimality.

## Integer certificate

[Run the check](../../Checks/graph-prior.mjs) with Node.js. It constructs all edges, counts degree pairs and bounds $w_4,w_8,w_{12}$ below by 694325, 592029 and 536280 millionths, respectively. For each proposed lower bound $r$, it checks that $u=r^{-4}>d$ and $(u-d)(u-1)>1$, placing $u$ above the larger root $L(d)$. Substitution gives $Z>20901/1000$. The final integer comparison is $20901^{5000}>2^{21927}1000^{5000}$. The decimal approximations are for readability only.
