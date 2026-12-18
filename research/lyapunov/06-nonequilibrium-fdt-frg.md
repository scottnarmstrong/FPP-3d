## Report: Non-Equilibrium FDT, Functional RG ($c$-Theorem Analogs) & Effective Coupling

### Crisp Verdict
**NO surviving Lyapunov functional** emerges from non-equilibrium FDT, functional RG ($c$-theorem / Wetterich / entropic $c$-theorem), or effective couplings — **neither** on the space $\mathcal{S}_{\mathrm{local}}$ of local unit-normalized sheets **nor** (by any known finite-scale mechanism) inside the pure black-noise subspace $\mathcal{R}_{\mathrm{black}}$.

The angle does, however, produce:
1. **Four structural no-go theorems** explaining *why* $c$-theorems, effective couplings, spectral functionals, and irreversibility functionals fail — directly integrating both the sibling agent's $Q^{\mathrm{hom}} = D^{\mathrm{PP}}$ and a **time-continuous** homoclinic partner $D^{\mathrm{GDL}}$;
2. **Exact RG power-counting diagnosis of what changes inside $\mathcal{R}_{\mathrm{black}}$**: restricting to spatially local pure black noises kills *every* known relevant/unstable mode of the KPZ fixed point ($y_{\mathrm{GDL}} = 2-3\alpha > 0$ and $y_{\mathrm{PP}} = z+d > 0$), leaving only irrelevant local operators ($y < 0$), **but** "zero first chaos" is a $T$-invariant UV ($h \downarrow 0$) constraint rather than a one-step dissipative inequality;
3. **Exact zero-temperature Box-1 FDT balance & cohomological formula** for $\chi$ via zero-mode nonlinear amplification $\Lambda(Q)$ of the `flux-v1` prediction operator $\mathsf{T}_1$.

---

### 1. Surviving Candidates (Lyapunov vs. Exact Cohomological Identities)
- **Surviving Lyapunov functionals:** **NONE.**
- **Exact structural / cohomological identities surviving on $\mathcal{R}$ (not Lyapunov):**
  1. **Exact zero-$T$ Box-1 scale-by-scale balance** (from `flux-v1` $H^0_1 - H^0_0 = -B_1(H^0_0) + \tilde{\eta}_1$, using conditional orthogonality $\tilde{\eta}_1 \perp \mathcal{F}_0$): for every $Q \in \mathcal{R}$ and $k \neq 0$,
     $$2\,\mathrm{Re}\,\mathbb{E}\big[\widehat{H^0_0}(-k)\widehat{B_1(H^0_0)}(k)\big] = \widehat{C_Q^{(0)}}(k) + \mathbb{E}\big[|\widehat{B_1(H^0_0)}(k)|^2\big] = \mathbb{E}\big[|\widehat{H^0_1}(k) - \widehat{H^0_0}(k)|^2\big],$$
     where $C_Q^{(0)}(z) = \mathbb{E}[\tilde{\eta}_1(0,0)\tilde{\eta}_1(0,z)] \ge 0$ (`flux.tex` Lemma 4.3). Unlike finite-$\nu_0$ Box 1 (`2611.26166`), at $T=0$ bare $\nu_0=0$ and $B_1(H^0_0)$ combines effective dissipation and quadratic nonlinearity; the LHS is strictly positive even in $d=1$.
  2. **Exact martingale-orthogonality RG identity for $D_{\mathrm{eff}}(Q) := \widehat{C_Q^{(0)}}(0) = \int_{\mathbb{R}^d} C_Q^{(0)}(z)\,dz > 0$:**
     Decomposing the 2-step innovation orthogonally as $(1-\mathbb{E}_0)H^0_2 = (1-\mathbb{E}_1)H^0_2 + (\mathbb{E}_1-\mathbb{E}_0)H^0_2$ with $\mathbb{E}_1 H^0_2 = \mathsf{T}_1(H^0_1)$ gives, with $\mathcal{I}(X) := \int_{\mathbb{R}^d}\mathrm{Cov}(X(0), X(z))\,dz$,
     $$\frac{D_{\mathrm{eff}}(TQ)}{D_{\mathrm{eff}}(Q)} = \frac{\Lambda(Q)}{2^{d/2}\,r(Q)^{2+d/2}}, \qquad \Lambda(Q) := 1 + \frac{\mathcal{I}\big((1-\mathbb{E}_0)\mathsf{T}_1(H^0_1)\big)}{\mathcal{I}\big((1-\mathbb{E}_0)H^0_1\big)} > 1.$$
     Since $D_{\mathrm{eff}}(Q)$ is uniformly bounded above and away from $0$ on $\mathcal{R}$, in $d=2$:
     $$3\log_2 r(Q) + \big(\log_2 D_{\mathrm{eff}}(TQ) - \log_2 D_{\mathrm{eff}}(Q)\big) = \log_2 \Lambda(Q) - 1.$$
     Thus $\frac{1}{3}(\log_2\Lambda(Q)-1)$ is **cohomologous** to $\log_2 r(Q)$ (interpreting $\chi > 0$ as strict zero-mode nonlinear amplification $\Lambda(Q) > 2$ by $\mathsf{T}_1$, vs. $\Lambda = 2$ for linear heat smoothing; $\chi=7/29 \iff \Lambda_* = 2^{50/29} \approx 3.304$).
  3. **Exact 1+1D FDT coboundary (explaining why 1+1D works without a Lyapunov functional):**
     Since $H^0_{TQ}(x) \overset{\mathrm{law}}{=} r(Q)^{-1}(H^0_Q(\sqrt{2r(Q)}\,x) - H^0_Q(0))$, the variogram $V_Q(x) = \frac{1}{2}\mathbb{E}[(H^0_Q(x)-H^0_Q(0))^2]$ obeys $\log_2 V_{TQ}(1) - \log_2 V_Q(1) = \alpha_{\mathrm{loc}}(Q) - (2-\alpha_{\mathrm{loc}}(Q))\log_2 r(Q)$. In $d=1$, exact FDT ($H^0$ Brownian $\implies \alpha_{\mathrm{loc}} \equiv 1/2$) gives an **exact coboundary** $\log_2 r(Q) + \frac{2}{3}(\log_2 V_{TQ}(1) - \log_2 V_Q(1)) = \frac{1}{3}$, forcing $\kappa_-=\kappa_+=1/3$. In $d=2$, $\alpha_{\mathrm{loc}}(Q)$ is not fixed, so this yields only $\chi = \alpha/(2-\alpha)$.

