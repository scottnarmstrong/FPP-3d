# Research Memos

Working notes and subagent research reports investigating 3D FPP scaling exponents, min-plus doubling Lyapunov functionals, local contraction, pure-black-noise rigidity, and exact coboundaries.

## Ising CFT Simplification Audit

- [`ising-cft-2612-02399v2-simplification.md`](ising-cft-2612-02399v2-simplification.md) — Dependency-graph audit, referee hotspot check, and simplification analysis of `hexagon:2612.02399v2` (*Construction of the three-dimensional Ising conformal field theory*).

## Round 1: Min-Plus Doubling Lyapunov-Functional Campaign (`lyapunov/`)

Ten parallel investigations into whether a monotone Lyapunov functional $F$ exists for the min-plus doubling operator $T$ on the compact space $\mathcal{R}$ of reachable unit-normalized directed cost sheets (see [`../lean/docs/Orbit.md`](../lean/docs/Orbit.md)), and what sharp obstructions or weakened alternatives survive.

- **Master Synthesis:** [`lyapunov/00-SYNTHESIS.md`](lyapunov/00-SYNTHESIS.md)

| # | Track | Report | Status |
|---|---|---|---|
| 01 | Geometric & Tropical RG | [`lyapunov/01-geometric-tropical-rg.md`](lyapunov/01-geometric-tropical-rg.md) | Complete |
| 02 | Entropy, Thermodynamics & Optimal Transport | [`lyapunov/02-entropy-optimal-transport.md`](lyapunov/02-entropy-optimal-transport.md) | Complete |
| 03 | Ergodic Optimization & Dynamical Systems | [`lyapunov/03-ergodic-optimization-dynamical-systems.md`](lyapunov/03-ergodic-optimization-dynamical-systems.md) | Complete |
| 04 | Tropical Algebra & Max-Plus | [`lyapunov/04-tropical-algebra-max-plus.md`](lyapunov/04-tropical-algebra-max-plus.md) | Complete |
| 05 | Reflection Positivity & Hilbert Semigroup | [`lyapunov/05-reflection-positivity-hilbert.md`](lyapunov/05-reflection-positivity-hilbert.md) | Complete |
| 06 | Non-Equilibrium FDT & FRG | [`lyapunov/06-nonequilibrium-fdt-frg.md`](lyapunov/06-nonequilibrium-fdt-frg.md) | Complete |
| 07 | Stochastic Order & FKG/BK | [`lyapunov/07-stochastic-order-fkg-bk.md`](lyapunov/07-stochastic-order-fkg-bk.md) | Complete |
| 08 | Coalescence & Geodesic Tree | [`lyapunov/08-coalescence-geodesic-tree.md`](lyapunov/08-coalescence-geodesic-tree.md) | Complete |
| 09 | Finite-$T$ SHE & Pressure Elasticity | [`lyapunov/09-finite-t-she-pressure-elasticity.md`](lyapunov/09-finite-t-she-pressure-elasticity.md) | Complete |
| 10 | Min-Plus RG Empirical Screening Lab | [`lyapunov/10-empirical-screening-lab.md`](lyapunov/10-empirical-screening-lab.md) | Complete |

## Round 2: Attacking Leads 2–5 (`leads-2-5/`)

Eight parallel follow-up investigations pursuing the four sharpest analytical leads from Round 1: weighted lower-tail $L^1$ contraction ($d_{p,s}$ and exponential $d_\eta$), pure-black-noise homoclinic rigidity, new exact coboundaries ($p_{\mathrm{surv}}, p_{\mathrm{mid}}, \mathcal{I}_\Phi, \Lambda, \Psi_{\mathrm{inc}}$), and ICT / measurable-monotonicity / local-isolation reductions.

- **Master Synthesis:** [`leads-2-5/00-SYNTHESIS.md`](leads-2-5/00-SYNTHESIS.md)

| # | Lead | Track | Report | Status |
|---|---|---|---|---|
| 11 | Lead 2 | Hierarchical $T_2$ Rigorous Contraction | [`leads-2-5/11-hierarchical-t2-contraction.md`](leads-2-5/11-hierarchical-t2-contraction.md) | Complete |
| 12 | Lead 2 | Spatial Weighted-$L^1$ Contraction Lab | [`leads-2-5/12-spatial-weighted-l1-lift.md`](leads-2-5/12-spatial-weighted-l1-lift.md) | Complete |
| 13 | Lead 3 | Pure-Black-Noise Homoclinic Hunter | [`leads-2-5/13-black-noise-homoclinic-hunter.md`](leads-2-5/13-black-noise-homoclinic-hunter.md) | Complete |
| 14 | Lead 3 | Pure-Black-Noise UV Rigidity Prover | [`leads-2-5/14-black-noise-uv-rigidity.md`](leads-2-5/14-black-noise-uv-rigidity.md) | Complete |
| 15 | Lead 4 | Two-Slab Survival Coboundaries ($p_{\mathrm{surv}}, p_{\mathrm{mid}}$) | [`leads-2-5/15-two-slab-survival-coboundaries.md`](leads-2-5/15-two-slab-survival-coboundaries.md) | Complete |
| 16 | Lead 4 | 1-Point MGF & Flux Coboundary Optimizer ($\mathcal{I}_\Phi, \Lambda, \Psi_{\mathrm{inc}}$) | [`leads-2-5/16-mgf-and-flux-coboundaries.md`](leads-2-5/16-mgf-and-flux-coboundaries.md) | Complete |
| 17 | Lead 5 | Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$ & Peak/Valley Rigidity | [`leads-2-5/17-measurable-monotonicity-lexp.md`](leads-2-5/17-measurable-monotonicity-lexp.md) | Complete |
| 18 | Lead 5 | ICT Lean Blueprint & Local Isolation Collapse | [`leads-2-5/18-ict-lean-blueprint-and-isolation.md`](leads-2-5/18-ict-lean-blueprint-and-isolation.md) | Complete |
