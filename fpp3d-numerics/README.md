# 3D FPP / 2+1D Directed Polymer Numerics for the $\chi < 1/4$ Threshold

Self-contained OpenMP C++17 + Python numerical test suite designed to run on an 18-core / 64 GB MacBook Pro.

> **Follow-up v2 run plan (after Stage 1–3 forensic audit):** See [`FOLLOWUP_PLAN.md`](FOLLOWUP_PLAN.md) (and full audit in [`../research/chi-below-quarter-numerics-analysis.md`](../research/chi-below-quarter-numerics-analysis.md)).

## Why this model?

All three programs simulate the **exact shear-invariant 2+1D parabolic Gaussian directed polymer** (directed 3D FPP):
$$
T(t+1, \mathbf{x}) = \omega(t+1, \mathbf{x}) + \min_{\mathbf{y} \in \mathbb{Z}^2} \Big( T(t, \mathbf{y}) + c \|\mathbf{x} - \mathbf{y}\|_2^2 \Big), \qquad \omega(t, \mathbf{x}) \stackrel{\text{i.i.d.}}{\sim} \mathcal{N}(0, 1), \quad c = 0.25,
$$
using Felzenszwalb–Huttenlocher's exact $O(S^2)$ separable 1D lower-envelope parabolic min-convolution.

Why parabolic min-convolution instead of standard 5-neighbor lattice DP?
- **Exact discrete shear invariance** (eliminates the lattice stiffness-running bias where $\mathbb{E}[A_h]/((h/N)^2 A_0)$ artificially drops at small $h$).
- **Exact isotropic quadratic curvature** and **no endpoint self-variance** (terminal noise omitted on evaluation slices).
- Rapid entry into scaling: $W(h)/\sqrt{h a(h)}$ and $\mathbb{E}[A_h]/((h/N)^2 A_0) = 1.00$ hold cleanly all the way down to $h = 2$.

---

## The three tests (and what they decide for $\chi < 1/4$)

