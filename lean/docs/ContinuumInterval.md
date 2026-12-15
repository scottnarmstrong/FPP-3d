# The interval for continuum fluctuations in three dimensions

The provider [FPP3.Proofs.fluctuation_interval](../Proofs/FluctuationInterval.lean) proves that a single $\varepsilon>0$ and a single $N\ge1$ work for all real $n\ge N$ and every unit vector $e$ in the three-dimensional model below.

$$
n^\varepsilon \le \sqrt{\mathrm{Var}(T(0,ne))}
\le n^{1/3-\varepsilon}.
$$

The result bounds the lower and upper growth exponents. It leaves the exponent's numerical value and the existence of a limit open.

## Model and statement

Every probability space carrying a measurable random distribution $W$ with the white-noise law may be used. In the pinned [FPP-variance statements](https://github.com/nitromannitol/FPP-variance/tree/95ee324efc21343ba0149ef092418dffaf728ace/IsotropicVariance/Statements), the dimension parameter of `Pt 2` counts transverse coordinates. The underlying Euclidean space is $\mathbb R\times\mathbb R^2$. The predicate `IsWhiteNoise` specifies the centered Gaussian law with variance $\int\varphi^2$ for every test function $\varphi$. The linearity of the distribution fixes the joint laws.

The kernel $f$ is a smooth nonnegative radial test function supported in the closed unit ball, with positive integral. The response $\sigma$ is twice continuously differentiable, bounded above and bounded away from zero, with bounded first and second derivatives. Its first derivative is either strictly positive everywhere or strictly negative everywhere. At $x$ the field is $\sigma(W(f(x-\cdot)))$. The quantity `passageTime` takes the infimum of the integrated density over rectifiable curves with the prescribed endpoints, using Euclidean arclength.

The lower input is [Prism, the isotropic metric](../../papers/prism-v1/prism.tex) and the upper input is the corresponding Gaussian case of [Braids](../../papers/braids-v1/braids.tex). The joint statement concerns this common model and the square root of the variance. The Poisson case, a more general monotone response, dimensions above three, and lattice passage times lie outside the statement.

## Proof map

1. [The lower bound](ContinuumLower.md) is proved in [continuum_fluctuation_lower](../FPP3/Prism/ContinuumLower.lean). A hypothetical subpower sequence supplies records whose information is too small to account for a signed sum of innovations. A cosine comparison and the drift and square estimates give a contradiction.
2. On the upper side, failure for every exponent strictly below one third yields [critical records](CriticalRecords.md). The limit law in [continuum_moment_limit](../FPP3/Braids/OriginMoments.lean) retains the composition, spatial comparison and concentration estimates needed for subsequent rescaling.
3. [The signed derivative](SignedDerivative.md) forces a positive site sum. [The site estimates](SiteScales.md) bound its total absolute mass with a small power loss. [Adjustment of the two prices](AdjustmentScales.md) and [the return argument](PathReturn.md) give exact profile matches with a fixed positive conditional probability.
4. [Reversibility](ReversibleMatching.md) gives weighted swap and copy comparisons. [The shell tests](SiteDecisions.md) supply a positive density of trials. [Delayed cancellation](DelayedCancellation.md) turns these comparisons into an exponential gain in the mesh index. This contradicts the positive signed sum and rules out the critical law in [MomentLimit.impossible](../FPP3/Braids/NoCriticalLaw.lean).
5. [continuum_fluctuation_upper](../FPP3/Braids/ContinuumUpper.lean) concludes by contradiction. The provider applies [combine_power_bounds](../FPP3/Moments.lean) to the lower and upper estimates on the whole unit sphere. If their powers and thresholds are $a,L$ and $b,U$, it takes $\varepsilon=\min(a,b)$ and $N=\max(1,L,U)$.

## Verification boundary

The provider imports the two proofs and the power comparison directly. Its statement is textually identical to the approved [target](../Frozen/FluctuationInterval.lean) after removing the declaration name and proof body. The provider has no dependency on that target. A kernel replay and an axiom check of the provider give a separate test of the joint theorem. Its only reported axioms are `propext`, `Classical.choice` and `Quot.sound`.
