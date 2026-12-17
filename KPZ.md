# What would 2+1-dimensional KPZ predict for three-dimensional FPP?

14 December 2026 · Research notes

Fix a direction of travel. Regard distance along it as time and the other two coordinates as space. The temporal growth exponent $\beta$ of the height in a growth model corresponds to the exponent $\chi$ of the **square root** of the variance of passage time. Comparing the laws requires an additional universality argument.

## Reading the numbers

Write $\alpha$ for spatial roughness and $z$ for the dynamical exponent. The scaling predictions $\beta=\alpha/z$ and $\alpha+z=2$ give

$$
\chi=\beta,\qquad \xi=\frac1z=\frac{1+\beta}{2},\qquad \alpha=\frac{2\beta}{1+\beta}.
$$

Here $\xi$ is the exponent of transverse displacement. Geometrically, a displacement $w$ over a length $n$ costs order $w^2/n$ in a quadratic direction. Matching this with $n^\chi$ gives the same relation. See [Kelling, Ódor and Gemming on interface exponents](https://arxiv.org/pdf/1605.02620#page=1) and the results under exponent hypotheses of [Chatterjee](https://arxiv.org/abs/1105.4566) and [Auffinger and Damron](https://arxiv.org/abs/1109.0523) for FPP.

| Source | Input for two transverse coordinates | Implied $\beta$ |
| --- | --- | --- |
| [Kelling, Ódor and Gemming, §4](https://arxiv.org/pdf/1701.03638#page=19) | Simulations of growth in the octahedron model | $0.2414(2)$ directly |
| [Pagnani and Parisi](https://arxiv.org/abs/1611.08445) | Stationary restricted solid-on-solid model, $\alpha=0.3869(4)$ | $0.23985$ using the central value |
| [T. J. Oliveira](https://arxiv.org/abs/2212.03847) | Conjecture $\beta_d=7/(8d+13)$ with $d=2$ | $7/29=0.241379\ldots$ |
| [Kloss, Canet and Wschebor, Table I](https://arxiv.org/pdf/1209.4650#page=9) | A truncation of the nonperturbative renormalization group, $\alpha\simeq0.373$ | $0.2293$ |
| [Dotsenko](https://arxiv.org/abs/2406.07998) | Replica calculation at low temperature | $1/4$ |

The simulation uncertainties concern the fits in those models. The theoretical approximations have no rigorous error estimate for FPP. Even the two simulation estimates above differ by more than their quoted statistical errors would suggest. At $\beta=0.2414$ the predicted powers for variance and transverse displacement are $0.4828$ and $0.6207$.

[Halpin-Healy](https://pubmed.ncbi.nlm.nih.gov/23215169/) studies zero-temperature directed polymers numerically with a point, line or plane as target. This is a useful comparison because a single random passage field should produce all three distributions, through different endpoint constraints. A good test would use the same height and transverse units for all three.

## What should converge?

For an isotropic metric with limiting speed normalized by $\mathbb E T(0,ne)/n\to1$, take a positive cost scale $a_n$ and $w_n=\sqrt{na_n}$. In axial and transverse coordinates define

$$
D^{(n)}_{s,t}(x,y)=
\frac{T((ns,w_n x),(nt,w_n y))-n(t-s)}{a_n},\qquad x,y\in\mathbb R^2,\quad s<t .
$$

At fixed disorder the proposed object is a large-time random metric. Its parabolic part is $|x-y|^2/(2(t-s))$. One expects independent time layers and

$$
D_{s,t}(x,y)=\min_{z\in\mathbb R^2}\{D_{s,u}(x,z)+D_{u,t}(z,y)\}.
$$

A price $f$ for the starting point evolves to $\inf_x(f(x)+D_{s,t}(x,y))$. This convention uses costs. Changing the sign gives rewards. In one transverse dimension, [Matetski, Quastel and Remenik](https://arxiv.org/abs/1701.00018) describe the KPZ fixed point and [Dauvergne, Ortmann and Virág](https://arxiv.org/abs/1812.00309) construct the directed landscape. [Dauvergne and Zhang](https://arxiv.org/abs/2412.13032) show how the one-dimensional fixed point determines the landscape under their hypotheses. I found no identification of a corresponding universal law in two transverse dimensions that would settle the FPP question.

The [critical two-dimensional stochastic heat flow](https://link.springer.com/article/10.1007/s00222-023-01184-7) and the [critical two-dimensional KPZ process](https://arxiv.org/abs/2610.31614) arise by tuning the disorder to criticality. The latter is a random distribution. Passing from these results to pointwise random costs at fixed disorder would require a further limit and new estimates.

## A number one could try to bound

Choose $a_n=\mathbb E T(0,ne)-n$ when it is positive. Suppose a limit has the indicated composition law, time reversal, and mean excess $1$ at time $1$. Write

$$
H(z)=D_{0,1}(0,z)-|z|^2/2,
$$

and take an independent copy $H'$. The expected saving from choosing the joining point instead of prescribing zero is

$$
G=\mathbb E\sup_z\{H(0)-H(z)+H'(0)-H'(z)-|z|^2\}.
$$

The mean cost at time $2$ is exactly $2-G$. For a self-similar law of exponent $\chi$, this gives $G=2-2^\chi$. The values of $G$ corresponding to $\chi=0.23,0.2414,0.25$ are $0.827165$, $0.817861$ and $0.810793$. Fluctuations common to all endpoints cancel from this test. The dependence between nearby endpoints matters.

This is an instance of the idea of comparing two scales in [Castellano and coauthors](https://arxiv.org/abs/cond-mat/9904434). The minimization formula here follows directly from independence and composition. It does not involve a truncation of the evolution. To obtain inequalities before self-similarity is known, compare the gain at a record of $a_n/n^\rho$ and at half that distance. To prove convergence of the whole metric one needs more information than the mean saving.

A second possible test is the exponential rate of unusually fast trips. For a self-similar directed cost the logarithmic moment per unit time at parameter $\lambda$ should be proportional to $\lambda^{1/\chi}$ when finite and nonzero. [Lam and Nakajima](https://arxiv.org/abs/2502.12797) relate deviation rates to fluctuation exponents for bounded lattice FPP under specified hypotheses. Recovering a power law for the rate without assuming one for the fluctuations is a separate problem.

A recent [perspective by Lapas, Gomes-Filho and Oliveira](https://arxiv.org/abs/2611.26166) suggests $1/(d+1)\le\alpha\le1/d$ from a proposed geometric interpretation of effective noise. For $d=2$ this would give $1/5\le\beta\le1/3$. The essential missing step is to identify a random set with that dimension and prove the proposed relation to roughness. Defining the dimension in terms of $\alpha$ would only restate the conjecture.

## Separating existence from the numerical prediction

In the smooth isotropic Gaussian model take $b(n)=2\mathbb E T_n-\mathbb E T_{2n}$. This removes any linear trend from the mean. The [Lean reductions](lean/docs/Orbit.md) allow three different objectives.

* To prove an ordinary exponent, it is enough and necessary that the averages of $\log_2(b(2^{j+1})/b(2^j))$ converge. This requirement concerns one model along a single sequence of scales.
* To get a common power uniformly in the starting distance, compare two possible laws of the cost between parallel planes. For each $\delta>0$ and each ordered pair it suffices to find one length of iteration at which their average log growth rates differ in the specified order by less than $\delta$. The [pair criterion](lean/FPP3/Orbit/PairCriterion.lean) proves necessity too.
* To obtain $7/29$ from a limiting doubling ratio $R$ one must establish $R^{29}=128$, or equivalently $R=1.182122307\ldots$. The [conditional proof](checks/lean/UseOrbit.lean) shows exactly where convergence and that identity enter. The prediction is from [Oliveira](https://arxiv.org/abs/2212.03847).

The [existing subsequential results](lean/docs/Directed.md) leave all three objectives open.

## Testing a prediction on a single circle

[Arcs](papers/arcs-v1/arcs.pdf) gives a test in the original isotropic medium in three dimensions. In a fixed plane write $X(\theta)$ for the increase in arrival time between two points at distance $N$ from the origin, the first at angle $\theta$ and the second an arc length $R$ ahead. Average over a uniform angle in one sample.

* Take $R=(\log N)^2$. The [ratio of the maximum absolute increment to the root mean square](papers/arcs-v1/arcs.pdf#page=3) has exponent $(1-\chi)/(1+\chi)$ as a power of $\log N$ exactly when the ordinary exponent exists. The value giving $7/29$ is $11/18$. A lower limit at least $3/5$ for the log ratio divided by $\log\log N$ would suffice for the upper bound $1/4$ on the ordinary upper limit.
* Take $N=R^2$ instead. For each fixed $z$ take the lower and upper limits as $R$ grows of the fraction of angles at which $|X|$ exceeds $z$ times the root mean square. Denote the two fractions by $P_*(z)$ and $P^*(z)$. The [two limits](papers/arcs-v1/arcs.pdf#page=16) of $\log\log(1/P)/\log z$ as $z$ grows exist. They equal $(1+\kappa)/(1-\kappa)$ for the upper and lower growth indices respectively. Hence proving equality of these two tail exponents would give existence. Getting $18/11$ for both would identify $7/29$.

The order of limits matters. At a fixed radius all increments have a deterministic bound from the cost of travel along the short arc. These tests are manuscript proofs. The numerical estimates they call for remain open.
