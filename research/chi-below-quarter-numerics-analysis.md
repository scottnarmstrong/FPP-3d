# Track 28 Forensic Analysis: Can We Rigorously Beat $\chi < 1/4$?

**Bottom-Line Verdict for Scott:**
Our forensic audit of all 10 raw CSVs and logs in `fpp3d-numerics/out/` against `Area.md`, `stars.tex`, `triangles.tex`, and `braids.tex` uncovered **four major analysis/code artifacts** that completely reverse the headline reading of `SUMMARY.md`:

1. **The `triangles.tex` headline `j_clip = 3.96 > 3` is a 1.47x artifact of a saturation bug in `a_eff(ry)`** (and `tri_N128_narrow` did not even test the $\theta=1$ narrow regime). After removing the bug, unbiased `E[Gamma_+]/a_true(r)` gives **`j_unclip = 3.064 ± 0.067`** at $N=256$ (still **TRUE/viable**, approaching Theorem A's sharp ceiling $3.143$, NOT $3.96$!), while `P(Gamma > 0)` gives **`j_prob = 2.42 << 3`** (**FALSE**).
2. **`Area.md` ($a=0$, fixed $r_0 \sim W(N)$) is UNIVERSE 1 (SATURATION, $\gamma_h = 0$), NOT Universe 2!** Removing (i) the `N=1024` noisy sample denominator $\widehat{\mathbb{E}}[A_h]$ (replacing it with the exact theorem denominator $(h/N)^2 A_0$), (ii) the $(1 - h/N)^{-2\xi}$ bridge-pinning factor (which added $+0.13$ to raw $\beta_3$), and (iii) the `h >= 8` UV calibration bias (`h - 1` noise layers) gives:
   - $\gamma_h = -0.011 \pm 0.015$ (zero power-law braiding as $h/N \to 0$ at fixed $r_0/W(N)$),
   - $R_{\mathrm{exact}}(h/N)$ saturates cleanly at $R_\infty \approx 1.33\text{--}1.50$ ($A_-/A_+ \to 0.18\text{--}0.25$),
   - Bridge-corrected $p_3(h) \sim (h/N)^{0.758 \pm 0.012} = (h/N)^{1-\chi}$ $\implies$ **`j_3 = 3.14 ± 0.05 > 3`** (**TRUE**, unsigned route works; power-law braiding route is **FALSE**).
3. **`stars.tex` unsigned $p_h \lesssim q^3$ is EMPIRICALLY DEAD FALSE (`j_stars ≈ 2.1 << 3`), for a deep geometric reason.** A direct 2D spatial-support diagnostic on a fully equilibrated torus ($S=32, T_{\mathrm{burn}}=512$) shows that $\{J_\pi \ne 0\}$ does **not** live at isolated 0D triple junctions—it forms **1D ribbons of alternating `+` and `-` signs** along the 1D shocks of $H^{v_0}$ (codimension $< 1$, $p_{\mathrm{box}}(s) \sim s^{0.80\text{--}0.95}$), producing massive sign cancellation (`|J|/sgn ~ s^{-0.60}`, $\gamma_h \approx 0.33\text{--}0.38$). Also, `SUMMARY.md`'s sub-$\chi$ bounds (`0.224` in Area, `0.194` in Stars) are mathematically impossible in the continuum—any sharp bound $\frac{1-\gamma}{j+1}$ equals $\chi_{\mathrm{true}} \approx 0.2414$ identically.
4. **Can we beat $\chi < 1/4$? YES in principle, via TWO empirically true routes—but BOTH are razor-thin sharp-exponent problems (max possible margin $\Delta\chi = 0.2500 - 0.2414 = 0.0086$, or $+0.143$ in $j$ above $3.000$):**
   - **Route #1 (Cleanest mathematical target):** `triangles.tex` **WIDE ($\theta=0$) Eq. (3.11) + Corollary 1.1** — bounding the quadratic 9-passage-time gap $\mathbb{E}[\min(b_1 b_2, b_4^2, b_5^2)] \le s^{o(1)} (a(r)/a(n))^{3+\varepsilon}$ (no path tracing, no braiding needed, Corollary 1.1 already proved).
   - **Route #2:** `Area.md` **UNSIGNED ($a=0$, fixed $r_0 \sim W(N)$)** — bounding $p_3(h) \le h^{-\delta} q(h)^{3+\varepsilon}$.

---

## 1. Resolution of the Calibration Mystery (`chi = 0.273` vs `xi = 0.622`, `alpha_stars = 0.47` vs `0.39`)

### 1.1 Exact cause of `chi = 0.273` in `parabolic_area.cpp`
Pooling $a(h)$ and $W(h)$ across all four runs (`area_N128/256/512/1024.csv`: **10,100 independent samples** for $h \le 128$, **6,100** at $h=256$, **3,100** at $h=512$, **600** at $h=1024$) reveals two exact causes:

1. **Code-induced $h - 1$ noise-layer UV offset:** In `parabolic_area.cpp` lines 260–280, `dp_nxt[L*S + L]` at `rem = h` is recorded *before* adding layer `t`'s noise, and `t = N-1` (`rem = 1`) starts from deterministic `dp_cur = 0`. Thus **$T_1$ has 0 noise layers ($a(1) \equiv 0$)** and $T_h$ has only **$h - 1$ noise layers**. This creates a severe concave UV transient at small $h$:

| Doubling $h \to 2h$ | $N_{\mathrm{tot}}$ | $a_{\mathrm{pool}}(h)$ | $W_{\mathrm{pool}}(h)$ | $W/\sqrt{ha}$ | $\chi_{\mathrm{loc}}(h)$ | $\chi_{\mathrm{loc}}(h-1)$ | $\xi_{\mathrm{loc}}(h)$ | $2\xi_{\mathrm{loc}}-1$ |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| $2 \to 4$ | 10,100 | 0.6137 | 1.0276 | 0.9275 | **0.5985** | 0.3776 | 0.6362 | 0.2725 |
| $4 \to 8$ | 10,100 | 0.9293 | 1.5971 | 0.8284 | **0.3950** | 0.3232 | 0.6250 | 0.2500 |
| $8 \to 16$ | 10,100 | 1.2220 | 2.4632 | 0.7878 | **0.3210** | 0.2919 | 0.6240 | 0.2481 |
| $16 \to 32$ | 10,100 | 1.5265 | 3.7961 | 0.7681 | **0.3018** | 0.2881 | 0.6248 | 0.2495 |
| $32 \to 64$ | 10,100 | 1.8817 | 5.8535 | 0.7543 | **0.2559** | 0.2502 | 0.6216 | 0.2432 |
| $64 \to 128$ | 10,100 | 2.2469 | 9.0062 | 0.7510 | **0.2529** | 0.2501 | 0.6248 | 0.2496 |
| $128 \to 256$ | 6,100 | 2.6775 | 13.8877 | 0.7502 | **0.2656** | 0.2641 | 0.6180 | 0.2359 |
| $256 \to 512$ | 3,100 | 3.2186 | 21.3137 | 0.7425 | **0.2256** | 0.2250 | 0.6274 | 0.2547 |
| $512 \to 1024$ | 600 | 3.7634 | 32.9243 | 0.7500 | 0.2768 | 0.2764 | 0.5772 | 0.1544 |

2. **$+2.5\sigma$ upward fluctuation at $h = 1024$ (600 samples):** For $h \in [32, 512]$, $W/\sqrt{ha} = 0.750 \pm 0.004$ is flat to $0.5\%$, then plunges to $0.7189$ at $h=1024$ because $a(1024) = 4.559 \pm 0.132$ fluctuated high (from $W(1024) = 49.12$, true $a(1024) \approx 4.21$).
3. **Sliding-window pooled fits (excluding 600-sample $h = 1024$, so $N_{\mathrm{tot}} \ge 3100$ everywhere):**
   - $h \in [8, 512]$ (`analyze.py` window): $\chi_{\mathrm{WLS}} = 0.2733 \pm 0.0048$ (UV-biased!), $\xi_{\mathrm{WLS}} = 0.6213 \pm 0.0013$ ($2\xi-1 = 0.2426$).
   - $h \in [32, 512]$: $\chi_{\mathrm{OLS}} = 0.2516 \pm 0.0030$, $\xi_{\mathrm{WLS}} = 0.6207 \pm 0.0028$ ($2\xi-1 = 0.2414$).
   - $h \in [64, 512]$: **$\chi_{\mathrm{OLS}} = 0.2486 \pm 0.0050$**, **$\xi_{\mathrm{WLS}} = 0.6212 \pm 0.0053$** ($2\xi-1 = 0.2424$).
   - $h \in [128, 512]$: **$\chi_{\mathrm{OLS}} = 0.2484 \pm 0.0110$** ($a(512)/a(128) = 4^{0.2457}$).
   - Meanwhile $b(h) = 2\mathbb{E}[T_h] - \mathbb{E}[T_{2h}]$ still decays slowly ($\chi_b$: $0.379 \to 0.358 \to 0.312 \to 0.302 \to 0.285 \to 0.269$ from $h=8$ to $512$).
4. **Stars calibration (`stars_S128/S256/S256_v015`):** Excluding lattice $s \le 4$ (where $\alpha_{\mathrm{loc}} = 0.794 \to 0.628 \to 0.532$) and torus wrap $s \ge 48$, the continuum window $s \in [8, 32]$ gives:
   - `S128_v040` ($s \in [6, 24]$): $\alpha = 0.3985 \pm 0.0111$ ($\chi = 0.2488$),
   - `S256_v025` ($s \in [8, 32]$): $\alpha = 0.3989 \pm 0.0065$ ($\chi = 0.2491$; $s=16\to 32$: $\alpha=0.3807$, $\chi=0.2351$),
   - `S256_v015` ($s \in [8, 32]$): $\alpha = 0.4014 \pm 0.0074$ ($\chi = 0.2511$; $s=16\to 32$: $\alpha=0.3801$, $\chi=0.2347$).

**Takeaway:** The model is firmly in 2+1D KPZ ($\chi \approx 0.2414 = 7/29$, $\xi \approx 0.6207$, $\alpha \approx 0.3884$). Fitting $p_3$ directly against $q(h)$ over $h \in [8, N/4]$ cancels part of the UV bias, but **the dominant bias in `Area.md` was actually the bridge-pinning factor $(1 - h/N)^{-2\xi}$**, analyzed next.

---

## 2. Forensic Audit of `Area.md` — Bridge-Pinning Discovery & Universe 1 Saturation

### 2.1 Exact accounting identity & bridge-pinning factor
In `Area.md` (lines 27–50), the proof does **not** use Hölder's inequality: it uses a prescribed-disk event $G = \{\max_i |Z_i| \le K \sqrt{L}\, w(h)\}$ (with $\mathbb{E}[A_h \mathbf{1}_{G^c}] \le h^2 A/4$), where deterministically $|A_h| \le 4 R^2 \lesssim L\, w(h)^2 = L\, h q(h)$. Thus `Area.md` loses only a logarithm:
- Unsigned: $p_3(h) \ge c \frac{h}{L q(h)} \implies$ proving $p_3(h) \le h^{-\delta} q(h)^j$ gives $\kappa \le \frac{1}{j+1}$.
- With braiding $|\mathbb{E}[A_h]| \le h^\gamma \mathbb{E}[|A_h|]$: $\mathbb{E}[|A_h|\mathbf{1}_G] \ge \frac{1}{2} h^{2-\gamma} A \implies p_3(h) \ge c \frac{h^{1-\gamma}}{L q(h)} \implies \kappa \le \frac{1-\gamma}{j+1}$.

In `parabolic_area.cpp`, `W_h` is the **midpoint** RMS of a length-$h$ path (kinetic curvature $2/h$, effective length $h/4$), whereas $Z_i$ is the cut position at time $N - h$ of a length-$N$ geodesic (kinetic curvature $\frac{1}{2h} + \frac{1}{2(N-h)} = \frac{1}{2h(1-h/N)}$, effective length $h(1-h/N)$). Hence the true cut-plane variance ratio is:
$$\frac{W_{\mathrm{cut}}(h, N)^2}{W_{\mathrm{mid}}(h)^2} = \big(2(1 - h/N)\big)^{2\xi} \approx \big(2(1 - h/N)\big)^{1.241}.$$
Testing this prediction on `area_N512.csv` (2500 samples) **completely flattens** `cond_absA_over_W2` across **64x in $h$** ($h = 4 \to 256$):
- At $r_0/W(N) = 0.55$: raw $\mathbb{E}[|A_h|\mid E_3]/W_{\mathrm{mid}}(h)^2$ climbs from `4.04` ($h=256$) to `9.42` ($h=12$), while **$C_{\mathrm{cond}} := \mathbb{E}[|A_h|\mid E_3]/W_{\mathrm{cut}}(h,N)^2 = 4.00 \pm 0.10$** (`4.04, 4.00, 3.82, 3.84, 3.85, 3.73, 4.03, 4.17, 4.08, 4.10, 3.97, 3.95, 4.00`)!
- At $r_0/W(N) = 0.91$: $C_{\mathrm{cond}} = 4.1 \pm 0.2$ across $h = 4..128$.

**Consequences:**
1. **$\delta_{\mathrm{cond}} = 0.00 \pm 0.01$:** Conditioning on 3 disjoint paths $E_3$ does **not** widen the surviving triangle beyond $W_{\mathrm{cut}}(h, N)$.
2. **Exact accounting identity (verified to $1.6 \times 10^{-5}$ across all rows):**
   $$R_{\mathrm{exact}}(h/N) := \frac{\mathbb{E}[|A_h|]}{(h/N)^2 A_0} = C_{\mathrm{cond}} \cdot \frac{p_3(h)}{p_{\mathrm{area}}(h, N)}, \qquad p_{\mathrm{area}} := \frac{(h/N)^2 A_0}{W_{\mathrm{cut}}(h, N)^2} \propto \left(\frac{r_0}{W(N)}\right)^2 \frac{(h/N)^{1-\chi}}{(1-h/N)^{2\xi}}.$$
3. **Why raw $p_3 \sim h^{0.855\text{--}0.930}$ exceeded $1 - \chi = 0.759$:** Over $h/N \in [0.0156, 0.25]$, the bridge factor $(1 - h/N)^{-2\xi}$ increases by $1.43\times$, injecting an **artificial $+0.129$ slope** into raw $p_3(h)$! That same artifact is why `SUMMARY.md`'s `(1 - gamma)/(j3 + 1) = 0.224` fell impossibly below $\chi_{\mathrm{true}} = 0.2414$: with $C_{\mathrm{cond}} = O(1)$, the true exponents satisfy $\beta_3 = 1 - \chi - \gamma \implies \frac{1-\gamma}{j_3 + 1} \equiv \chi_{\mathrm{true}} = 0.2414$ identically!

### 2.2 Exact denominator $h^2 A_0$ eliminates the `N=1024` noise & reveals 4-way collapse
Replacing the noisy sample denominator $\widehat{\mathbb{E}}[A_h]$ with the exact theoretical $\mathbb{E}[A_h] \equiv (h/N)^2 A_0$ kills the `N=1024` small-$h$ explosions (`14.75` and `7.68` drop to `0.72` and `0.71`, simply reflecting 600-sample scarcity!) and reveals a clean 4-way collapse across $N = 128, 256, 512, 1024$ at matched $r_0/W(N)$.

Pooled across all four $N$ (weighted by $1/\mathrm{rel\_SE}(p_3)^2$):
- **`r0/W ~ 0.30`:**
  - $h/N = 0.25 \to 0.0156$: $p_3/p_{\mathrm{area}}$ is dead flat (`0.363 -> 0.386 -> 0.366 -> 0.372 -> 0.357`, slope $+0.007 \pm 0.014$); $R_{\mathrm{exact}}$ saturates at **`1.47–1.55`** ($A_-/A_+ \to 0.24\text{--}0.27$).
- **`r0/W ~ 0.55`:**
  - $h/N = 0.0625 \to 0.0156$: $R_{\mathrm{exact}}$ saturates at **`1.36–1.42`** (`1.386, 1.388, 1.424, 1.390, 1.360`), $A_-/A_+ \to 0.17\text{--}0.19$.
- **`r0/W ~ 0.93`:**
  - $h/N = 0.125 \to 0.0078$ (4 doublings!): $p_3/p_{\mathrm{area}}$ is dead flat at **`0.308`** (`0.300, 0.304, 0.301, 0.305, 0.310, 0.314, 0.313, 0.285, 0.309`); $R_{\mathrm{exact}}$ saturates at **`1.30–1.36`**.
- **`r0/W ~ 1.45`:**
  - $h/N = 0.0625 \to 0.0078$: $p_3/p_{\mathrm{area}}$ is flat at **`0.285`**; $R_{\mathrm{exact}}$ saturates at **`1.20–1.29`**.

### 2.3 Separating $(h/N)$ vs $(r_0/W(N))$ — Definitive 2-Variable WLS
Why did `j3` drift downward with $r_0/W(N)$ (`3.34 -> 3.10 -> 3.08 -> 2.91 -> 2.60`) in `SUMMARY.md`? Two reasons: (i) at $r_0/W = 1.45, 2.03$, $p_3$ reaches $0.40\text{--}0.92$ at $h/N = 0.25\text{--}0.50$ (saturating near 1!), depressing the power-law slope; (ii) at large $r_0/W$, $R_{\mathrm{exact}}$ is still crossing over from deterministic ($1.05$) toward its braided plateau ($1.35\text{--}1.50$).

Running 2-variable WLS on `log(p3/p_th)` and `log(R_ex)` vs `log(N/h)` and `log(W/r0)` (where $p_{\mathrm{th}} = 4 (r_0/W)^2 (h/N)^{2-2\xi} / (2(1-h/N))^{2\xi}$) cleanly separates the two axes:

| Clean Continuum Subset | $n$ | $\gamma_h$ on $p_3/p_{\mathrm{th}}$ | $\gamma_h$ on $R_{\mathrm{ex}}$ | $\eta_{r_0}$ on $p_3/p_{\mathrm{th}}$ | Implied WIDE $j_3$ ($a=0$) |
|---|---:|---:|---:|---:|---:|
| $N\le 1024, h\ge 16, p<0.25$ | 71 | $+0.0007 \pm 0.0122$ | $+0.0284 \pm 0.0145$ | $+0.1519 \pm 0.0140$ | **$3.141 \pm 0.051$** |
| $N\le 512, h\ge 8, p_3 < 0.05$ (dilute) | 64 | $-0.0018 \pm 0.0115$ | $+0.0464 \pm 0.0138$ | $+0.1457 \pm 0.0152$ | **$3.150 \pm 0.048$** |
| $N\le 1024, h\ge 16, p_3 < 0.05$ (dilute) | 62 | $-0.0114 \pm 0.0145$ | $+0.0111 \pm 0.0177$ | $+0.1302 \pm 0.0177$ | **$3.190 \pm 0.060$** |
| $N\le 512, h\ge 8, p_3 < 0.02$ (ultra-dilute) | 44 | $-0.0022 \pm 0.0190$ | $+0.0425 \pm 0.0250$ | $+0.1230 \pm 0.0300$ | **$3.151 \pm 0.079$** |

Even more strikingly, at fixed $N=512, h=16$ ($h/N=0.0312$), `p3/p_th` across $r_0/W = 0.55, 0.30, 0.15$ is **`0.3599, 0.3591, 0.3556`** (already saturating below $r_0/W \le 0.55$!), while `A-/A+` edges slowly up (`0.204 -> 0.234 -> 0.274`). Thus:
- **At fixed $r_0/W(N)$ ($a=0$):** **Universe 1 (saturation, $\gamma_h = 0$) is confirmed!** Bridge-corrected $p_3(h) \sim (h/N)^{0.758 \pm 0.012} = (h/N)^{1-\chi}$, so **$j_3 = 3.14 \pm 0.05 > 3$** IS empirically **TRUE**, while power-law braiding cancellation ($\gamma_h > 0$) is **FALSE**.
- **For $k$-path exponents at $N=512$ ($r_0/W = 0.55\text{--}0.91$, bridge-corrected):**
  - $p_2 \sim h^{0.29\text{--}0.30}$ ($j_2 \approx 1.22$),
  - $p_3 \sim h^{0.71\text{--}0.76}$ ($j_3 \approx 3.0\text{--}3.14$),
  - $p_4 \sim h^{1.17\text{--}1.33}$ ($j_4 \approx 4.9\text{--}5.5$).
  Notice $p_3 / p_2 \sim h^{0.45} \approx q^{1.86}$ (conditional on 2 paths surviving, the 3rd path is substantially rarer than $p_2 \sim h^{0.30}$, though still weaker than $p_2^2 \sim h^{0.60}$).

---

## 3. Forensic Audit of `stars.tex` — Why `j_stars ≈ 2.1` and `gamma_s ≈ 0.60`

### 3.1 Scale hierarchy in Scott's runs vs `stars.tex` Prop. 6.1 / §6.2
For three Busemann directions with tilt $v$, the separation time $t^*(v)$ where $2 v t^* = W(t^*) \approx 0.685 (t^*)^{0.6205}$ and spatial scale $s^*(v) = W(t^*(v))$ are:
- `stars_S128` ($S=128, T=800, v=0.040$): $t^* = 288$, $s^* = 23.0$, $W(T) = 43.4$ ($T/t^* = 2.78$, $2vT/W(T) = 1.47$).
- `stars_S256` ($S=256, T=2000, v=0.025$): $t^* = 994$, $s^* = 49.7$, $W(T) = 76.7$ ($T/t^* = 2.01$, $2vT/W(T) = 1.30$).
- `stars_S256_v015` ($S=256, T=3000, v=0.015$): $t^* = 3818$, $s^* = 114.5$, $W(T) = 98.6$ (**$T/t^* = 0.79 < 1$**, $2vT/W(T) = 0.91$).

Because $T_{\mathrm{burn}} \lesssim 2.8 t^*(v)$ (and $< t^*(v)$ for `v=0.015`), $\mathbb{E}[|J|] / (v^2 W(T)^2)$ collapses across all three runs onto $0.88 (s / W(T))^{1.39}$ (giving $|J|/\mathrm{sgn} \approx 0.88 (W(T)/s)^{0.61}$, i.e. $\gamma_s \approx 1 - \alpha \approx 0.61$).

### 3.2 Crucial micro-diagnostic: Is this a finite-$T_{\mathrm{burn}}$ artifact, a `1e-13` fp bug, or TRUE `stars.tex` geometry?
We ran a direct micro-diagnostic on $S = 32$ at both $T_{\mathrm{burn}} = 128$ and **fully equilibrated** $T_{\mathrm{burn}} = 512 \gg S^{1/\xi} \approx 265$ across $v = 0.05, 0.10, 0.25$, testing thresholds `1e-13`, `1e-9`, `1e-5` and printing the 2D spatial support of $\{J_\pi \ne 0\}$:
1. **Not a `1e-13` threshold bug:** `p_tri` at `1e-13`, `1e-9`, and `1e-5` agreed to 4 digits (`0.03548, 0.03548, 0.03540`).
2. **Not merely a finite-$T$ artifact—it is the TRUE geometry of `stars.tex` §6.2!** Even at $T_{\mathrm{burn}} = 512$ (fully stationary), `p_tri(s)` still scaled as $s^{0.95}$ and `|J|/sgn` grew cleanly as $s \to 1$ (`1.13 -> 1.55 -> 2.00 -> 2.65`, $J_-/J_+ \to 0.45$).
3. **The 2D spatial map exposes the exact mechanism:** The sites where $J_\pi \ne 0$ (which by `stars.tex` §6.2 rigorously possess 3 pairwise-disjoint backward rays!) do **NOT** form isolated 0D points—they form **continuous 1-dimensional ribbons of alternating `+` and `-` signs (`+ - + - + -`)** running along the 1D shocks of $H^{v_0}$!
   - **Why `stars.tex` differs drastically from `Area.md`:** `Area.md` fixes the starting times $b = (0, 0)$ (NO price search). `stars.tex` §6.1/§6.2 existentially quantifies over **all** prices $b \in \mathbb{R}^2$ (`J_pi != 0` means *there exists* $b$ giving 3 disjoint rays). Allowing arbitrary $b$ activates a dense cascade of sub-trees along every 1D shock, giving the 3-star set codimension $< 1$ ($p_{\mathrm{box}}(s) \sim s^{0.80\text{--}0.95}$, i.e. $\dim \approx 1.05\text{--}1.20 > 2\alpha = 0.78$, consistent with Corollary 4.1's *lower* bound $\ge 2\alpha$!), so **$j_{\mathrm{stars}} \approx 2.1\text{--}2.3 \ll 3$**!
   - Simultaneously, the alternating `+ -` signs along those 1D ribbons cancel almost completely, causing $|J|/\mathrm{sgn} \sim (s^*(v)/s)^{1-\alpha} = 1/u \sim s^{-0.60}$ ($\gamma_h \approx 0.33\text{--}0.38$).
4. **Why `analyze.py` printed `(1 - gamma_h)/(j_stars + 1) = 0.194 < chi_true = 0.241`:** On a discrete lattice, shocks jump discontinuously across 1 pixel, so $\mathbb{E}[|J|\mid \mathrm{nz}]/q_{\mathrm{stat}}(s)^2$ *rose* as $s \to 0$ (`0.088` at $s=32$ $\to$ `0.652` at $s=1$), violating the continuum upper bound $|J| \le C q_{\mathrm{stat}}(s)^2$. Using $\mathbb{E}[|J|]/q^2$ directly at $s=16\to 32$ gives $j_{\mathrm{eff}} = 1.67$ and $(1 - 0.373)/(1.67 + 1) = 0.2348 \equiv \chi_{\mathrm{loc}} = 0.2347$.

**Verdict on `stars.tex`:**
- **Unsigned `stars.tex` ($p_h \lesssim q^3$): EMPIRICALLY FALSE (`j_stars ≈ 2.1 << 3`).** Note also that Proposition 6.1 (§6.1) uses the *positive* lexicographic measure $\mu \ge 0$, which cannot even access the sign cancellation of $J_\pi$.
- **Signed `stars.tex` §6.2:** Huge real sign cancellation ($\gamma_h \approx 0.33\text{--}0.38$), but asymptotically $j_{\mathrm{stars}} \approx (1 - \chi - \gamma_h)/\chi \approx 1.6\text{--}1.8$, so $(1-\gamma_h)/(j_{\mathrm{stars}}+1) = \chi_{\mathrm{true}} = 0.2414$ still requires proving *both* a sharp $\gamma_h$ and a sharp $j_{\mathrm{stars}}$ with $< 0.0086$ total loss.

---

## 4. Forensic Audit of `triangles.tex` — Exposing Two Bugs & Finding the Cleanest True Route

### 4.1 Bug #1: `a_eff(ry)` saturation inflated `j_clip` from `~3.0` to `3.96`
In `parabolic_triangles.cpp` lines 238–246, `a_eff(ry)` is computed as $\mathrm{std}(\frac{1}{2}(T(x_0, x_0+2r_y) - T(x_0, x_0-2r_y)))$. Once $2 r_y \gtrsim W(N)$ (i.e. $r_y \ge 8$ at $N=256$, where $W(256)=21.3$), the two endpoints decorrelate and `a_eff(ry)` **saturates at $a(N)/\sqrt{2}$**!
- Local doubling slope `alpha_eff` collapses from `0.463 -> 0.389 -> 0.345 -> 0.277 -> 0.244 -> 0.217 -> 0.162 -> 0.137`, giving window average **`0.2651`** instead of true $\alpha = \mathbf{0.3884}$!
- Dividing by the saturated `q_eff` inflated `j_clip` by **$0.3884 / 0.2651 = 1.47\times$**, producing a **mathematically impossible** `3.955`: by `triangles.tex` Theorem A (already proved!), $\mathbb{E}[\min(1, \Gamma_+/a(r))] \ge c p/L^4 \sim q(r)^{(1-\chi)/\chi}$, so asymptotic $j_{\mathrm{clip}}$ **cannot exceed $(1-\chi)/\chi = 3.143$**!

### 4.2 Bug #2: `tri_N128_narrow` did not test the narrow ($\theta=1$, $j > 8$) regime
`triangles.tex` Corollary 1.1 ($\theta = 1$, threshold $j > 8$) requires **$d_{\mathrm{src}} = W_r$ varying together with $r_y$** (and Eq. (1.3) requires $W_r \le d_{\mathrm{src}}$). `tri_N128_narrow` held `d_src = 3` **fixed** while sweeping `ry = 1..24`, violating $W_r \le d$ for all `ry >= 4`. By time-reversal, sweeping the larger end `ry` at fixed small `d_src = 3` measures $\mathbb{E}[\Gamma_+] \propto r_y^{1.84}$ (same $r_0^{1.84}$ as `Area.md`!), so $\mathbb{E}[\Gamma_+]/a_{\mathrm{true}}(r_y) \sim r_y^{1.84 - 0.39} = r_y^{1.45}$ (divided by buggy `alpha_eff = 0.26` $\to$ `7.01`).

### 4.3 What the UNBIASED `triangles.tex` WIDE ($\theta=0$) data actually proves
Using the **100%-`a_eff`-independent observable $\mathbb{E}[\Gamma_+]/a(N)$** and dimensionless $\rho = 2 r_y / W(N)$ (where `N=128` and `N=256` collapse cleanly, Theorem A's lower bound is $\rho^{2-2\alpha} = \rho^{1.2232}$, and the $\chi < 1/4$ threshold $j=3$ is $\rho^{3\alpha} = \rho^{1.1652}$):

- **`tri_N128_wide` ($r_y \in [2, 8]$):**
  - $\mathbb{P}(\Gamma > 0) \sim \rho^{0.881 \pm 0.024} \implies j_{\mathrm{prob}} = 2.27$ (**FALSE**),
  - $\mathbb{E}[\Gamma_+]/a(N) \sim \rho^{1.537 \pm 0.004} \implies \mathbb{E}[\Gamma_+]/a_{\mathrm{true}}(r) \sim \rho^{1.149} \implies$ **`j_unclip = 2.958`**.
- **`tri_N256_wide` ($r_y \in [2, 12]$):**
  - $\mathbb{P}(\Gamma > 0) \sim \rho^{0.940 \pm 0.016} \implies j_{\mathrm{prob}} = 2.42$ (**FALSE**),
  - $\mathbb{E}[\Gamma_+ \mid \Gamma > 0] \sim \rho^{0.639}$ — decays **$\rho^{+0.251}$ faster** than $a(r) \sim \rho^{0.388}$!
  - $\mathbb{E}[\Gamma_+]/a(N) \sim \rho^{1.578 \pm 0.026} \implies \mathbb{E}[\Gamma_+]/a_{\mathrm{true}}(r) \sim \rho^{1.190 \pm 0.026} \implies$ **`j_unclip = 3.064 ± 0.067`** (climbing monotonically from `2.96` at $N=128$ to `3.06` at $N=256$, heading straight toward Theorem A's exact ceiling **`3.143 > 3`**!).
- **Crucial theorem check (`triangles.tex` Corollary 1.1 & Eq. (3.11)):**
  - Corollary 1.1 **DOES rigorously close $\kappa \le \frac{1}{j+1} < 1/4$ from WIDE ($\theta = 0$) $j > 3$ alone** (narrow $j > 8$ is NOT required!).
  - Furthermore, Eq. (3.11) (lines 400–408 of `triangles.tex`) proves that Corollary 1.1 holds with the **strictly smaller quadratic observable**:
    $$\mathbb{E}\big[\min(b_1 b_2, b_4^2, b_5^2)\big] \ge \frac{c p}{L^4}, \qquad b_\pi := \min\left(1, \frac{(g_\pi)_+}{a(r)}\right).$$
    Because $\Gamma_+/a(r)$ conditioned on $\Gamma > 0$ already decays as $\rho^{0.25}$, squaring the margin via $b_1 b_2$ pushes the empirical exponent even more cleanly up to the Theorem A ceiling $3.143 > 3$!
  - Also `P(one odd perm)/P(id) = P_odd/(3 P(G>0))` stays at `0.15–0.24`, matching `Area.md`'s Universe 1 saturation.

---

## 5. Master Verdict Table & Concrete Recommendations for Scott

### 5.1 Verdict across all routes to $\chi < 1/4$

| Route & Inequality | Threshold for $\chi < 1/4$ | Unbiased Empirical Value | Empirically True? | Max Possible Margin (at $\chi=7/29$) |
|---|---:|---:|---|---|
| **`triangles.tex` wide ($\theta=0$) Eq. (3.11) / `E[clip]`** | $j > 3$ | $j_{\mathrm{unclip}} = 3.06 \pm 0.07$ ($N=256$, $\uparrow$ from $2.96$ at $128$) | **YES (TRUE)** | $3.143 - 3 = +0.143$ ($\Delta\chi = 0.0086$) |
| **`Area.md` wide ($a=0$) unsigned $p_3 \lesssim q^j$** | $j > 3$ | $j_3 = 3.14 \pm 0.05$ (bridge-corrected, dilute) | **YES (TRUE)** | $3.143 - 3 = +0.143$ ($\Delta\chi = 0.0086$) |
| **`Area.md` wide ($a=0$) braiding $|\mathbb{E}A_h| \le h^\gamma \mathbb{E}|A_h|$** | $\gamma > 0.035$ | $\gamma_h = 0.00 \pm 0.015$ (saturates $R_\infty \approx 1.33\text{--}1.50$) | **NO (FALSE)** | — |
| **`stars.tex` unsigned $p_h \lesssim q^j$** | $j > 3$ | $j_{\mathrm{stars}} \approx 2.1\text{--}2.3$ (1D shock ribbons!) | **NO (FALSE)** | — |
| **`stars.tex` §6.2 signed $J_\pi$ braiding** | $\frac{1-\gamma_h}{j+1} < \frac{1}{4}$ | $\gamma_h \approx 0.33\text{--}0.38$, $j_{\mathrm{eff}} \approx 1.67$ | **MARGINAL** | $\Delta\chi = 0.0086$ (needs BOTH sharp) |
| **`triangles.tex` wide $\mathbb{P}(\Gamma > 0) \lesssim q^j$** | $j > 3$ | $j_{\mathrm{prob}} = 2.42 \pm 0.04$ | **NO (FALSE)** | — |
| **`triangles.tex` / `Area.md` narrow ($\theta=a=1$)** | $j > 8$ | `tri` untested (bug); `Area` $j_{\mathrm{narrow}} \approx 7.9\text{--}8.2$ | **UNTESTED / BORDERLINE** | $8.286 - 8 = +0.286$ |

### 5.2 Single sharpest mathematical lemma to try to prove right now
**Target Lemma (`triangles.tex` Eq. (3.11) in the wide regime $d = W_n$):**
For $x_i$ at separation $d = W_n$ and any $y_i$ in the cap $|y_i - re| \le C\sqrt{L}\, W_r$, $|y_i - y_j| \ge W_r$, prove
$$\mathbb{E}\big[\min(b_1 b_2, b_4^2, b_5^2)\big] \le s^{o(1)} \left(\frac{a(r)}{a(n)}\right)^{3+\varepsilon} \qquad \text{(for some }\varepsilon > 0\text{)},$$
where $b_\pi = \min(1, (g_\pi)_+/a(r))$ are the clipped transposition/3-cycle matching gaps of the $3 \times 3$ matrix $T(x_i, y_j)$.

**Why this beats every other route:**
1. Empirically **TRUE**, with NO braiding/sign-cancellation required (Universe 1!).
2. `triangles.tex` Corollary 1.1 + Eq. (3.11) **already close $\kappa \le \frac{1}{j+1} < 1/4$ rigorously** from this single estimate.
3. Purely a **9-passage-time finite-annulus matrix inequality**—no geodesic tracing, no disk cutoff $G$, no continuum limit uniqueness, no infinite Busemann rays.
4. **Honest strategic caution:** Because true $\chi \approx 0.2414$, *every* Area/Stars/Triangles route has at most $0.0086$ margin below $1/4$ ($j_{\max} = 3.143$ vs $3.000$). Any proof must therefore be sharp to within $0.14$ in $j$—which means soft perturbation/counting bounds (like `Braids`'s $\chi < 1/3 - \varepsilon$) will not suffice unless the exponent is locked structurally above $3$ (note that in `Area.md`, $p_2 \sim q^{1.22}$ already has $p_2^3 \sim q^{3.66} \ll q^3$, so a sharp 3-path non-coalescence / BK-type or resampling decoupling bound on the $3\times 3$ gap matrix is the right shape to hunt for!).

### 5.3 Concrete follow-up numerics for Scott
1. **Finish `area_N1024_s3000` (already running) & patch `analyze.py`:** Replace `E_absA_over_EA` with `R_exact = E_absA_over_EA * E_A_over_h2A` (exact denominator $h^2 A_0$), multiply $p_3$ by $(2(1-h/N))^{2\xi}$ (bridge correction), and start calibration fits at $h \ge 32$. This will lock down Universe 1 saturation at $h/N = 0.0078$ and remove the 600-sample $a(1024)$ outlier.
2. **Run a fixed `parabolic_triangles` v2 (`N=256, 512`, 3000 samples):**
   - Replace saturating `a_eff(ry)` with true pooled calibration $a(r)$ where $W(r) = 2 r_y$;
   - Record **Eq. (3.11)'s $\mathbb{E}[\min(b_1 b_2, b_4^2, b_5^2)]$** directly alongside $\mathbb{E}[\min(1, \Gamma_+/a(r))]$;
   - Add a **true narrow ($\theta=1$)** run with **$d_{\mathrm{src}} = r_y$ coupled** (varying together!) to finally test whether $j_{\mathrm{narrow}} > 8$ holds cleanly.
3. **Skip further unsigned `parabolic_stars` runs** hoping for $j_{\mathrm{stars}} > 3$—that hypothesis is refuted. Only revisit `parabolic_stars` if actively pursuing a signed §6.2 cancellation proof (in which case use $S=256, T_{\mathrm{burn}} \ge 5000, v = 0.04$ so $T_{\mathrm{burn}} \gg t^*(v)$).
4. **Add Track 15's conditional 3rd-path survival $p_3/p_2$** (already computable from the existing `area` CSVs: $p_3/p_2 \sim h^{0.45} \approx q^{1.86}$) and $p_{\mathrm{surv}}$ only if pursuing the `Area.md` unsigned geodesic proof.

---

## 6. Follow-Up v2 Addendum (`fpp3d-numerics-results`, Commit `3817493`)

All follow-up runs specified in [`../fpp3d-numerics/FOLLOWUP_PLAN.md`](../fpp3d-numerics/FOLLOWUP_PLAN.md) (`parabolic_triangles_v2.cpp` with exact self-calibration before `w_layer`, `analyze_v2.py`, wide $N = 128, 256, 512$, `d_src = 11`, coupled narrow $N = 128, 256$, and 3000-sample `area_N1024_s3000.csv`) completed on the M5 Max and were pushed to branch `fpp3d-numerics-results` at commit `3817493`. Combined with Round 5B's three analytical attacks ([`round5b-chi-below-quarter/00-SYNTHESIS.md`](round5b-chi-below-quarter/00-SYNTHESIS.md)), they cleanly close the empirical chapter on $\chi < 1/4$:

1. **Wide ($\theta = 0$) Eq. (3.11) Clears $j_{\mathrm{vol}} > 3$ at $N = 512$ and Saturates Theorem A:**
   - On $\rho \in [0.10, 0.70]$, $j_{\mathrm{vol}}$ rises monotonically across $N$: `2.47 ± 0.19` ($N=128$) $\to$ `2.83 ± 0.14` ($N=256$; `3.00 ± 0.06` at `d_src = 11`) $\to$ **`3.06 ± 0.03`** ($N=512$, local doubling slopes `3.03, 3.10, 3.05`), even though the small-$r_{\mathrm{eff}}$ UV transient ($\alpha_{\mathrm{true}} = 0.424$ vs continuum $0.389$) biases $j_{\mathrm{vol}}$ slightly low.
   - $j_{\mathrm{prob}}$ stays flat at `2.21–2.32`, confirming Round 5B's verdict that pure disjointness never reaches $3$ and conditional gap collapse provides the lift.
   - Calibration-free $\mathbb{E}[Q_{\mathrm{unclip}}]/(a(N)^2 \rho^2)$ is **dead flat at `0.285 ± 0.01`** across a full decade of $\rho \in [0.24, 1.92]$ at $N = 512$ (`ry = 4..32`); the apparent $s_{\mathrm{vu}} = 2.21 > 2$ in `SUMMARY_v2.md` comes purely from a small-lattice dip at `ry = 1..3` (`r_eff = 6..34`: `0.201 -> 0.234 -> 0.280`) before locking onto the exact Theorem A plateau.

2. **Coupled Narrow ($\theta = 1$, `d_src = ry`) Also Saturates Theorem A ($j_{\max} = 2/\chi \approx 8.286$):**
   - Calibration-free $\mathbb{E}[Q_{\mathrm{unclip}}^{\mathrm{narrow}}]/(a(N)^2 \rho^4)$ is **dead flat at `0.066 ± 0.004`** across both $N = 128$ (`0.0648 -> 0.0691 -> 0.0663 -> 0.0683 -> 0.0722`) and $N = 256$ (`0.0655 -> 0.0675 -> 0.0597 -> 0.0639 -> 0.0664`), confirming $\mathbb{E}[Q_{\mathrm{vol}}^{\mathrm{narrow}}] \asymp (r/N)^2 = q^{2/\chi}$ (the same $3.4\%$ relative margin above $8$ as wide has above $3$).
   - The raw $j_{\mathrm{vol}} = 6.8\text{--}7.6$ reported in `SUMMARY_v2.md` is purely the small-$r_{\mathrm{eff}}$ calibration denominator: the calibration-free slope vs $\rho$ is `3.2–3.5` (matching continuum $2/\xi = 3.222$), depressed when divided by UV-inflated $\alpha_{\mathrm{loc}} = 0.42\text{--}0.45$ (`3.22/0.435 ≈ 7.4` vs continuum `3.22/0.389 = 8.28`).

3. **`Area.md` at $N = 1024$ (3000 samples) Re-Opens Weak 3-Path Braiding ($\gamma_{\mathrm{braid}} \approx 0.075$):**
   - While signed area $\mathbb{E}[A_h]/((h/N)^2 A_0)$ remains flat at `1.00`, the unsigned/signed braiding ratio $\mathbb{E}[|A_h|]/\mathbb{E}[A_h] = (1 + A_-/A_+)/(1 - A_-/A_+)$ collapses cleanly across $N = 256, 512, 1024$ at $r_0/W(N) \approx 0.90$ and climbs monotonically every doubling from `1.081` ($h/N = 1/2$, $p_{\mathrm{neg}}/p_3 = 0.100$) to `1.490` ($h/N = 1/64$, $p_{\mathrm{neg}}/p_3 = 0.240$, $A_-/A_+ = 0.197$), giving $\gamma_{\mathrm{braid}} \approx 0.07\text{--}0.08$ (with only $h = 8$ pausing at `1.469` inside statistical error).
   - Under the exact identity $\chi + \beta_3 + \gamma_{\mathrm{braid}} = 1$, this explains why `Area.md`'s 3-path survival exponent at $N = 1024$ drops to $\beta_3/\chi \approx 2.69\text{--}2.89 < 3$: `Area.md` splits $1 - \chi$ between 3-path non-coalescence ($\beta_3$) and 3-path orientation braiding ($\gamma_{\mathrm{braid}}$), whereas positive-orientation `triangles.tex` wide Eq. (3.11) saturates the full $1 - \chi$ ($j_{\mathrm{vol}} \to 3.143$).

4. **Status of the $\chi < 1/4$ Campaign:** Both the empirical testing and the soft analytical avenue (`triangles.tex` / `Area.md` / `stars.tex`) are **functionally closed** (see [`round5b-chi-below-quarter/00-SYNTHESIS.md`](round5b-chi-below-quarter/00-SYNTHESIS.md)). No further `parabolic_triangles` or `parabolic_area` runs are needed; any future proof of $\chi < 1/4$ requires either an analytic upper-comparison to a correlated finite-port RG cascade (with CAP certification of $r_* < 2^{1/4}$) or a min-plus bootstrap SDP quantitatively encoding transverse short-range spatial independence `(A3)`.

---
*Forensic scripts & full tabular outputs archived in the Track 28 analysis log (`forensic_audit.py`, `forensic_deep2.py`, `forensic_deep3.py`, `forensic_deep4.py`, `check_stars_mechanism.py`), supplemented by the `3817493` v2 forensic readout.*
