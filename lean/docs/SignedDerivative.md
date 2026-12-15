# Covariance derivatives and the signed obstruction

Packets 521–545 prove the covariance part of the argument in Sections 6 and 12 of Braids. The starting penalty grows as $\ell=(1+\log(1/h))^\alpha$, with any $\alpha>2$. Its barrier and the common envelope force every path of slack at most one to remain close to its center during the first mesh step, up to a superpolynomial probability error. Dominated convergence for the values and their products transfers the strict covariance drop of the free-terminal values to sufficiently steep prices.

A one-sided estimate gives the derivative directly. For a displacement $s e$ of the second price center write $G_s$ for the second minimum and $D$ for the initial penalty gradient at the chosen optimizer, projected onto $e$. Testing the old optimizer at the new center gives

$$
R_s=G_s-G_0+sD\leq \ell s^2/2.
$$

Stationarity gives $\mathbb E D=0$ by testing both signs of $s$. Thus $\mathbb E R_s=0$. Since $|R_s|\leq 2\ell |s|$, one has $R_s^2\leq 2\ell |s|(\ell s^2-R_s)$. Cauchy–Schwarz bounds the covariance remainder by a multiple of $|s|^{3/2}$. The theorem `Optimum.derivative` follows for every measurable selection. This proof avoids differentiating any random path.

The mesh slopes telescope exactly, including both endpoint terms. The theorem `Optimum.derivative_sum` gives the finite sum of expectations for every positive mesh size $N$. The mean value theorem now gives a separation in a fixed positive interval with the sum bounded below by a fixed positive number.

`continuum_signed_records` starts with the original white-noise model and failure of every subcritical upper power. It produces a limit field with this obstruction on dyadic meshes carrying both families of record annuli. `SignedRecords` states the quantifiers. The remaining work is to rule out the obstruction by localization and cancellation. This is a reduction of the strict upper theorem.
