# Round 5B Master Synthesis: Analytical Attack on `triangles.tex` Wide Eq. (3.11) for $\chi < 1/4$

**Tracks:** [Track 45 (`45-triangles-eq311-dyadic-bk.md`)](45-triangles-eq311-dyadic-bk.md), [Track 46 (`46-triangles-eq311-matrix-coarea.md`)](46-triangles-eq311-matrix-coarea.md), [Track 47 (`47-triangles-eq311-filters-and-lab.md`)](47-triangles-eq311-filters-and-lab.md)
**Target:** Prove analytically in smooth isotropic 3D FPP (or its directed scaling limit) that the `triangles.tex` wide ($\theta = 0$) quadratic permutation-gap observable
$$Q_{\mathrm{vol}} \;:=\; \min\!\big(b_1 b_2,\; b_4^2,\; b_5^2\big), \qquad b_k = \min\!\big(1,\, g_{\pi_k}/a(r)\big),$$
satisfies
$$\mathbb{E}\big[Q_{\mathrm{vol}}\big] \;\le\; s^{o(1)} \left(\frac{a(r)}{a(n)}\right)^{3+\varepsilon} \;=\; s^{o(1)} q^{3+\varepsilon} \qquad (\text{for some } \varepsilon > 0),$$
which by `triangles.tex` Corollary 1.1 (`Theorem A` gives $\mathbb{E}[Q_{\mathrm{vol}}] \ge c L^{-4} (r/n)/(a(r)/a(n)) = c L^{-4} h/q$) immediately implies $\kappa \le \frac{1}{4 + \varepsilon} < \frac{1}{4}$.

---

## Executive Verdict

**Honest Bottom Line: NO — proving `triangles.tex` wide Eq. (3.11) ($j_{\mathrm{vol}} > 3$) is NOT currently within reach of soft/perturbative FPP techniques (dyadic shells, BK–Reimer, `braids.tex` surgery, matrix/co-area identities, tilt/noise-stability, or 2-path reductions).**

The three independent attacks completely dissect Eq. (3.11), establish several **genuinely new unconditional theorems** (including the first unconditional power-law upper bound on Eq. (3.11), a quadratic 2D Legendre upgrade of `triangles.tex` Lemma 4.1, exact matrix/co-area/Fubini identities, exact equivalence with `delta.tex` and `spectrum.tex`, and a complete pen-and-paper proof of $j_{\mathrm{vol}} > 3$ on hierarchical $T_3, T_4$), **and prove five sharp, interlocking structural obstructions** showing why wide Eq. (3.11) is essentially as hard as computing the exact 3-path watermelon + conditional-gap exponent in $2+1\mathrm{D}$:

1. **Razor-Thin 2.3% Per-Dyadic-Shell Margin (Saturation at $j_{\max} = 3.143$):** At Oliveira's $\chi = 7/29 \approx 0.2414$, Eq. (3.11) saturates directly on the Theorem A lower bound $h/q = q^{(1-\chi)/\chi} = q^{22/7} = q^{3.1429}$ (confirmed by the flat universal ratio $\mathbb{E}[Q_{\mathrm{unclip}}]/(a(N)^2 \rho^2) = 0.31 \pm 0.01$ across all scales in Track 47). Crossing $j > 3$ ($\alpha > 3/4$) requires per-doubling contraction $< 2^{-3/4} = 0.59460$ ($< 2^{-3\chi} = 0.6054$ in $q$-scaling), whereas true $2+1\mathrm{D}$ KPZ sits at $2^{-22/29} = 0.59106$ — a **$0.35\%$ margin in $h$-doubling ($2.3\%$ in $q$-doubling)**! Even on the exact $2+1\mathrm{D}$ KPZ shell law (zero surgery loss), worst-case-over-past 1-shell survival at $1\sigma$ separation is already `0.6583 >> 0.5946` (`0.7683` at $1.25\sigma$), proving that worst-case Markovian shell bounds fail structurally even with an exact oracle (Track 45).
2. **Simultaneous Dimension ($d_\perp = 2$) + Transverse Short-Range Spatial Independence Barrier:**
   - *Filter 1 ($1+1\mathrm{D}$ Directed Landscape, $\chi = 1/3$):* Contrary to the naive guess $j_{\max} = 2$ (2D area vanishes in $\mathbb{R}^1$), Tracks 45 & 47 prove via the Monge inequality + $A_2$ Weyl chamber / `stars.tex` space-time Jacobian that in $1+1\mathrm{D}$, **$Q_{\mathrm{vol}}^{\mathrm{1D}} \equiv b_{(01)} b_{(12)}$ with exact exponent $j_{\mathrm{prob}} = j_{\mathrm{clip}} = j_{\mathrm{vol}} = 3.000$** ($\alpha = 1.000$). Thus any dimension-blind proof of $j_{\mathrm{vol}} \ge 3 + \varepsilon$ would force $\chi_{\mathrm{1D}} < 1/3$ (contradiction!).
   - *Filter 2 ($2+1\mathrm{D}$ Time-White Spatially-Riesz Gaussian FPP, $C((t,x),(s,y)) = \delta(t-s)(1+|x-y|^2)^{-\gamma/2}$):* For $\gamma \in (1/2, 4/5)$, Tracks 45, 46, 47 prove via a 5-line Cameron–Martin argument that $\chi(\gamma) = \frac{2-\gamma}{4+\gamma} \in (1/4, 1/3)$, so $j_{\mathrm{vol}}(\gamma) \le \frac{2+2\gamma}{2-\gamma} < 3$ strictly (empirically `2.16–2.60`, approaching `1` as $\gamma \downarrow 0$). Yet this model obeys **every single axiom of `triangles.tex`**: $d_\perp = 2$, $O(2)$ isotropy, exact shear invariance, FKG, $\psi_1$ tails, Theorem A, Eq. (3.11), Corollary 1.1, **exact time-slab independence, AND `triangles.tex` Lemma 4.1 (`diameter`)**! Therefore **transverse short-range spatial independence (beyond time-slab independence)** is strictly mandatory.
