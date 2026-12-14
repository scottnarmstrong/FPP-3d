# Variance-sensitive transfer through nested observations

For diagonal weights $a_i^2+b_i^2=1$ write

$$
P_{a,b}F(x)=E_y F(ax+by).
$$

All products inside the argument are coordinatewise. Composition multiplies the observed weights. The modules `NormalAverage` and `NormalSemigroup` prove this by rotating the two independent Gaussian remainders, allowing zero remaining variance in individual coordinates.

For a likelihood $q$ of mass $m$, let $G_j$ be the covariance of $P_j q$ and $P_j F$ for a sequence of nested observations. Let $I_j$ denote the entropy of $P_jq$ relative to $m$ and put

$$
V_j= E F^2-E(P_jF)^2.
$$

On the joint space of old observations and new innovations, the increment $Y=P_{j+1}F-P_jF$ is centered given the old data. Its second moment is $V_j-V_{j+1}$. If its squared Lipschitz bound in the new coordinates is $R_j$ and $(\pi/2)^2t_j^2R_j\le1/12$, then

$$
E\exp(\pm t_jY)\le 1+2t_j^2(V_j-V_{j+1}).
$$

It is important to average the exponential moment over the preceding observation **before** applying the entropy inequality. This retains the fresh variance without any likelihood inside it. Applying the inequality to the joint test gives

$$
|G_{j+1}-G_j|\le I_{j+1}/t_j + 2t_j m(V_j-V_{j+1}).
$$

The theorem `normalDiscrepancy_telescope` sums these costs up to a finite stage $N$ and allows an extra $\sqrt{mV_N}$ for the unobserved remainder. Thus no martingale convergence theorem is necessary.

For the first stage, the bounded test estimate in `normalDiscrepancy_start` retains the full second moment. For nonnegative bounded tests `reverse_gibbs` also gives $m E F\le2E(qF)+4\|F\|_\infty I(q)$. The later physical estimates still require bounds on the variation $V_j$ and the Lipschitz coefficients in the new coordinates.
