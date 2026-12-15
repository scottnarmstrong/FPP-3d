# Vanishing of the complete absolute regret sum

Write $K=\lfloor\log_2 n\rfloor$ and let $B$ be the record budget. Theorem `large_total_regret` holds for the white-noise model with the kernel and response in the target statement. Fix the cell family parameters and the uniform derivative bound. There are constants $\eta,\theta>0$ depending only on these data and the model. Let $E$ denote the unit strip energy. Suppose that

$$
1+\log(2+n)\le B,\qquad B^{11000}\le n,\qquad
\operatorname{Var}(T_n)\le B^2.
$$

Use a countable measurable choice of $1/n$-near minimizers. For all sufficiently large $n$, take any depth $J\le K$ with $S_J\le B^{1100}$ and $\sqrt{4E}S_J\le B^{1100}/4$. For $L=12+1600\log B$ set

$$
D(K,L)=512\sqrt{(K+1)LE}
       +\left(\frac{65536}{\eta}+\frac{140000}{\theta}\right)L.
$$

Then the sum of the mean absolute normalized regrets over all rows $0,\ldots,J$ and all four age coefficients is at most

$$
4\left(\frac{16}{K}+38400\frac{D(K,L)}K\right).
$$

The [drift calculation](RegretAbsorption.md) contributes the term involving $D(K,L)$. The number of exposure levels is at least $K/20$. The contact charge after normalization, the two plane shifts and the mean of the squared saturated fraction each cost at most $1/K^2$ per row. In `large_contact` the good alignment event and the auxiliary Gaussian cutoff event are common to all observation scales. In `large_fraction` the earlier crossing is handled by shifting the sum of the bounded squared fractions.

Theorem `subpower_total_regret` applies the estimate along any sequence with $\log B/K\to0$, at the same terminal row chosen for the endpoint estimates. The ratio $S_J/B^{1100}$ tends to zero and $J\le4422\log B$, so all the size conditions eventually hold. Since $D(K,L)/K\to0$, the full regret sum tends to zero.

Consequently `continuum_subpower_cosine` removes the regret term from the [obstruction](Obstruction.md). Failure of a positive lower exponent forces a single sequence and some $c>0$ such that, for each fixed $T>0$, the fresh cosine defect is eventually at least $c$. The remaining lower-bound problem is to rule out this fresh defect.