3. **Pure 3-Path Non-Coalescence $\mathbb{P}(\Gamma > 0)$ Fails by $-0.58$ ($j_{\mathrm{prob}} \approx 2.42 \ll 3$):** Track 46 resolves Track 28's $\mathbb{E}[\Gamma_+/a(r) \mid \Gamma > 0]$ puzzle: $\{\Gamma > 0\}$ is existential over prices (the $w(h)$-thickening of `stars.tex` 1D shock ribbons), giving $\mathbb{P}(\Gamma > 0) \sim h^{0.584} = q^{2.42} \gg \mathbb{E}[Q_{\mathrm{vol}}] \sim h^{0.759} = q^{3.14}$. Any proof discarding the quadratic gap weight via $Q_{\mathrm{vol}} \le \mathbf{1}_{\{\Gamma > 0\}}$ is mathematically barred from exceeding $\alpha = 0.584 < 2/3 < 3/4$ — it cannot even recover $\kappa < 1/3$ (Tracks 45, 46, 47).
4. **Double Refutation of Every 2-Path / BK–Reimer Reduction:**
   - $p_3 \le C p_2^3$ is **empirically false** in $2+1\mathrm{D}$: $p_2 \sim q^{1.22} \implies p_2^3 \sim q^{3.66} \ll p_3 \sim q^{3.14}$ ($j_3/j_2 = 2.57 < 3$, paralleling planar Brownian non-intersection $35/15 = 2.33 < 3$; Track 45).
   - Dropping the third transposition $g_{(12)}$ fails **provably by nearly two full powers of $q$** (Tracks 46 & 47 Theorem 3.1): on the 2-path event $E_{12\text{-coal}}$ where $x_1, x_2$ coalesce early while $x_0$ stays disjoint (prob $\asymp p_2 \sim q^{1.22}$), $Q_{\mathrm{vol}} \equiv 0$ yet $b_{(01)}$ and $b_{(02)}$ are simultaneously $\Theta(1)$ with $\Theta(1)$ conditional probability, forcing $\mathbb{E}[b_{(01)} b_{(02)}] \ge c\, p_2 \sim q^{1.22} \gg q^3$, $R_{\mathrm{corr}} = \mathbb{E}[b_{(01)} b_{(02)}]/\mathbb{E}[b_{(01)}]^2 \gtrsim q^{-1.22} \to +\infty$, and $\mathbb{E}[Q_{\mathrm{vol}}]/\mathbb{E}[b_{(01)} b_{(02)}] \lesssim q^{1.92} \to 0$ (verified numerically: coalescence atom surges $56\times$, `0.013 -> 0.733`!). And single-transposition $\mathbb{E}[b_{(01)}] \sim q^{1.22} \ll q^{1.50}$ fails by $2$-path braiding (`P(alpha<0)/P(alpha>0)` climbs `0.050 -> 0.181`).
