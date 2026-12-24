# Extremes of a thin layer on a large spatial window

The calibration in [Splice](splice.md) determines the extreme level up to a logarithm times the tail width. Here we resolve the distribution at the tail width, using the convexity of Gaussian quantiles in [Quantiles](../lower/equality/quantiles.tex), Theorem A. The object of interest is a minimum with both endpoints free. The limiting location is useful when the window is supplied by another independent law.

## 1. Statement

Use the hypotheses and notation for normalized fields and their negative rates in Splice, with Quantiles and its inputs. Write $D(x,y)=D_{0,1}(x,y)$ for the full cost in such a field. In particular its kinetic term $|x-y|^2/2$ is included. Let $I=I_D$, and take a deterministic $A\to\infty$ and a spatial area $S$ satisfying
\[
       |\log S-I(A)|\le C_0 \log A
\]
for a fixed $C_0$. The law may vary arbitrarily with these parameters. Define
\[
                       w=1/I'(A).
\]
We verify differentiability below. Then $w\asymp A/I(A)\to0$. Take $L=A^B$ for a sufficiently large fixed $B$ and let $U$ be the maximum of $-D(x,y)$ over $x,y$ in the same fixed closed square of side $L$. Define $b$ by
\[
                      \mathbf P(U>b)=L^2/S.                          \tag{1}
\]
For large $A$ this has a unique solution, with $b=A+O(w\log A)$.

Let $K$ be a fixed closed disk of positive radius. For $f\in C(K)$ maximize
\[
 \frac{-D(x,y)-b}{w}-f(x/\sqrt S),\qquad
                   x\in\sqrt S K,\quad y\in\mathbb R^2.              \tag{2}
\]
Write $M_f$ for the maximum and $T_f=x/\sqrt S$ at any maximizing pair. Existence follows from coercivity using the simultaneous logarithmic correction bound of *Pairs*.

**Theorem 1.** If $\mathcal G$ is a standard Gumbel variable, $\mathbf P(\mathcal G\le z)=\exp(-e^{-z})$, then
\[
  (M_f,T_f)\ \Longrightarrow\
            \left(\mathcal G+\log Z_f,\ \mathcal T_f\right),\qquad
  Z_f=\int_K e^{-f(t)}\,dt,\qquad
  \mathbf P(\mathcal T_f\in dt)= Z_f^{-1}e^{-f(t)}\,dt,                 \tag{3}
\]
with $\mathcal T_f$ independent of $\mathcal G$. Convergence in bounded Lipschitz distance is uniform over the laws, $S$ in the stated range and $f$ in any fixed compact subset of $C(K)$. We can use a maximizing pair up to an $o_{\mathbf P}(1)$ error in (2), retaining the uniformity if this error is uniform. Also
\[
         \mathbf P\{M_0>z\}\le C_K e^{-c z} \qquad (z\ge0),             \tag{4}
\]
where $C_K$ is unchanged by translations of the disk.

Thus the centering is specified by the law of one square of polynomial side. No assumption on a tail prefactor for the point costs is required.

## 2. A tail ratio on one square

The rate is strictly positive on $(0,\infty)$. Indeed $q_D(s)/s$ tends to zero as $s$ grows, and $s I(q_D(s)/s)\ge c$ by *Pairs*. We first claim that $\sqrt I$ is concave on that open ray.
By Quantiles the increasing Gaussian quantile of $-D_{0,T}(0,0)$ is finite and convex. It is unbounded above by the point tail bound in the units at $T$. Its inverse on the strictly increasing part is the concave function
\[
             v\longmapsto
           \Phi^{-1}\left(\mathbf P\{-D_{0,T}(0,0)\le v\}\right),
\]
where $\Phi$ is the standard normal distribution function. A flat part of the quantile can only be an initial ray. For $r$ in any fixed compact interval inside $(0,\infty)$, the points $v=Tr$ are in the strictly increasing range once $T$ is sufficiently large, by positivity of the rate. By the rate limit and the Gaussian tail asymptotic, at $Tr$ this inverse divided by $\sqrt{2T}$ tends to $\sqrt{I(r)}$. Strict and weak tail probabilities have the same rate by comparison with $r+\epsilon$ and continuity. This proves concavity.

