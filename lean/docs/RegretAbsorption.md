# Absorbing the slope error

Theorems `tripRegret_array` and `driftCharge_trip` give a finite bound on the array of absolute regrets. This section explains the cancellation between the Gaussian interpolation factor and the fine gradient comparison.

Keep the notation of [the physical drift estimate](PhysicalDrift.md). Write $X$ for the mean signed regret plus the mean contact error in price units. It is nonnegative by `regretAt_contact_nonneg`. Let $F$ be the mean squared saturated fraction at the earlier record, $I_m$ the weighted information at age index $m$, and $\theta,\epsilon$ the two fixed small parameters for the slope comparison.

Set $w_m=(7/8)^m$ and $\lambda=\sqrt{R/r}=2^{-m/2}$. Then $\lambda\le w_m^2$. The [fine gradient estimate](FineGradient.md) gives

$$
\frac{\epsilon}{2} E \le \frac{X}{\sqrt{Rs}} + F + I_m/\theta.
$$

Use $\eta=\epsilon w_m/128$ in the physical drift estimate. Since $s=\tau^4p$, the singular factor cancels exactly,

$$
\frac{\lambda\tau^2}{\sqrt{Rs}}=\frac1{\sqrt{rp}}.
$$

Theorem `interval_rate` bounds the contribution to $-4\tau^3 C'(1-\tau^4)$ by

$$
w_m\left[\frac1{16}\left(\frac{X}{\sqrt{pr}}+F\right)
     +4P+\frac{512}{\epsilon}D+\frac{I_m}{16\theta}\right].
$$

The first term costs at most half the loss on summing over $m$. The negative part of the unscaled regret is bounded by the contact error. Thus `tripRegret_rate` bounds half the mean absolute normalized regret by the mean signed normalized regret plus $4\tau^3 C'(1-\tau^4)$, three halves of the normalized contact error, $F/2$, and the remaining weighted information terms.

Apply the [quartic mean value theorem](CorrelationDerivative.md) to the entire finite array, with the same parameter $\tau$ for all planes and all scales. The sum of the derivatives with the quartic factors becomes the sum of the endpoint gaps. These gaps and the signed regrets together pay only the [shift of the plane interval](ProfileCorrelation.md). This is the step implemented in `tripRegret_array`.

Finally suppose the mean record information over planes is at most $L$, and write $E_0$ for the unit strip energy. The weighted information terms summed over both scale indices and averaged over planes are at most

$$
960\left[512\sqrt{(K+1)LE_0}
           +\left(\frac{65536}{\epsilon}+\frac{140000}{\theta}\right)L\right].
$$

This is `driftCharge_trip`. The constant $960$ is the sum of $(m+1)^2w_m$. The estimate is independent of the variance multiplier, including multipliers arbitrarily close to zero.