5. **Exact Circularity of Co-Area / Price-Hexagon / Euler-Characteristic Approaches & Exact Equivalence with `delta.tex` and `spectrum.tex`:** Track 46 proves the exact Fubini–Shear Identity $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})] = p \cdot N_{\mathrm{eff}}(w)$ with $N_{\mathrm{eff}}(w) = \Theta(1)$ universally (so counting triple junctions via co-area recovers only $p$, zero gain!), and proves that beating $j > 3$ in `triangles.tex` wide Eq. (3.11) is **exponent-equivalent** to proving $\Delta > 4/5$ in `delta.tex` and $\dim_{\mathrm{H}}\mathcal{S} > 1/2$ in `spectrum.tex`.

---

## 1. New Unconditional Positive Theorems Proved in Round 5B

Despite the negative verdict on closing $\chi < 1/4$ softly via Eq. (3.11), Round 5B produced **six rigorous, standalone positive results**:

| Result | Track | Statement & Significance |
|---|---|---|
| **Unconditional Dyadic-Shell Funnel Bound on Wide Eq. (3.11)** | Track 45 (Thm 3.2) | Combining `braids.tex` Lemmas 3.2 (`lower`), 4.3 (`fast` via BK–Reimer), 7.1–7.2, and §11.2 yields the **first unconditional power-law bound** $\mathbb{E}[Q_{\mathrm{vol}}] \le \mathbb{P}(\Gamma > 0) \le C h^{\alpha_{\mathrm{funnel}}}$ ($\alpha_{\mathrm{funnel}} > 0$, though $\ll 10^{-50}$). Passes Filter 2 cleanly via Lemma 4.3. |
| **Quadratic 2D Legendre Upgrade of `triangles.tex` Lemma 4.1 (`diameter`)** | Track 45 (Thm 3.3) | Upgrading the 1D tilt of Lemma 4.1 ($\eta^1$) to a 2D convex-conjugate subdifferential packing yields $\mathbb{P}(\mathrm{Area}(v_0,v_1,v_2) \ge A_0) \le C B^4 A_0^{-3} \eta^2$. Improves the **narrow** ($\theta = 1$) unconditional bound from $q^1$ to $q^2$ (vs $q^8$ needed for $\kappa < 1/4$). |
| **Sharp Algebraic Sandwiches, Price-Hexagon Formula & Exact Fubini–Shear Identity** | Track 46 (§§1–2) | Proves $\frac{c p}{L^4} \le \mathbb{E}[\min(b_1,b_4,b_5)\min(b_2,b_4,b_5)] \le \mathbb{E}[Q_{\mathrm{vol}}]$, exact convex-polygon area formula for the identity-optimal price cell $P_{\mathrm{id}}$, and $\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})] = p \cdot N_{\mathrm{eff}}(w)$ ($N_{\mathrm{eff}} = \Theta(1)$), clarifying the exact relationship between $\{\Gamma > 0\}$ ($j \approx 2.42$), zero-price core $\mathcal{J}_w$ (flat margin `0.87`), and $Q_{\mathrm{vol}}$ ($j \to 3.143$). |
| **Exact Exponent Equivalence (`triangles.tex` $\iff$ `delta.tex` $\iff$ `spectrum.tex`)** | Track 46 (§4) | Proves that proving $j_{\mathrm{vol}} > 3$ in `triangles.tex` wide Eq. (3.11) is exponent-equivalent to $\Delta > 4/5$ in `delta.tex` and $\dim_{\mathrm{H}}\mathcal{S} > 1/2$ in `spectrum.tex` — unifying all three $\chi < 1/4$ portals in `FPP-3d`. |
| **Exact $1+1\mathrm{D}$ Reduction & $j_{\mathrm{vol}}^{\mathrm{1D}} = 3.000$ Lower/Upper Proof** | Tracks 45 (Prop. 3.1) & 47 (Prop. 1.1) | Monge inequality forces $Q_{\mathrm{vol}}^{\mathrm{1D}} \equiv b_{(01)} b_{(12)}$ identically; $A_2$ Weyl chamber + 5-line `stars.tex` space-time Jacobian lower bound prove $j_{\mathrm{prob}} = j_{\mathrm{clip}} = j_{\mathrm{vol}} = 3.000$ sharply (confirmed in $N=256$ DP and 60,000-sample Pitman runs). |
| **Rigorous Proof of $j_{\mathrm{vol}} > 3$ on Hierarchical $T_3, T_4$ + Fixed-Geometry Phase Transition** | Track 47 (Thm 2.1) | On $M$-port dyadic-shell min-plus cascades with exact $T_b$ laws, Maclaurin's inequality gives pen-and-paper proofs $j_{\mathrm{vol}} \ge 9.196 > 3$ ($T_3$) and $j_{\mathrm{vol}} \ge 6.911 > 3$ ($T_4$). At realistic Euclidean-like port density $M = 25\text{--}40$ where Maclaurin fails (`0.88–0.93`), **shared-downstream extreme-value concentration** $\lambda_3 = \mathbb{E}[6 e_3(p(\tilde{h}))]$ cleanly separates $T_2$ ($j_3 = 2.44\text{--}3.00 < 3$) from $T_3$ ($3.21\text{--}3.86 > 3$) and $T_4$ ($3.67\text{--}4.39 > 3$). |