1. **`parabolic_area.cpp`** — Tests [Area.md](https://github.com/scottnarmstrong/FPP-3d/blob/main/lean/docs/Area.md) (3 geodesics from a triangle at $t=0$ to a common destination $(N,0)$):
   - Verifies $\mathbb{E}[A_h] / ((h/N)^2 A_0) = 1.00$.
   - Measures the **braiding / sign-cancellation ratio** $\mathbb{E}[|A_h|]/\mathbb{E}[A_h]$, orientation-flip fraction $\mathbb{P}(A_h < 0 \mid \text{disj}_3)$, and power-law slope $\gamma$:
     $$\frac{\mathbb{E}[|A_h|]}{\mathbb{E}[A_h]} \sim (N/h)^\gamma.$$
   - Measures $p_3(h)$ (3 disjoint geodesics), $p_2(h)$, $p_4(h)$, and $j_3 = \frac{d\log p_3}{d\log q}$.
   - **Key strategic decision:**
     - **Universe 1 ($\gamma = 0$, ratio saturates):** Then $p_3(h) \asymp h^{1-\chi} \approx q(h)^{3.14}$, so $p_3(h) \lesssim q(h)^3$ IS true (with margin $1 - 4\chi \approx 0.035$).
     - **Universe 2 ($\gamma > 0.035$, power-law braiding cancellation):** Then $p_3(h) \asymp h^{1-\chi-\gamma} \gg q(h)^3$, so the unsigned bound $p_3(h) \lesssim q(h)^3$ is **FALSE** — *but* keeping sign cancellation yields the improved threshold
       $$\chi \le \frac{1 - \gamma}{j_3 + 1},$$
       meaning braiding cancellation on 3 paths reduces the required $j_3$ below $3$!

2. **`parabolic_stars.cpp`** — Tests [Stars](https://github.com/scottnarmstrong/FPP-3d/blob/main/papers/stars-v1/stars.pdf) (Theorems A & C, Proposition 6.1) on an **exact periodic torus** $\mathbb{T}_S^2$:
   - Evolves 3 tilted height profiles $\tilde H_t^{v_i}$ to stationarity using exact periodic tilted min-convolution.
   - Evaluates the exact signed price volume $J_\pi$ on all $S^2$ boxes of side $s$ per sample (with built-in exact identity checksum `sgn/det == 1.000000` to $10^{-15}$).
   - Directly measures stationary roughness $q_{\text{stat}}(s) \sim s^\alpha$, 3-star box probability $p_{\text{box}}(s) \sim q_{\text{stat}}(s)^{j_{\text{stars}}}$, and the exact unsigned-to-signed price-volume ratio $\sum |J_\pi| / (\det L \cdot s^2) \sim s^{-\gamma_s}$.
   - **Important:** keep `tilt_v` small enough that $v s \ll q_{\text{stat}}(s)$ so $p_{\text{box}}(s) \ll 1$ across multiple doublings (e.g., `tilt_v = 0.04` for $S=128$, `0.025` for $S=256$).

3. **`parabolic_triangles.cpp`** — Tests [Triangles](https://github.com/scottnarmstrong/FPP-3d/blob/main/papers/triangles-v1/triangles.pdf) (Theorem A & Corollary 1.1):
   - Computes the exact 9-passage-time matching gap $\Gamma(x,y)$ for 3 sources at separation $d_{\text{src}}$ and 3 targets at separation $r_y$.
   - Measures $\mathbb{E}[\min(1, \Gamma_+/a_{\text{eff}}(r_y))] \sim q_{\text{eff}}(r_y)^{j_{\text{clip}}}$ (threshold: $j > 3$ for $d_{\text{src}} \sim W(N)$, $j > 8$ for $d_{\text{src}} \sim W(r)$) and $\mathbb{P}(\text{odd permutation wins})$.

---

## Building on macOS (18-core MacBook Pro)

### Option A: Homebrew GCC (easiest OpenMP support)
```bash
brew install gcc
g++-14 -O3 -std=c++17 -fopenmp parabolic_area.cpp -o parabolic_area
g++-14 -O3 -std=c++17 -fopenmp parabolic_stars.cpp -o parabolic_stars
g++-14 -O3 -std=c++17 -fopenmp parabolic_triangles.cpp -o parabolic_triangles
```

### Option B: Apple Clang + Homebrew `libomp`
```bash
brew install libomp
OMP_PREFIX=$(brew --prefix libomp)
clang++ -O3 -std=c++17 -Xpreprocessor -fopenmp -I"$OMP_PREFIX/include" -L"$OMP_PREFIX/lib" -lomp parabolic_area.cpp -o parabolic_area
clang++ -O3 -std=c++17 -Xpreprocessor -fopenmp -I"$OMP_PREFIX/include" -L"$OMP_PREFIX/lib" -lomp parabolic_stars.cpp -o parabolic_stars
clang++ -O3 -std=c++17 -Xpreprocessor -fopenmp -I"$OMP_PREFIX/include" -L"$OMP_PREFIX/lib" -lomp parabolic_triangles.cpp -o parabolic_triangles
```

---

## Recommended Run Plan (18 cores, 64 GB RAM)

Set `export OMP_NUM_THREADS=16` (or `18`). All runs below stay well under 6 GB total RAM.

### Stage 1: Fast sanity & scaling sweep (~2–4 minutes total)
```bash
mkdir -p out
export OMP_NUM_THREADS=16

# 1. Stationary Busemann 3-stars on periodic torus (HIGHEST signal-to-noise!)
# Note: relaxation time on torus of side S is ~ S^1.61; T_burn=800 (S=128) and 2000 (S=256)
./parabolic_stars 128 800 150 0.25 0.04 101 out/stars_S128.csv
./parabolic_stars 256 2000 80 0.25 0.025 102 out/stars_S256.csv

# 2. Signed area & 3 geodesics to one destination (Area.md)
./parabolic_area 128 4000 0.25 0 42 out/area_N128.csv
./parabolic_area 256 3000 0.25 0 43 out/area_N256.csv

# 3. Triangles 9-passage-time matching gap (d_src ~ W(N) and small d_src)
./parabolic_triangles 128 3000 0.25 0 777 out/tri_N128_wide.csv
./parabolic_triangles 128 3000 0.25 3 778 out/tri_N128_narrow.csv
```

### Stage 2: High-precision deep-asymptotic runs (~15–30 minutes total)
```bash
# Deep N=512 and N=1024 signed-area runs (7+ doublings of h/N!)
# RAM: ~1.5 GB for N=512 (L~100, S~201), ~5.5 GB for N=1024 (L~145, S~291) at 16 threads
./parabolic_area 512 2500 0.25 0 44 out/area_N512.csv
./parabolic_area 1024 600 0.25 0 45 out/area_N1024.csv

# Larger periodic torus S=256 with longer burn-in & smaller tilt (deep small-box regime)
./parabolic_stars 256 3000 150 0.25 0.015 103 out/stars_S256_v015.csv

# Deeper Triangles test at N=256
./parabolic_triangles 256 2500 0.25 0 779 out/tri_N256_wide.csv
```

### Stage 3: Analyze everything
```bash
python3 analyze.py \
  --area out/area_N128.csv out/area_N256.csv out/area_N512.csv out/area_N1024.csv \
  --stars out/stars_S128.csv out/stars_S256.csv out/stars_S256_v015.csv \
  --triangles out/tri_N128_wide.csv out/tri_N128_narrow.csv out/tri_N256_wide.csv
```

---

## What to look for in the output

1. **Sanity checksums (must pass before trusting exponents):**
   - `parabolic_area`: `boundary_hits=0`, `clamp_hits=0`, `E[A]/h2A ≈ 1.00`, `W/sqrt(ha) ≈ const`.
   - `parabolic_stars`: `max_checksum_err < 1e-12`, `alpha ≈ 0.38–0.39` (`chi ≈ 0.24`).
2. **The decisive numbers:**
   - Look at `gamma` (from `E|A|/E[A] ~ (N/h)^gamma` in `parabolic_area` and `gam_h` from `|J|/sgn` in `parabolic_stars`):
     - Does `gamma` shrink toward `0` as $N, S$ grow (saturation), or stabilize at a strictly positive exponent (e.g. `0.05–0.15`)?
   - Look at `j3`, `j_stars`, and `j_clip`:
     - Are they cleanly **$> 3$** (supporting $p_3 \lesssim q^3$ as a valid route to $\chi < 1/4$), or **$< 3$** (ruling out unsigned $p_3 \lesssim q^3$ and pointing to the combined braiding bound $\chi \le (1-\gamma)/(j_3+1)$)?
   - Check `A-/A+` and `J-/J+`: does the negative-orientation fraction approach $1$ (full braiding mixing) or plateau below $1$?
