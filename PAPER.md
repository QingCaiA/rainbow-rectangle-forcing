# Forcing rainbow one-subdivisions by crossing small-colour neighbourhoods

**QingCaiA** · 13 December 2026 · Research, formalization and writing with OpenAI Codex

[Statements and source map](CLAIMS.md) · [Literature review](PRIORITY.md) · [Verification](verification/check.txt)

## Abstract

For a fixed loopless bipartite multigraph $F$, let $S(F)$ subdivide each edge exactly once, with a separate new vertex per edge. We construct a prescribed colour distribution on a complete graph of order proportional to $k^{4/3}$ for which **every** realization contains a rainbow $S(F)$. Both parts of $F$ are unrestricted. If some nonempty set of $s$ vertices of $F$ supports at least $2s$ edges, this gives the order of the Wu–Yan threshold, using an earlier upper bound. In particular the conclusion holds for $S(K_{s,t})$ whenever $s,t\ge4$.

The main finite result concerns directed exceptional pairs in a symmetric colour matrix. Short lists off the relation and a one-sided bound on concentration of rows control the total mass of small colour classes. The key observation compares two *different* small-colour neighbourhoods. It yields a weighted estimate, removes the need to bound the transpose at the final scale, and admits nonuniform losses. We can forbid a number of ordered endpoint pairs quadratic in the small-colour cap, in addition to deleting host edges. A construction shows the limitation of the deletion scale for this finite principle and the obstruction to forcing a triangle of rich pairs.

## 1. Problem and the point of failure