---

## 2. Master Scorecard of Every Tested Proof Mechanism Against Filters 1–3

| Proof Mechanism | Filter 1 ($1+1\mathrm{D}$: $j^{\mathrm{1D}} = 3$) | Filter 2 ($2+1\mathrm{D}$ Time-White Riesz: $j < 3$) | Filter 3 (2.3% Per-Shell Margin) | Verdict |
|---|---|---|---|---|
| Direct BK–Reimer on fixed $(x_i, y_i)$ or cut-plane cells | Fails ($j = 0$) | Fails | Fails | **Dead** (Track 45 §2.2) |
| Pairwise decoupling $p_3 \le C p_2^3$ | Fails | — | **Empirically FALSE** ($p_2^3 \sim q^{3.66} \ll p_3 \sim q^{3.14}$) | **Refuted** (Track 45 §2.3) |
| 2-path reduction $\mathbb{E}[Q_{\mathrm{vol}}] \le \mathbb{E}[b_{(01)} b_{(02)}] \lesssim \mathbb{E}[b_{(01)}]^2$ | Fails ($j_1^{\mathrm{1D}}=1$) | Fails | **Provably FALSE** ($\mathbb{E}[b_\alpha b_\delta] \gtrsim q^{1.22}$, $R_{\mathrm{corr}} \to \infty$, $j_1 \approx 1.22$) | **Doubly Refuted** (Tracks 46, 47 Thm 3.1) |
| Pure disjointness $Q_{\mathrm{vol}} \le \mathbf{1}_{\{\Gamma > 0\}}$ | Passes ($\alpha = 1$) | — | **Blocked at $j = 2.42$ ($\alpha = 0.584 < 2/3$)** | **Dead** (Tracks 45, 46, 47) |
| Worst-case Markovian dyadic shell factorization | — | — | **Fails even on exact KPZ** (`0.6583` at $1\sigma$ vs `0.5946`) | **Refuted** (Track 45 §4.2) |
| Co-area / Price-Hexagon / Euler-characteristic counting | Fails | Fails | Circular ($\mathbb{E}[\mathrm{Area}(P_{\mathrm{id}})] = p \cdot \Theta(1)$) | **Refuted** (Track 46 §2) |
| `triangles.tex` Lemma 4.1 (`diameter`) & 2D Legendre upgrade | — | **Fails** (holds on time-white Riesz!) | Wide $\eta = O(1)$ (trivial); narrow $q^2 \ll q^8$ | **Insufficient** (Tracks 45, 47) |
| `braids.tex` 2-path surgery / $SO(2)$ helical twist | **Passes** | **Passes** | Fails by $> 10^4\times$ ($c_5 \ll 10^{-50}$ vs $1/8$; $SO(2)$ injects Coriolis/centrifugal cost) | **Insufficient** (Track 45 §1.2) |
| Time-martingale / Efron–Stein / `stars.tex` / `Area.md` coboundaries | Fails | **Fails** (all hold on time-white Riesz!) | — | **Blocked by Filter 2** (Tracks 46, 47) |
| Shared-downstream extreme-value concentration / continuum RG fixed-point bound ($r_* < 2^{1/4}$) | **Passes** ($T_2$ fails, $T_3, T_4$ pass) | **Passes** | **Only surviving mechanism** (requires quantitative/CAP continuum RG or sharp spatial 3-body coalescence inequality) | **Long-Term Frontier** (Track 47 §§2, 4) |

---

