# Lower endpoint of the Lean comparison

The theorem [`FPP3.sharper_growth`](../FPP3/Growth/CommonAxis.lean) gives universal $c,\varepsilon>0$ such that in each smooth isotropic Gaussian model

$$
c(n/m)^{25/549+\varepsilon}
\le a(n,g)/a(m,e)
\le c^{-1}(n/m)^{1/3-\varepsilon}
$$

for all sufficiently large real $n\ge m$ and all unit directions $g,e$, with $a(m,e)>0$. Here $a$ is the standard deviation of passage time. The [example](../../checks/lean/UseSharper.lean) takes one fixed $m$ and obtains the two absolute powers with gain $\varepsilon/2$.

## Where the number comes from

The [count of changes](Lower22.md#the-exponent-calculation) pays a factor $K$ when the number of changes doubles. The [table](../FPP3/Tariff/Data.lean) allows $K=10^9/1400500$. With $A=2^j$ take $M=2^{\lfloor549j/25\rfloor}$. This makes $M^{25/549}\le A$ while

$$
\frac{M}{A^3}=2^{\lfloor474j/25\rfloor},
\qquad (10^9)^{50}<2^{474}(1400500)^{50}.
$$

Thus $M/A^3$ grows faster than $K^{2j}$. The [geometric comparison](../FPP3/Scale/Gap.lean) absorbs the fixed losses by choosing $j$ sufficiently large relative to the auxiliary scale. The [growth argument](Growth.md) gives the further positive gain.

Each of the 488 prices comes with a cost and a choice of subdivision. Interpolated prices and costs use the same integer address. At the final price the next address stays at that price. The [integer tests](../FPP3/Tariff/Grid.lean) round all cost estimates outward. The proof of `exists_tariff_table` in the table file uses `decide +kernel`. The [induction](../FPP3/Tariff/Induction.lean) applies the checked inequalities.

## Reproduction

See the [type, dependency and kernel checks](SharperCheck.md) for the scope of the verification.

From the repository root run

```sh
python3 checks/tariff.py
python3 checks/reweight.py
```

The first script verifies the 488 choices using integers extracted from the Lean source. The smallest relative slack in the cost test is at least 11,187 parts per billion. The second reproduces the [earlier 185 choices](../../checks/relays/tariff185.lean.txt) for the calculation with endpoint $50/1099$.

The original [frozen statement](../Frozen/FluctuationGrowth.lean), its [implementation](../Proofs/FluctuationGrowth.lean) and [approval record](GrowthSource.md) keep the earlier threshold. The axis proof now specializes the stronger inequality using $n/m\ge1$ and $25/549>50/1099$. These statements give no numerical value for $\varepsilon$ and leave equality of the indices open.