Since $I$ is convex, the left and right slopes must coincide wherever it is positive, by concavity of its square root. Also
\[
  \frac{I(v)}v\le I'(v)\le\frac{2I(v)}v,\qquad
       1\le\frac{I'(u)}{I'(v)}
         \le\sqrt{\frac{I(u)}{I(v)}}\le\frac uv
                        \qquad(u\ge v>0).                             \tag{5}
\]
Use the two supporting inequalities from the origin and monotonicity of the slopes of $\sqrt I$. The lower rate power in Splice, §2, now gives $w\to0$.

For $A/3\le v\le3A$ we have, for sufficiently large fixed $B$,
\[
              \log \mathbf P(U>v)=-I(v)+O_B(\log A).                   \tag{6}
\]
In fact just one point in the square gives the lower bound. Use the point lower estimate at $v+w$ and (5). For later use, for starts in any fixed unit disk, arbitrary ends and $d\ge0$, we have
\[
  \mathbf P\{\exists (x,y),\ |y-x|\ge d,\ -D(x,y)>v\}
          \le C (2+v)^C e^{-I(v)-c d^2}\qquad(v\ge1).                 \tag{7}
\]
Indeed cover ends by unit disks, grouping distances from starts by integer shells $j\le |x-y|<j+1$. There are at most $C(1+j)^2$ disks per shell. Use Splice (4) at $v+j^2/2$ and $I'(v)\ge c$ for $v\ge1$, summing over $j\ge \lfloor d\rfloor$. Covering starts by $O(L^2)$ unit disks gives the upper bound in (6). The constants in (7) are independent of $B$.

By Quantiles again, now for compact endpoint offers, on $[A/3,3A]$
\[
         g(v)=\Phi^{-1}(\mathbf P(U\le v))
\]
is concave and strictly increasing. As in the preceding inverse argument, (6) puts these levels above any initial atom. The Gaussian tail bound and (6) give, with $\psi(v)=\sqrt{2I(v)}$,
\[
              |g(v)-\psi(v)|\le C_B\frac{\log A}{\sqrt{I(A)}}.          \tag{8}
\]
This uses $I(A)\le C A^C$. By (5), (6), and continuity on this range, (1) has the claimed solution and size.
Put $\eta=\sqrt{(\log A)/I(A)}$. On $[A/2,2A]$ the one-sided slopes of $g$ satisfy
\[
                        g'_\pm(v)=\psi'(v)(1+O_B(\eta)).
\]
Indeed use the two difference quotients over steps $\eta A$ to bound a slope by concavity. The contribution of (8) is $O_B(\eta\sqrt{I(A)}/A)$ and the relative variation of $\psi'$ over each such interval is $O(\eta)$ by (5). Since $\psi'\asymp\sqrt{I(A)}/A$, this proves the estimate. The ratio of the normal density to the upper tail at large $g$ is $g+O(1/g)$. We deduce
\[
 \frac{\mathbf P(U>b+wz)}{\mathbf P(U>b)}
                    = e^{-z}\big(1+O_{B,C_0,J}(\eta)\big)
                                      \quad (|z|\le J)                \tag{9}
\]
for each fixed $J$. Integrate the logarithmic derivative, using that $w I'(v)=1+O_{B,C_0,J}(\eta^2)$ throughout these intervals by (5). On $z\ge0$ the ratio is bounded by $C e^{-cz}$. Until $b+w z=2A$ this follows from the same slope estimate on the longer interval. Farther on, use (7) for the starts in the square, $I(b+w z)\ge I(b)+cz$, and (6) at $b$. The fixed powers of $A$ and $2+b+wz$ are absorbed by the exponential since $z\gtrsim I(A)$ there.

## 3. Separated tiles