## 3. Side-by-Side Empirical Summary ($1+1\mathrm{D}$ vs. $2+1\mathrm{D}$ Wide Eq. (3.11))

| Quantity | $1+1\mathrm{D}$ Wide (Exact & $N=256$ DP) | $2+1\mathrm{D}$ Wide ($N=64, 128$ DP + Track 28 $N=512$) |
|---|---|---|
| True $\chi$, $j_{\max} = (1-\chi)/\chi$ | $\chi = 1/3$, $j_{\mathrm{vol}}^{\mathrm{1D}} = 3.000$ exact | $\chi \approx 7/29$, $j_{\max} = 22/7 \approx 3.143$ |
| Winning term in $\min(b_1 b_2, b_4^2, b_5^2)$ | `b_1 b_2` wins **100.0%** (Monge) | `b_1 b_2` wins **73.3%–97.4%** (3-cycles up to 26.7%) |
| $\mathbb{P}(\Gamma > 0)$ exponent $j_{\mathrm{prob}}$ | **`3.000`** (`j_prob/j_p1 = 2.95 ± 0.04`) | **`2.42`** ($\alpha = 0.584 \ll 0.750$) |
| Conditional gap $\mathbb{E}[\Gamma/a(r) \mid \Gamma > 0]$ | **Flat** (`0.20–0.22`) | **Collapses** (`0.656 -> 0.188`), supplying $+0.72$ to lift $j_{\mathrm{vol}} \to 3.143$ |
| Single transposition $j_1$ ($\mathbb{E}[b_{(01)}]$) | **`1.000`** | **`1.14–1.26`** ($\ll 1.50$; negative tail `P(a<0)/P(a>0)` climbs `0.05 -> 0.18`) |
| Fixed-pair correlation $R_{\mathrm{corr}} = \frac{\mathbb{E}[b_{(01)} b_{(02)}]}{\mathbb{E}[b_{(01)}]^2}$ | **Repulsion $\to 0$** (`0.348 -> 0.036`) | **Positive association $\to +\infty$** ($\gtrsim q^{-1.22}$; `1.04 -> 1.49` at $N=64$) |
| $E_{12\text{-coal}}$ atom ($g_{(12)} = 0 \mid \alpha > 0, \delta > 0$) | **`0.0%`** (forbidden by planarity) | **Surges `1.3% -> 40.7%`** (`P_both_g12z / P(G>0)`: `0.013 -> 0.733`, $56\times$) |
| Unclipped universal ceiling $\mathbb{E}[Q_{\mathrm{unclip}}]/(a(N)^2 \rho^2)$ | $\propto \rho^{+0.50}$ | **Flat `0.31 ± 0.01`** across all scales (confirms saturation!) |

---

## 4. Strategic Takeaway (and Bonus Fix for MacBook Numerics)

1. **Do NOT invest further effort in soft combinatorial/matrix inequalities for `triangles.tex` wide Eq. (3.11) alone.** The combination of the 2.3% per-shell margin, the $1+1\mathrm{D}$ $j = 3$ wall, the $2+1\mathrm{D}$ time-white space-Riesz wall (which breaks every time-martingale, tilt, and co-area tool), and the $E_{12\text{-coal}}$ coalescence atom makes a standalone soft proof of $j_{\mathrm{vol}} > 3$ essentially impossible without genuinely quantitative 3-body continuum information.
2. **Real paths to $\chi < 1/4$:** Either (a) a quantitative/computer-assisted continuum min-plus RG bound directly certifying $r_* < 2^{1/4}$ (building on the Round 3–5 RG / `MASTER-B + palm.tex` program), or (b) a sharp dyadic-shell 3-path coalescence inequality capturing the **shared-downstream extreme-value concentration** mechanism isolated by Track 47 on $M \approx 30$ hierarchical cascades (or directly analyzing the common-destination 3-path probability $p_3(h) \sim q^{3.14}$ of `Area.md`, which avoids the $+0.72$ conditional-gap penalty of $\{\Gamma > 0\}$).
3. **Bonus Calibration Fix Applied to [`../../fpp3d-numerics/FOLLOWUP_PLAN.md`](../../fpp3d-numerics/FOLLOWUP_PLAN.md):** Track 47 caught a subtle $O(1)$ variance bias in Upgrade A (`sum_T[t]` must be recorded **before** adding `w_layer[t]` so all $t \in \{1, \dots, N\}$ have exact $t - 1$ noise layers). This has been patched in `FOLLOWUP_PLAN.md` ahead of the local MacBook run.