---

### 2. Refuted Candidates & Exact Obstructions

#### A. Companion Time-Continuous Homoclinic Orbit $D^{\mathrm{GDL}}$ Alongside $Q^{\mathrm{hom}} = D^{\mathrm{PP}}$
In addition to the sibling agent's $Q^{\mathrm{hom}} = D^{\mathrm{PP}} = \mathcal{L} + \Pi_\lambda(-b)$, consider the **Gaussian-perturbed Directed Landscape** (in $d=1$ rigorously via Young integration since geodesic Hölder exponent $\xi = (1+\chi)/2 > 1/2$; in $d=2$ conditionally on a fixed point $D_*$):
$$D^{\mathrm{GDL}}_{s,t}(x,y) := \inf_{\gamma:(s,x)\to(t,y)} \left\{\mathcal{A}_{\mathcal{L}}(\gamma) + a \int_s^t (f_1 * W)(u, \gamma(u))\,du\right\},$$
with $f_1 \ge 0$ smooth, radial, compactly supported in $B(0,1)$ and $W$ independent space-time white noise.
- **Properties:** Exact min-plus composition, independent stationary layers, isotropy, time-reversibility, exact Galilean/shear invariance, exact FKG (Pitt's theorem since $f_1*f_1 \ge 0$), **joint continuity in $(s,t,x,y)$**, uniform power bounds for small $a>0$, and **homoclinic**: $Q^{\mathrm{GDL}}_t \to Q_{\mathcal{L}}$ as $t \downarrow 0$ (rate $O(a t^{5/6})$) AND as $t \to \infty$ (1+1D KPZ universality), while $Q^{\mathrm{GDL}}_1 \neq Q_{\mathcal{L}}$.
- **Extreme excursion for $a \gg 1$:** On the wide intermediate Larkin window $a^{-2/(2-\chi_*)} \ll t \ll a^{-2/3}$ (in $d=1$: $a^{-6/5} \ll t \ll a^{-2/3}$), the linear random force $g(u)=\nabla(f_1*W)(u,0)$ dominates with exact Larkin saving $B_{\mathrm{Larkin}}(t) = \frac{d a^2 c_1}{6} t^2$, shooting $r(Q_t)$ all the way up from $2^{\chi_*}$ to **$4$** before dropping back to $2^{\chi_*}$ as $t \to \infty$.
- **Exact separation from $\mathcal{R}_{\mathrm{black}}$:**
  - $D^{\mathrm{PP}}$ preserves exact disjoint-set spatial locality (every $\delta > 0$) and $\mathcal{R}_h \to 0$, but violates **joint time-continuity** and **zero first chaos** (the entire Poisson process $\Pi_\lambda$ is measurable in $D^{\mathrm{PP}}$ via $\lim_{\epsilon\downarrow 0} D^{\mathrm{PP}}_{t_0-\epsilon,t_0+\epsilon}(x_0,x_0)=-b$, and by Mecke's formula $\mathrm{Cov}(Z_1^{\mathrm{PP}}, N([0,1]\times[-L,L]^d)) \le -c < 0$, directly violating `spectrum.tex` Theorem A eq. (1.2)!).
  - $D^{\mathrm{GDL}}$ preserves **joint time-continuity**, but violates **disjoint-set spatial locality** (range $2$) and **zero first chaos** (and violates `flux.tex` Theorem A: $\mathcal{R}_h(H,\varphi) \to a(f_1 * W)(\varphi) \neq 0$!).

#### B. Refuted Functional Classes
1. **Dimensionless Effective Coupling $g_{\mathrm{eff}}(Q) = \frac{D_{\mathrm{eff}}(Q)}{\nu_{\mathrm{eff}}(Q)^3}$ (and $v_Q = \mathrm{Var}(\tilde{Z}_1)/B(1)^2$, $D_{\mathrm{eff}}(Q)$, $\gamma_{1,\mu}(Q)$):**
   - *Note on rigorous translation:* Galilean invariance fixes $\lambda \equiv 1$ in unit-sheet units, so all $(\ell,\tau,B)$ cancel and $g_{\mathrm{eff}}(Q) = D_{\mathrm{eff}}(Q)/\nu_{\mathrm{eff}}(Q)^3$. Furthermore, $\nu_{\mathrm{eff}}$ **cannot** be extracted from $k \to 0$ at fixed $t=1$ (in KPZ, $1-\rho_1(k) = \frac{\mathbb{E}[|\widehat{H^0_1-H^0_0}(k)|^2]}{2 S_Q(k)} \sim c |k|^{d+2\alpha}$ as $k\to 0$, NOT $\nu k^2$; one must probe $|k|\sim 1$ where $t|k|^z \sim 1$, or use $V_Q(1) \sim D_{\mathrm{eff}}/\nu_{\mathrm{eff}}$).
   - *Refutation 1 (Two-sided flow):* Short-correlation Gaussian sheets ($\epsilon \ll 1$) have $v_Q \sim (d\log(1/\epsilon))^{-1} \ll v_*$ (flow UP to $v_*$); long-correlation sheets ($R \gg 1$) have $v_Q \gg v_*$ (flow DOWN to $v_*$).
   - *Refutation 2 (Homoclinic orbits):* Non-monotone on both $Q^{\mathrm{hom}}$ and $D^{\mathrm{GDL}}$.
   - *Refutation 3 (Infinite-dimensional overshoot kills $(g_{\mathrm{eff}}(Q)-g_*)^2$ even inside $\mathcal{R}_{\mathrm{black}}$):* For any finite vector of scalar observables $(F_1,\dots,F_k)$, the codimension-$k$ level set $\{Q : F_i(Q)=F_i(Q_*)\}$ is infinite-dimensional and not $T$-invariant; any non-fixed point tuned onto it starts at $0$, jumps strictly positive under $T$, and returns to $0$.

2. **All Pure-Profile / Pure-Spectrum Functionals $\Phi(\mathrm{Law}(H^0_Q))$ or $\Phi(S_Q(\cdot))$ (and Box-1 Ratio $R_{\mathrm{FDT}}(Q;k)$):**
   - *Exact Pure-Profile Obstruction:* Because $H^0_Q$ is also stationary for $Q \odot Q$, $T$ acts on $H^0_Q$ and $S_Q$ **purely by dilation** without mixing:
     $$H^0_{TQ}(x) \overset{\mathrm{law}}{=} \frac{H^0_Q(\sqrt{2r(Q)}\,x)-H^0_Q(0)}{r(Q)}, \qquad S_{TQ}(k) = \frac{1}{r(Q)^2(2r(Q))^{d/2}} S_Q\!\left(\frac{k}{\sqrt{2r(Q)}}\right).$$
     No pure power weight $\int_0^\infty k^{p-1} S_Q(k)\,dk$ converges simultaneously at $k\to 0$ and $k\to\infty$; any convergent bandpass spectral functional simply shifts scale $k \mapsto k/w_Q$ and oscillates on multi-scale / homoclinic profiles.
   - The zero-$T$ Box-1 innovation fraction $R_{\mathrm{FDT}}(Q;k) = \frac{\widehat{C_Q^{(0)}}(k)}{\widehat{C_Q^{(0)}}(k) + \mathbb{E}[|\widehat{B_1(H^0_0)}(k)|^2]} \in (0,1]$ is likewise non-monotone on $D^{\mathrm{GDL}}$ and $Q^{\mathrm{hom}}$.

3. **Non-Equilibrium Irreversibility, Curvature Skewness $\mathcal{S}_3$, & Time-Reversal KL Entropy Production $\sigma_{\mathrm{EP}}^{\mathrm{PT}}(Q)$:**
   - *Curvature skewness* $\mathcal{S}_3(Q;r) = \mathbb{E}[(\bar\Delta_r H^0)^3] / (\mathbb{E}[(\bar\Delta_r H^0)^2])^{3/2}$ (first non-vanishing $H^0 \mapsto -H^0$ breaking 3-point function; single-increment skewness vanishes by parity $x\mapsto -x$): vanishes at the 1+1D fixed point $Q_{\mathcal{L}}$, obeys $\mathcal{S}_3(TQ;1) = \mathcal{S}_3(Q;\sqrt{2r(Q)})$, and fails monotonicity **both** theoretically ($Q^{\mathrm{hom}}, D^{\mathrm{GDL}}$) and in our 1+1D Python simulation (`test_1d_rg.py`, two-scale $D^{\mathrm{GDL}}$ analog: $\mathcal{S}_3$ goes $-0.001 \to +0.025 \to -0.203 \to \mathbf{-0.455} \to -0.326 \to -0.183 \to 0$).
   - *PT-reversal KL entropy production density* $\sigma_{\mathrm{EP}}^{\mathrm{PT}}(Q) := \lim_{L\to\infty} |B_L|^{-1} D_{\mathrm{KL}}(\mathrm{Law}(H^0_0,H^0_1)|_{B_L} \,\|\, \mathrm{Law}(-H^0_1,-H^0_0)|_{B_L})$ (which vanishes at 1+1D $Q_{\mathcal{L}}$ by exact PT-symmetry!): applying the Markov chain rule + Data Processing Inequality (dropping $H^0_1$) gives the exact bound
     $$\sigma_{\mathrm{EP}}^{\mathrm{PT}}(TQ) \;\le\; w_Q^d\big(2\,\sigma_{\mathrm{EP}}^{\mathrm{PT}}(Q) - \sigma_{\mathrm{stat}}(Q)\big), \qquad w_Q^d = (2r(Q))^{d/2}.$$
     The space-time volume factor **$2 w_Q^d > 1$** ($4r(Q) \approx 4.7$ in $d=2$) destroys contraction; moreover in $d=2$ continuum, $\sigma_{\mathrm{EP}}^{\mathrm{PT}}(Q) \equiv +\infty$ by UV mutual singularity of $H^0$ and $-H^0$ (persistent shock asymmetry at all small scales).

4. **Zamolodchikov $c$-Theorem, Casini-Huerta Entropic $c$-Theorem, & Wetterich/Polchinski FRG:**
   - *Zamolodchikov:* Fails on all 3 pillars — anisotropic scaling with running $z(\ell) = 2-\alpha(\ell)$ (no $SO(d+1)$), non-unitary/causal MSRJD action (imaginary $\tilde{h}$, no positive-definite Zamolodchikov metric), and broken time-reversal of $H^0_t$.
   - *Time-cut mutual information / Casini-Huerta:* For extensive density $i_1(Q) = \lim_L |B_L|^{-1} I(H^0_0|_{B_L}; H^0_1|_{B_L})$, Data Processing gives $i_1(TQ) = w_Q^d i_2(Q) \le w_Q^d i_1(Q)$ — again ruined by $w_Q^d > 1$. For fixed-ball $I(H^0_0|_{B_1}; H^0_1|_{B_1})$, time doubling shrinks $I$ while spatial zoom $B_1 \to B_{w_Q}$ enlarges $I$; without Lorentz boost symmetry ($SO(d,1)$), SSA cannot cancel these competing effects (refuted on $Q^{\mathrm{hom}}$ and $D^{\mathrm{GDL}}$).
   - *Wetterich / Relative-Entropy FRG ($D_{\mathrm{KL}}(Q\|Q_*)$):* Continuum sheets $Q \neq Q_*$ are mutually singular ($D_{\mathrm{KL}} = +\infty$); even discretely, min-plus convolution lacks Barron's orthogonal Gaussian complement, so Data Processing yields only $D_{\mathrm{KL}}(\Phi(Q\otimes Q)\|Q_*) \le 2 D_{\mathrm{KL}}(Q\|Q_*)$ — and **no** continuous distance $D(Q,Q_*)$ can decrease monotonically on the homoclinic orbits $Q^{\mathrm{hom}}, D^{\mathrm{GDL}}$.

---

### 3. What Changes (and What Still Breaks) When Restricting to $\mathcal{R}_{\mathrm{black}}$

Exact MSRJD RG power counting at a Galilean-invariant KPZ fixed point ($\alpha + z = 2$, $[h]=-\alpha$, $[\tilde{h}]=d+\alpha$) explains the geometry sharply:
- **Why homoclinic orbits exist outside $\mathcal{R}_{\mathrm{black}}$:** Because the KPZ fixed point is a **codimension-$0$ IR attractor** (rough phase, not a fine-tuned critical point!) with $\chi < 1/2$, first-chaos perturbations are **UV-relevant** ($y_{\mathrm{GDL}} = z - 2\alpha = 2 - 3\alpha > 0$ for smooth white-in-time noise; $y_{\mathrm{PP}} = z + d > 0$ for space-time Poisson points), yet renormalize as short-range KPZ noise in the IR — bending back homoclinically to $Q_*$.
- **Inside $\mathcal{R}_{\mathrm{black}}$ (zero first chaos + exact disjoint-set spatial locality):**
  1. **Both** relevant unstable families ($D^{\mathrm{GDL}}$, $D^{\mathrm{PP}}$) are excluded! Every remaining local Galilean-invariant operator in the MSRJD algebra has $y < 0$ (bare viscosity $\tilde{h}\Delta h$: $y = -\alpha < 0$; bare white noise $\tilde{h}^2$: $y = 2-d-3\alpha < 0$; higher derivatives / $|\nabla h|^4$: even more negative). Thus perturbatively, $Q_*$ is a **pure IR attractor** inside $\mathcal{R}_{\mathrm{black}}$ (though a multi-layer pure-black-noise crossover like a 2-channel switchable $\mathcal{L}^{(1)},\mathcal{L}^{(2)}$ shows pure black noise alone does not magically force scale invariance in matrix-valued systems).
  2. **The Two Remaining Obstructions to a Lyapunov Functional on $\mathcal{R}_{\mathrm{black}}$:**
     - **Single-slab blindness:** Because $Q^{\mathrm{hom}} = D^{\mathrm{PP}}$ satisfies *every* single-slab sheet axiom of $\mathcal{R}_{\mathrm{black}}$, no inequality proved from single-slab properties of $(Q, TQ)$ can separate $\mathcal{R}_{\mathrm{black}}$ from $Q^{\mathrm{hom}}$; any valid proof must use the **full continuum-time black-noise / zero-first-chaos** structure (`spectrum.tex` Thm B / `flux.tex` Thm A).
     - **UV-invariance mismatch:** "Zero first chaos" and `flux.tex` white-noise independence are **$h \downarrow 0$ (UV asymptotic) invariants** of the full field $D$, hence **$T$-invariant** rather than one-step dissipative. Meanwhile, any UV-history integral $C(D) = \int_0^1 \rho(Q_s)\,\frac{ds}{s}$ (though formally monotone) fails continuity on $\mathcal{R}$ (on $Q^{\mathrm{hom}}_t$ it converges to $0$ as $t\downarrow 0$ and to $\int_0^\infty \rho > 0$ as $t\to\infty$ despite $Q^{\mathrm{hom}}_t \to Q_*$ at both ends).

**Bottom line for the team:** Non-equilibrium FDT and functional RG rule out single-slab effective-coupling, spectral, entropy-production, and $c$-function Lyapunov candidates, and pinpoint the exact mathematical bottleneck: any rigid proof of $\kappa_- = \kappa_+$ on $\mathcal{R}$ must exploit **zero first chaos** (the $h \downarrow 0$ black-noise structure of `spectrum.tex`/`flux.tex`) in a genuinely **multi-scale / global-orbit** way rather than through a one-step single-slab monotone functional.