Fix $a>1$ sufficiently large. Uniformly over any deterministic square of side $L=A^B$, the maximizing cost saving $U$ is unchanged by requiring confinement to the $A^a$-neighborhood of the square, except with probability
\[
                                 O_N(S^{-N})
\]
for each fixed $N$.
Indeed a geodesic leaving this neighborhood has kinetic excess at least $c A^{2a}$ at a first boundary cut, since the chord remains in the square. By *Pairs*, the simultaneous correction bound on the enlarged square over all subintervals is a logarithmic power in $2+L+A^a$ times a variable with a uniform stretched exponential tail. Choose $a$ so that the resulting error beats $\exp(-N I(A))$ for each fixed $N$, using the polynomial rate bound. This choice works for each fixed $B$. Fix $B>a+2$.

Tile the plane periodically by squares of side $L$ with gaps of width $4A^a$. Allow a common random translation uniform over a period, independent of all else. Restrict the optimization in each such square by the above confinement. Given the translation, these restricted values are independent by regional independence. Their tails satisfy (1) and (9) up to $o(L^2/S)$ in the probabilities at fixed normalized thresholds. Within any fixed bounded window in scaled coordinates, all restricted values agree with the ordinary ones with probability tending to one by the union bound. Assign each square the pair consisting of its center $t$ divided by $\sqrt S$ and its normalized height $(U-b)/w$.

The process of these pairs, with scaled centers in $K$, converges above each fixed height to a Poisson process on $K\times\mathbb R$ with intensity
\[
                               dt\, e^{-g}\,dg .                      \tag{10}
\]
Indeed a subrectangle of $K$ with null boundary and area $a_0$ contains $(a_0+o(1))S/L^2$ centers, uniformly in the grid translation, and the same applies to the intersection of any rectangle with $K$. The probability for one height interval is $(L^2/S)$ times its limiting intensity plus $o(L^2/S)$ by (9), including intervals unbounded above. Multiplication of the independent generating functions gives convergence of counts on finite disjoint rectangles, and the upper tail bound after (9) gives tightness toward $+\infty$.
Squares meeting the boundary make a negligible contribution above any fixed height, since their number is $O_K(1+\sqrt S/L)$. For the process (10), subtracting $f$ from heights gives intensity $e^{-f(t)}dt\,e^{-v}dv$ in the new coordinates. Its top point has exactly (3) and almost surely a strict gap to the second point. Hence (3) holds for the top square after subtracting the value of $f$ at its scaled center and retaining squares wholly inside the disk. Use convergence above a finite lower cutoff first, then let that cutoff tend to $-\infty$. This argument works along any sequence with $f$ converging uniformly, and therefore uniformly on the stated compact family.

It remains to pass from the squares to the free minimum. Above any fixed lower height $-J$, with probability tending to one every pair with start in $\sqrt S K$ has $|y-x|\le A^a$. Indeed apply (7) at $b-wJ$ paying $C_K S$ disks and use (6), (1), (5). For any chosen pair of that displacement, independently translating the grid puts its two points inside a common square with probability $1-O(A^a/L)$, uniformly in the chosen pair. Apply this to a maximizing or nearly maximizing pair, selected before the translation. A lower cutoff $-J$ for its height holds with probability arbitrarily close to one by the lower bound from the retained squares and boundedness of $f$. A square meeting the boundary is negligible as shown above. Variation of $f$ within each scaled square vanishes uniformly. The selected square therefore has score within $o_{\mathbf P}(1)$ of the top square in the retained process. By the strict limiting gap, it is the top square with probability tending to one. This proves (3). The auxiliary translation can always be generated after selecting a pair by any rule.

Finally, for pairs with $|x-y|\le A^a$ and height above $z\ge0$, use (9) and the upper tail bound following it on all squares meeting the disk. Their number is at most $C_K S/L^2$.
We can take these squares with ordinary costs. A witnessing pair if present belongs to one of them with probability at least $1/2$ over the grid translation. For the other pairs use (7) at $d=A^a$ and $v=b+wz$. Since $I(v)-I(b)\ge c z$ and $S e^{-I(b)}\le A^C$, the exponential from $d$ absorbs all powers of $A$ and the remaining polynomial in $1+z$ can be absorbed by decreasing $c$. This proves (4). $\square$

The standard Gumbel shift in (3) means that two choices of $B$ as permitted above produce centerings differing by $o(w)$. Apply (3) to the same disk with $f=0$ and use uniqueness of asymptotic centering for a tight, nondegenerate limit.
