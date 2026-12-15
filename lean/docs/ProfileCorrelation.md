# From the interpolation identity to the selected prices

Fix a plane at $t$, an age $h\ge0$, variance $p$, radius $r>0$ and $S=\sqrt{pr}$. The reveals start from $A=t+10$ and end at $B=t-h$. For each possible record $d$, take the likelihood of $d$ conditional on the noise through $t+12$. Pull it back through the bridge of variance $p$ to get the likelihood $q_w$ on the innovation vector at observed state $w$.

The corresponding function $F_w$ on innovations is the price at cut $B$ divided by $S$, with the record held fixed. Theorem `profileValue_lip` bounds its squared Lipschitz norm by $4E$ for $W\le4r$ and $h\le4r$, where $E$ is the strip energy at unit radius.

Let $C$ be the sum over records of the [Gaussian correlations](CorrelationDerivative.md) of $q_w$ with $F_w$, averaged over $w$. Theorem `profileCorrelation_gap` identifies $C(1)-C(0)$ with the mean excess of the actual selected price above its fresh mean, divided by $S$. The fresh mean is at least the coarse price by the [exponential identity](ReferenceExperiment.md). Thus

$$
C(1)-C(0)\le \mathbb E[(P_{t,h}-P_{t,-10})/S].
$$

Adding the signed regret $\mathbb E[(P_{t-h,-10}-P_{t,h})/S]$ leaves a shift of the interval of planes. Theorem `tripCorrelation_plane` bounds the average of this sum by $h$ times the price range divided by $S$ and the number of planes.

## A derivative with the correct coupling

For $0<\tau<1$, put $s=\tau^4 p$. Rotate the coarse observed state and the common part of the innovations to the fine state and its auxiliary normal vector. In these variables the conditional likelihood has first Gaussian coefficient $\sqrt{s}\,m_s V_s$, where $m_s$ is its conditional mass and $V_s$ the [bridge drift](DiscreteDrift.md). The conditional price is the [fine price](FineGradient.md) divided by $S$.

Write $g$ for the first Gaussian coefficient of the unscaled fine price. This vector vanishes outside $-10\le t-x_i<h$ by independence. Theorem `profileRate_strip` proves

$$
4\tau^3 C'(1-\tau^4)=
\frac{4\tau}{\sqrt r}\sum_d \sum_{i:\,-10\le t-x_i<h}
\mathbb E[m_s V_{s,i} g_i].
$$

All record probabilities here refer to the unmodified model. The same factor $4\tau/\sqrt r$ applies to every position in the strip. A bound on the sum of those pairings across physical and observation scales is still needed.
