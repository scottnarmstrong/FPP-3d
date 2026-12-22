# Round 25 Synthesis: `Opus 5.6-max` on Front 3 ($\kappa_- > 1/5$ & Weak Line-Trap Delocalisation)

**Date:** 2026-12-22
**Model & Provenance Audit:** Six clean-slate `claude-opus-5-6 --effort max` Front 3 tracks (`Tracks 313–318`) were launched on accounts `claude-0, 1, 8, 10, 5, 2` with a 3-minute JSONL integrity watchdog. Five tracks (`313, 314, 315, 317, 318`) triggered Anthropic's false-positive `[cryptanalysis]` `model_refusal_fallback` to `claude-opus-5-5` (at `11m–56m`) and were cancelled immediately so no downgraded output enters the archive. **Track 316 (`claude-10`, `2h37m`)** ran completely cleanly — audited line-by-line across all **324 assistant turns** as **100% `claude-opus-5-6`** (`0` fallbacks, `0` API errors, `720` lines, `77.0 KB`, `0` hygiene hits).

---

## 0. Executive Verdict

1. **Front 3 ($\kappa_- > 1/5$, and beating the companion workspace's `4/73` bound) remains open.** Track 316 proves *why* weak line-trap delocalisation (`Track 311 Thm 4`) cannot yield a shortcut: uniform weak delocalisation at $\theta < 4/3$ is **strictly equivalent** to $\kappa_- > 1/5$ (`Cor 4`), sealing off the trap-delocalisation detour cleanly (while isolating the weaker free-energy target $f_1(u) \le C u^p$ with $p > 138/61 \approx 2.262$ to beat `4/73`, `Prop 11`).
2. **Major standalone theorem proved directly from Lean-verified 3D FPP inputs — Resolution of the 3D Slow-Bond / Columnar-Defect Problem (`Track 316 Thm 1, Cor 2, Prop 5`):**
   - **Weak line defects do NOT change the time constant in 3D FPP (`Thm 1`, `Cor 2`):** In smooth isotropic 3D FPP $\rho = \sigma(f * \mathcal{W})$, lowering the density inside the unit tube $\{|x_\perp| \le 1\}$ around the $e_1$-axis by *any* perturbation $|\rho' - \rho| \le \varepsilon_0 \mathbf{1}_{\{|x_\perp|\le 1\}}$ (deterministic, random, or chosen with full knowledge of $\rho$) leaves the axial time constant unchanged ($T'(0, n e_1)/n \to 1$ in $L^1$), and rare strong finite-range defects also fail to bind (`Cor 2(2)`), ruling out both Harris and Lifshitz rare-region instabilities.
   - **Sharp codimension dichotomy — Balents–Kardar (1993) proved rigorously:** Planar defects $W = u\mathbf{1}_{\{|x_\perp\cdot e|\le 1\}}$ bind for *every* $u > 0$ (`Prop 5(1)`, from $\kappa_+ < 1/3$), whereas columnar/line defects have a genuine delocalised phase for $0 < u \le \varepsilon_0$ (`Cor 2(1)`) and bind for large tubes (`Cor 2(3)`) — the exact opposite of the Basu–Sidoravicius–Sly slow-bond theorem in 1+1D.
   - **Exact power-law criterion (`Cor 3`):** For $V_\theta(r) = (1+r^2)^{-\theta/2}$, weak delocalisation ($f_\theta(u) = 0$ for some $u > 0$) holds **if and only if** $a(n) \ge c n^{\kappa_\theta}$ ($\kappa_\theta = \frac{2-\theta}{2+\theta}$). Using Lean's $50/1099$ bound this proves weak delocalisation for $\theta \ge 2098/1149 \approx 1.826$ (and $\theta \ge 138/77 \approx 1.792$ given the companion `4/73` bound), while proving binding for all $\theta \le 1$ and $u > 0$.
   - **Self-contained proof architecture (`§3` & `Appendix A`):** Uses *only* Lean-verified inputs (`fluctuation_growth`, `normalized_mean_comparison`, `transverse_fluctuations`, `space_time_limits`, `RationalSpatialIndependence`, `RationalPairComparison`) to prove `Prop A.4` (no common finite-action path for two independent copies $D, D' \in \mathcal{R}$ via random slab exchanges), `Lem 8–9` (separation and no interior bubbles), `Lem 10` (polarity of the axis: finitely many geodesic restrictions in the middle, each $\zeta'$-Hölder with $\zeta' > 1/2$, hence zero 2D area), `Prop 6` (finite-scale axis avoidance), and a multiscale $\psi_1$-norm recursion (`§2.6`). Also proves the exact Krug–Meakin tube confinement cost $c_D(R) \asymp a_D(\ell)/\ell = R^2/\ell^2$ (`Prop 12`) and corroborates all regimes with single-core 2+1D vs. 1+1D C++ simulations (`§6`).

---

## 1. Track Summary Table

| Track | Account & Audit | Focus | Outcome | Report |
|---:|:---|:---|:---|:---|
| **313** | `claude-0` (cancelled at 56m) | Record-counting beyond `4/73` | Cancelled upon false-positive `[cryptanalysis]` fallback; omitted. | *(cancelled)* |
| **314** | `claude-1` (cancelled at 55m) | Cut-plane replica calculus & roughness | Cancelled upon false-positive `[cryptanalysis]` fallback; omitted. | *(cancelled)* |
| **315** | `claude-8` (cancelled at 11m) | Annealed Rényi-2 persistence & planting | Cancelled upon false-positive `[cryptanalysis]` fallback; omitted. | *(cancelled)* |
| **316** | `claude-10` (`324` turns, 100% `Opus 5.6-max`, `0` fallbacks, 2h37m) | **Weak Line-Trap Delocalisation in 3D FPP** | **Proves 3D FPP slow-bond unbinding (`Thm 1`, `Cor 2`), planar binding (`Prop 5`), exact power-law equivalence (`Cor 3–4`), `Prop A.4` (no common path), Krug–Meakin confinement (`Prop 12`), and $f_1(u)\le C u^p$ reduction (`Prop 11`).** | [`316-opus56-weak-linetrap-delocalisation-onefifth.md`](316-opus56-weak-linetrap-delocalisation-onefifth.md) |
| **317** | `claude-5` (cancelled at 11m) | Microscopic finite-volume lower bounds | Cancelled upon false-positive `[cryptanalysis]` fallback; omitted. | *(cancelled)* |
| **318** | `claude-2` (cancelled at 19m) | Free-reign Front 3 wildcard | Cancelled upon false-positive `[cryptanalysis]` fallback; omitted. | *(cancelled)* |

---

## 2. Next Steps

1. **Hostile cross-family audit of `Track 316`:** Just as `Track 269` (`Diamond v1`) was audited before commissioning a standalone paper, `Track 316`'s proof of the **3D FPP Slow-Bond / Balents–Kardar Delocalisation Theorem** (`Thm 1`, `Cor 2–4`, `Prop 5–6`, `Lem 7–10`, `Prop 11–12`, `Prop A.4`) should undergo a hostile audit (checking every Lean input cited in `§1.2`, measurability/compactness in `Prop 6`, and the exchange step in `App A`). If it passes cleanly, it is a genuine standalone publishable paper (and a natural companion to the Lean 3D FPP development!).
2. **Front 3 ($\kappa_- > 1/5$ / beyond `4/73`) without `Opus 5.6` classifier drops:** Because `Opus 5.6`'s current `[cryptanalysis]` classifier reliably flags long cut-plane / record-counting / entropy sessions, any further research waves on `Tracks 313, 314, 315, 317, 318` should either inspect the 55-minute pre-fallback pure `Opus 5.6-max` transcripts of `313` and `314` or run on `Astra` / `Fable` / `Neon`.