We use [Wu and Yan, Definition 1.3 and Question 1.5](https://arxiv.org/pdf/2309.05606#page=2). For $k\ge1$, a distribution at $n$ is an ordered $k$-tuple of nonnegative integers summing to $\binom n2$. An edge-colouring of $K_n$ realizes the tuple if each labelled colour occurs exactly the indicated number of times. A rainbow copy is injective on vertices, preserves the required edges and has distinct colours on all its undirected edges. Extra host edges are permitted. Write $g(H,k)$ for the least $N$ such that for every $n\ge N$ and every distribution at $n$ there is a realization with no rainbow copy of $H$. Use infinity if no such $N$ exists.

**Theorem 1.** For each fixed finite bipartite multigraph $F$ and all sufficiently large $k$ there is a realizable distribution at
$$
 n=\left\lfloor k^{4/3}/L\right\rfloor
$$
all of whose realizations contain a rainbow $S(F)$. Here $L$ is the explicit positive integer in §6 with $q=|V(F)|+3|E(F)|$. If a nonempty $U\subseteq V(F)$ supports at least $2|U|$ edges counted with multiplicity, then
$$
 k^{4/3}/L < g(S(F),k) \le 12289 k^{4/3}.
$$
The upper conclusion also holds with the more general failed assignment condition of §7. In particular, for positive $s+t$ with $st\ge2(s+t)$ one has $g(S(K_{s,t}),k)=\Theta_{s,t}(k^{4/3})$. The case $s,t\ge4$ follows by adding $st\ge4s$ and $st\ge4t$. Each subdivision vertex has degree two, and a subgraph containing only original vertices is edgeless. In the complete bipartite examples with both parts at least four the full graph has minimum degree two.

The [earlier short-path paper, Sections 2–4](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/PAPER.md) gives the same scale when one part has at most four vertices. Its upper argument applies to much more general targets. In particular, containing $S(K_{4,4})$ already supplies the upper estimate for the larger complete cores. Containment goes the wrong way for the lower estimate. The issue is to enforce all cross pairs on *one* set of branch vertices. We fix this by replacing a degree-sum estimate, leaving the upper construction unchanged.

Here is the earlier obstruction in detail. Put $b$ for a small-colour cap and $n^3\le b^4$. After peeling large stars there is a set of $O_q(b)$ vertices left. Charging its entire exceptional degree into an $n$ by $O_q(b)$ rectangle via a $p$-th moment gives a term of size $n^{1-1/p}b$ for fixed parameters. At $n=b^{4/3}$ its exponent in $b$ is $1+4(p-1)/(3p)$, greater than two for $p>4$. Increasing the order of that moment alone loses the scale. We will charge just the small-colour degrees there.

## 2. A finite statement independent of the target

Let $S$ be a set of $n$ vertices, $c$ a symmetric colour matrix with finite palette, and $B$ a set of colours. Diagonal entries are arbitrary and do not count. Let
$$
 N_x=\{z\in S\setminus\{x\}:c_{xz}\in B\},\qquad
 f_x=|N_x|,\qquad m_B=\sum_{x\in S}f_x .
$$
Thus $m_B$ counts **ordered** edges. Assume each colour is used on at most $A$ undirected edges and each colour of $B$ on at most $b$. Parameters are nonnegative integers. Throughout Sections 2–5 put
$$
 1\le b,\quad A\le b^2,\quad
 M=M(q)=100(q+1),\quad P=100M^3,\quad
 C(q)=24Mq+2(4M^2+14M+P+1).
$$

Let $R$ be a relation, with row $R_x$. For each pair $x,y$ there is a list $L(x,y)$ of at most $q$ colours. For $y\notin R_x$ and $z\in S\setminus\{x,y\}$ assume
$$
 c_{xz}=c_{yz}\quad\text{or}\quad
 c_{xz}\in L(x,y)\quad\text{or}\quad c_{yz}\in L(x,y).                 \tag{1}
$$
On $R$ there is no hitting requirement. Lists and relation may both be asymmetric. The colour $c_{xy}$ need not appear in the list.

For row allowances $d_x\ge0$ put $\Delta=\sum_{x\in S}d_x$. Our concentration condition is that for every integer $a\ge b$ and $T\subseteq S$ of size at most $2Ma$,
$$
 \#\{x\in S:d_x\le a,\ |R_x\cap T|>a\}\le h.                         \tag{2}
$$

**Theorem 2 (one-sided mass bound).** Suppose $R$ is irreflexive, (1) and (2) hold, and
$$
 n\le A,\qquad An\le b^3,\qquad n^3\le b^4,\qquad
 h\le b,\qquad \Delta\le b^2.
$$
Then
$$
 m_B\le 24Mq b^2+
 2\big[4M(Mb^2+\Delta)+8Mhn+P b^2+hn+2M\Delta\big].                 \tag{3}
$$
In particular $hn\le b^2$ implies $m_B\le C(q)b^2$.

Theorem 2 uses no forbidden graph assumption. The next statement is one way to supply (2). Write $|D|$ for the number of ordered entries of any relation $D$ on $S$. A block of dimensions $(p,t)$ has disjoint sets $I,J$ of sizes $p,t$ with $J\times I$ in the relation. The row part is $J$.

**Theorem 3 (pair deletion).** Suppose (1) holds off an irreflexive $R$, with the colour caps above and $n\le A,\ An\le b^3,\ n^3\le b^4$. Put
$$
 h=(8M(q))^p t,\qquad 4p\le b,\qquad h\le b,\qquad hn\le b^2.          \tag{4}
$$
If $m_B>C(q)b^2$, then for **every** $D$ with $2|D|\le b^2$ the relation $R\setminus D$ contains a block of dimensions $(p,t)$. There is no bound on the maximum number of deletions in a row. The exponential dependence in (4) concerns the start of the finite range. The coefficient of $b^2$ in the mass test is independent of the dimensions.

## 3. Crossing and weighted counting

We give the argument separately because it only uses the colour caps and (1).

**Two lists.** On $U\subseteq S$ give each vertex a list of at most $\ell$ colours. Among colours used at most $s^2$ times each on undirected edges, at most $3|U|\ell s$ ordered edges have their colour listed at both ends. Indeed, for $s>0$ at most $|U|\ell/s$ colours are on more than $s$ lists. These account for at most $2|U|\ell s$ edges. The other colours account for at most $s$ neighbours per list entry. The zero case is immediate. This is the inherited [two-list count](Rainbow/Spines.lean).

**Lemma 4 (crossing).** For $x,y\in S$ take any $X\subseteq N_x\setminus R_y$ and $Y\subseteq N_y\setminus R_x$. Then
$$
 |X||Y|\le (|X|+|Y|)\big(1+(7q+1)b\big).                            \tag{5}
$$
In particular at least one of $|N_x\setminus R_y|, |N_y\setminus R_x|$ is at most $Mb$. We allow $x=y$ and overlapping $X,Y$.

*Proof.* In the rectangle $X\times Y$ use (1) on $(y,v)$ through $z$ for $v\in X,z\in Y$. Count a failure if $v=z$ or $c_{vz}\notin L(y,v)$. There are at most $|X|$ diagonal failures. For each $v$, at most $qb$ elements $z\in Y$ have $c_{yz}\in L(y,v)$, since $Y\subseteq N_y$. For fixed $z$, at most $b$ vertices $v\ne z$ have $c_{vz}=c_{yz}$, again because that colour is small. This bounds failures by $|X|(1+qb)+|Y|b$. Reversing the rectangle and using $(x,z)$ gives the other bound $|Y|(1+qb)+|X|b$.

For the remaining entries use $L(x,u)\cup L(y,u)$ at each $u\in X\cup Y$. The edge colour is listed at both ends, so at most $6(|X|+|Y|)qb$ entries remain, by $A\le b^2$. Addition gives (5). If both differences were larger than $Mb$, select exactly $Mb$ elements from each. Cancelling $Mb>0$ in (5) would give $Mb\le2(1+(7q+1)b)$, impossible. $\square$

**Lemma 5 (weighted form).** Take any $U\subseteq S$ and arbitrary nonnegative integer weights $w_x$. If for every $x\in U$
$$
 \sum_{y\in U:\ |N_x\setminus R_y|\le Mb} w_y\le H,
$$
then $\sum_{x\in U} w_x\le2H$.

*Proof.* Denote the tested condition by $F(x,y)$. Lemma 4 yields $F(x,y)$ or $F(y,x)$, including on the diagonal. With $W=\sum_U w_x$, sum $w_xw_y$ over ordered pairs. Then $W^2\le2\sum_x w_x\sum_{y:F(x,y)}w_y\le2WH$. Include the zero case. The weighted counting step itself is elementary and holds for any such relation. $\square$

**Lemma 6 (terminal charge).** Under (2), for every $T\subseteq S$,
$$
 \sum_{x\in T} f_x \le 4M(|T|b+\Delta)+8Mhn.                        \tag{6}
$$
This does not use the bounds on $n,An,h,\Delta$ of Theorem 2, nor irreflexivity.

*Proof.* At level $a\ge b$ let $U=\{x:d_x\le a,\ f_x>2Ma\}$. For a fixed $x\in U$ take exactly $2Ma$ points of $N_x$. If $F(x,y)$ holds, row $y$ contains at least $2Ma-Mb>a$ of them. Among $y\in U$ there are at most $h$ such rows by (2). Apply Lemma 5 with unit weights. Thus $|U|\le2h$.

Here is a useful truncation calculation. For any finite index set and nonnegative integer functions $f,d$, suppose
$$
 \#\{x:d_x\le a,\ f_x>Ka\}\le H\qquad(a\ge b).
$$
For every nonnegative integer $u$ we have
$$
 \sum_x\big(\min(Ku,f_x)-2K(b+d_x)\big)_+\le2KHu.                  \tag{7}
$$
If $u\le2b$ all summands vanish. Otherwise set $a=\lfloor u/2\rfloor$. A summand increases from level $a$ to level $u$ only when $f_x>Ka$ and $d_x\le a$, since $d_x>a$ implies $2d_x\ge u$. There are at most $H$ increases, each at most $Ku$. Induction gives $2KHa+HKu\le2KHu$. Use $K=2M,H=2h,u=n$ and bound the sum of positive parts on $T$ by that on $S$. This gives (6). $\square$

The change from a count of all exceptional entries to (6) is essential to this proof. A vertex with many small neighbours constrains how the *other* exceptional rows meet its neighbourhood. We never claim that (2) controls the sum of all exceptional degrees into $T$ at the scale of (6).

## 4. Summing the losses without a factor for the number of layers

Here we adapt the star argument of the [short-path paper, §3](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/PAPER.md). The new bookkeeping is needed since rows with large allowances may fail at many scales.

For a current set $T\subseteq S$ of size $u$, we will find $U\subseteq T$ of size at most $Mb$ and lists $D_x$ for **all** $x\in S$, of length at most $\ell$. Let $e$ count ordered small edges $(x,y)$ from $S$ into $T\setminus U$ with $c_{xy}\notin D_x$. Define
$$
 Q(u)=\sum_{x\in S}\min(u,2Md_x).
$$
The induction invariant is
$$
 \ell^2 b\le16(Mq)^2u,\qquad
 b(u+b)\big(e-hu-Q(u)\big)_+\le uPAn .                             \tag{8}
$$
This step needs $n\le A$, $h\le b$, $\Delta\le b^2$ but does not yet need $An\le b^3$ or $n^3\le b^4$.

If $u\le Mb$ take $U=T$ and empty lists. Otherwise set $a=\lfloor u/M\rfloor$, so $b\le a$, $Ma\le u\le2Ma$. Let $W$ contain all vertices of $T$ with more than $10a$ neighbours of some one colour in $T$. For each such centre $v$ choose a witnessing colour $r_v$. Put $T'=T\setminus W$ and $v'=|T'|$.

**Shrinkage.** At most $b$ rows have $d_x>a$, by $\Delta\le b^2$. Thus at most $h+b\le2a$ rows have more than $a$ exceptions into $T$. If $v'>2a$ choose a row $x\in T'$ with at most $a$ such exceptions. Set $U'=T'\setminus R_x$, which contains $x$. All monochromatic degrees within $U'$ are at most $10a$. For $y\in U'$, test (1) on $x,y$ through $z\in U'$. The endpoints and the two occurrences of the list cover at most $2+20qa$ choices of $z$. For a fixed $z$ the equality $c_{xz}=c_{yz}$ with $y\ne z$ can occur for at most $10a$ choices of $y$. Summing over $y$ and dividing by $|U'|$ gives $|U'|\le2+(2q+1)10a$. Add back at most $a$ vertices. In both cases $4v'\le Ma\le u$.

**One layer.** Put $J_x=\{i:\#\{z\in T:i\in L(x,z)\}>a\}$. Counting list entries gives $|J_x|\le2Mq$. Write $s=\lfloor A/a\rfloor+1$. Then $A\le as\le2A$ since $a\le n\le A$. No $r_v$ is small, and at most $s$ centres choose any one star colour, by the oriented cap $2A$ and the lower bound $10a$ on each star.

For a row $x$ with $|R_x\cap T|\le a$, consider $v\in W$ with $x\ne v$ and $c_{xv}\in B\setminus J_x$. Among its star leaves $z$, at most $a$ are exceptional for $x$, and at most $a$ satisfy $c_{xv}\in L(x,z)$. On the rest, apply (1) to $x,z$ through $v$. Since $c_{xv}\ne r_v$, the list contains $r_v$. In particular there are at least $6a$ such incidences per centre. For each $z$ there are at most $qs$ choices of the centre, by the list length and the star-colour multiplicity. This bounds the number of missed centres for $x$ by $Mqs$.

Write $w=|W|$. The total cost of this layer is at most
$$
 j+hw+\sum_{x:d_x>a} w,\qquad j=nMqs,\qquad 8uj\le PAn .           \tag{9}
$$
Indeed, use (2) for the remaining rows of allowance at most $a$. Each failed row costs at most $w$, the actual number of removed columns. The last inequality uses $u\le2Ma,\ as\le2A$ and $q\le M$.

The important cancellation is
$$
 Q(v')+\sum_{x:d_x>a} w\le Q(u).
$$
For each charged row $2Md_x\ge u$, so the difference of the two minima is exactly $u-v'=w$. All other differences are nonnegative. This allows an arbitrary set of rows to fail repeatedly without paying the full allowance at every layer.

**Induction.** Apply (8) to $T'$ and take the union of its lists with $J_x$. The new length can be bounded by $2Mq+\ell'$. Squaring, using $(a_1+a_2)^2\le2a_1^2+2a_2^2$, $b\le u$ and $4v'\le u$ gives the first inequality of (8). By (9) and cancellation, the new positive part is at most $j$ plus the old positive part $e'_*$. For $K=PAn$ we have
$$
 (v'+b)(u+b)j\le4u^2j\le(u-v')K .
$$
Multiply by $b$, add $(u+b)b(v'+b)e'_*\le(u+b)v'K$, and divide by $v'+b$. This proves (8).

**End of Theorem 2.** Start at $T=S$. By $An\le b^3$ and $Q(n)\le2M\Delta$, at most $Pb^2+hn+2M\Delta$ ordered small edges into $S\setminus U$ miss their first list. The cost of edges starting in $U$ is bounded by (6) with $|U|\le Mb$. Charge these two costs in both directions. Every other small edge has its colour listed at both ends. Taking $s_0=\lfloor\sqrt b\rfloor+1$ gives $s_0^2\le4b$ and
$$
 (n\ell s_0)^2\le64(Mq)^2 n^3 \le64(Mq)^2 b^4.
$$
The two-list count with the small-colour cap gives at most $24Mq b^2$ ordered edges. This is (3). $\square$

## 5. From row concentration to deletion

For a relation $E$ on $S$ assume every $p$ distinct columns have at most $t$ common rows. For any $T\subseteq S$ we have the standard moment estimate
$$
 \sum_{x\in S} (|E_x\cap T|-p)_+^p\le |T|^p t .                     \tag{10}
$$
Count ordered sequences of distinct columns incident with a row. At each choice there are at least $(|E_x\cap T|-p)_+$ options. Conversely there are at most $|T|^p$ sequences and at most $t$ rows per sequence. For $p=0$ the unique empty sequence imposes $n\le t$. This is the [Kővári–Sós–Turán](https://doi.org/10.4064/cm-3-1-50-57) double count.

To prove Theorem 3 suppose no block survives. Set $E=R\setminus D$. Because $R$ is irreflexive the common rows of a set of columns are disjoint from it. Thus (10) applies, with the harmless upper bound $t$ in place of a strict inequality. Take $d_x=2|D_x|$, so $\Delta\le b^2$. A row counted in (2) has
$$
 |E_x\cap T|>a/2,\qquad 4(|E_x\cap T|-p)_+\ge a
$$
by $a\ge b\ge4p$. Multiplying its contribution by $4^p$ in (10) gives at least $a^p$. As $|T|\le2Ma$, there are at most $(8M)^p t$ such rows. This is (2), so Theorem 2 contradicts the mass hypothesis. $\square$

**Corollary 7 (two kinds of deletion).** Say that $(x,y)$ is available at level $q$ after deleting a symmetric relation $Z$ if for every set $F_0$ of at most $q$ colours there is a $z\ne x,y$ such that neither $xz$ nor $yz$ is deleted, and their colours are distinct and outside $F_0$. With $Z$ empty call this pair $q$-rich. In our finite statements even loops in $Z$ count against the budget although paths cannot use them.

Suppose the caps and the three size conditions of Theorem 3 hold, (4) holds with $q+1$ in place of $q$, and
$$
 m_B>C(q+1)b^2+2A.
$$
For every symmetric $Z$ with $|Z|\le2A$ and every directed $D$ with $2|D|\le b^2$, there are disjoint $I,J$ of sizes $p,t$ such that every $(j,i)\in J\times I$ lies outside $D$ and is available after $Z$ at level $q$. The lists of forbidden colours can be chosen separately after the block is fixed.

*Proof.* Give all deleted host edges one new colour. Every ordinary cap still holds, the new colour meets the cap $A$, and the loss of small mass is at most $|Z|$. Let $R$ be the $(q+1)$-rich pairs in the resulting complete colouring. This relation has no loops. Its complement supplies (1) by negating the definition of richness. Apply Theorem 3 and forbid the new colour together with $F_0$ whenever a path is requested. $\square$

The two budgets have different units. Removing a candidate pair forbids a choice of branch vertices. Removing a host edge forbids its use in any path. The proof gives no interchangeable budget for these actions.

## 6. Choosing the distribution and completing the embedding

Put
$$
 R_0=C(q+1)+2,\qquad P_0=4R_0,\qquad L=(4P_0)^2 .
$$
For all sufficiently large $k$ take
$$
 n=\lfloor k^{4/3}/L\rfloor,\qquad
 b=\lfloor k/P_0\rfloor,\qquad A=\lfloor n^2/k\rfloor+1.
$$
The size threshold here can accommodate any fixed lower cutoff on $b$. In particular $2k\le n,\ 1\le b\le k\le 2P_0 b$, and $n^3L^3\le k^4$. This gives $n^3\le b^4$ since $(2P_0)^4\le L^3$. We have $n\le A$ and $Ak\le2n^2$, hence $An\le2k^3/L^3\le b^3$. As $b\le n$ this also gives $A\le b^2$.

Give each of $\lfloor k/2\rfloor$ labels exactly $b$ edges. Divide the remaining edges as equally as possible among the remaining labels. The first allocation fits since $n\ge2k$. The average remaining allocation is at most $n^2/k$, so no label exceeds $A$. The small part has undirected mass $\lfloor k/2\rfloor b>R_0 b^2$ because $4R_0b\le k$ and $R_0 b\ge1$. Arbitrary allocation of edges to the prescribed counts realizes the vector. In **every** realization the ordered mass exceeds $C(q+1)b^2+2A$. This is the earlier two-size construction with its scale parameters exposed.

**Uniform conclusion.** One vector, before the colouring or dimensions are selected, works for every pair $p,t$ satisfying (4) with $q+1$ in place of $q$, including both kinds of damage in Corollary 7. For fixed $p,t,q$, the value $h=(8M(q+1))^p t$ is fixed. Choose $b\ge 4p+h+h^3$. Then $h^3\le b^2$, so $(hn)^3\le b^6$. This proves all three inequalities. The same numerical test is available if dimensions vary. The proof does not hold $q$ fixed while requesting unboundedly many paths in a single rainbow copy.

Write a bipartite multigraph as finite sets $A_1,A_2,E_0$ and arbitrary maps $a:E_0\to A_1$, $b':E_0\to A_2$. The vertex type of the subdivision is $(A_1\sqcup A_2)\sqcup E_0$. An edge-index vertex $i$ is adjacent precisely to $a(i),b'(i)$ in the respective parts. Put $p=|A_1|,\ t=|A_2|$ and $q=p+t+3|E_0|$. Choose injections of the two parts onto the corresponding sets in the surviving block. The row-to-column orientation forbids $D$ from the image of $A_2$ to that of $A_1$, even for pairs where no path is requested.

Process the edge indices one by one. After $j$ insertions, forbid all $2j$ colours already used and all colours from the first endpoint of the next path to every occupied vertex, including the original branch vertices. Including a diagonal value causes no problem. At most $2j+p+t+j\le q$ colours have been forbidden. Availability gives two new distinct colours and a middle vertex outside every occupied vertex. Both edges avoid $Z$. Symmetry of the colouring and of $Z$ allows reversing the path. Thus every edge has its own new vertex and all edge colours are distinct, also between components and parallel paths.

In fact the greedy step only uses an available pair for each requested edge and an injective placement of the original vertices. The block supplies such a placement uniformly over the maps. Empty parts and unused branch vertices cause no difficulty. Taking both deletion sets empty proves the lower construction in Theorem 1.

## 7. Inherited upper bound and passage to the least threshold

We recall the needed argument to make the dependence on prior work explicit. All of this upper construction and its short-path consequence are inherited from [the earlier paper, §2](https://github.com/QingCaiA/rainbow-short-paths/blob/5c91f6319f5fa8799efec52144fe3c017304b102/PAPER.md).

For $n\ge12288 k^{4/3}$ one can realize every vector with vertex labels $\pi_x$, ranks $r_x$ and group labels $\gamma_i$ such that every direct edge and every two-edge path with distinct colours between $x,y$ meets
$$
 \{\pi_x,\pi_y,\gamma_{\min(r_x,r_y)}\}.                            \tag{11}
$$
Here is a construction. Take the least positive $\ell$ with $K=\ell^3\ge64k$, put $u=\ell^2$, and start with $\ell K+2K$ vertices. Split into an ordered part $X$ and a part $Y$ with $\ell$ groups on each side, of sizes $K$ and $2u$ respectively. On $X$ use the private label of the earlier endpoint. On $Y$ use the label of the lower group, also within a group. On $xy$ across the cut use the label of $x\in X$, except that the label of $y\in Y$ may be used when their groups match. Take the ranks to be group indices. A path between two points on the same side either uses a private endpoint label, sees the lower endpoint group, or repeats a colour. On a mixed path through $X$ avoiding both private endpoint labels, the intermediate point must supply both colours. Through $Y$, avoiding the private $X$ label forces the intermediate group to equal that of the $X$ endpoint, so the other edge supplies the group in (11).

For completeness, pair the $Y$ vertices within groups. For each $X$ vertex exactly one entry in each matched pair is charged to $Y$. The edges internal to $Y$ can be paid group by group, each bill at most $8uK$. The untouched $X$ edges alone total at least $k(8uK)$, so the largest remaining colour suffices at each step. Next, pay each $X$ vertex for its edges to later vertices and its $2K-u$ private cross entries. When $v$ vertices remain, each such current bill is at most $v+2K$. The outstanding total includes $vK+K^2\ge k(v+2K)$. The last $K^2$ units are the $K$ pairs of $Y$ vertices, each requiring a row of length $K$ with at most two labels. With $m$ rows left maintain at most $m$ positive balances. If one balance is shorter than a row, exhaust it and complete the row from a balance of at least $K$. If all have at least $K$, take a full row from one. With exactly $m$ positive balances in this last case they all equal $K$. This proves the invariant. Assign the two labels to the pair and let each row entry select which member to charge. Repeated numerical labels are allowed. This assigns every edge exactly once.

The starting size is at most $3\ell^4\le12288 k^{4/3}$. For larger orders first peel a vertex with a monochromatic star, deducting its degree from a colour of at least average size, until reaching the starting size. At order $m+1$ this is possible since $\binom{m+1}2\ge km$ in the range used. When restoring the vertex, set its private label to the star colour. A path through it repeats that colour and a path ending there meets its label. This preserves (11).

Given a collection of edge-disjoint paths of lengths one or two with distinct endpoints per path in a rainbow copy, choose for each path a position supplying a hit in (11). A position is an endpoint or the minimum of the two endpoint ranks, in separate sets. The assignment is injective since reusing a position reuses a colour on distinct edges. This explains the general obstruction in Theorem 1. For endpoints in a fixed nonempty $U$ at most $|U|$ private positions are available. Remove a maximum-rank vertex. Every possible pairwise minimum is still attained, even in a tie, so there are at most $|U|-1$ integer positions. The prescribed $2|U|$ paths contradict this count.

We have exhibited a valid starting order $\lceil12288 k^{4/3}\rceil$, so a least one exists. Because the vector of §6 fails at $n$, this least order exceeds $n$, hence exceeds $k^{4/3}/L$. Rounding the upper bound costs at most $k^{4/3}$ for $k\ge1$. No monotonicity at individual orders was assumed. $\square$

## 8. A barrier with few possible endpoint pairs

**Theorem 8.** For any integers $m\ge0,\ v\ge m+1$, take $n=v^4,\ b=v^3,\ A=n$. There is a colouring satisfying the caps and size hypotheses with $m_B\ge2mb^2$, and a symmetric relation $D$ with $|D|\le2mb^2$ containing **all** its 4-rich ordered pairs. In fact these pairs lie across a single bipartite cut and contain no triangle.

*Proof.* Choose disjoint sets $X,Y$ of sizes $b,mb$, possible because $(1+m)b\le n$. Each vertex has two distinct private colours, called its first and second colour, all labels different. Between $X$ and $Y$ use the second colour of the vertex in $Y$. On any other edge with precisely one end in $Y$, use the first colour of the other end. On all remaining edges use the first colour of the earlier endpoint in a fixed order. Put $B$ equal to the second labels of $Y$. A first colour occurs only at its owner, at most $n$ times. A second colour occurs on at most $b$ edges. All $X,Y$ edges are small. Take $D=(X\times Y)\cup(Y\times X)$.

For endpoints $x,y$ forbid their four private colours. If two distinct colours remain on a path through $z$, both must belong to $z$. The second colour at $z$ requires $z\in Y$ and one endpoint in $X$. The first colour at such a $z$ requires the other endpoint in $Y$. This proves the assertion. Finally $n^3=b^4$ and $n^2\le b^3$. $\square$

Taking $m$ fixed and sufficiently large meets any fixed coefficient in the finite small-mass test. The obstruction uses only a constant times $b^2$ deletions, so the order allowed for the candidate-pair deletion budget in Theorem 3 cannot in general be raised under those hypotheses. The constants in the sufficient and destructive budgets do not match. This construction uses a separate palette and makes no claim that the specific distribution in §6 has the same optimal deletion tolerance. We do not prove optimality for host-edge deletion. Nor does the absence of a rich triangle preclude a rainbow subdivision with a nonbipartite core. It precludes this particular certificate.

## 9. Scope

For anti-Ramsey applications the inputs of (3) are a colour-class cap, the mass in small classes and a list condition away from a relation. An upper bound on row concentration in a candidate avoidance argument gives a quantitative obstruction. For extremal graph applications one may supply (2) directly or verify it by (10) after deletions. The outputs are the mass bound, a surviving block, and a separate path-extension lemma. There is no claim about the usual maximum number of colours in a rainbow-free colouring. The result does not classify sparse subdivision cores lacking an upper obstruction, nonbipartite cores, or general graphs of degeneracy two.

[Attribution and licences](NOTICE.md) · [Audit](verification/check.txt) · [Comparison with prior work](PRIORITY.md)
