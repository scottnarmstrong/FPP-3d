# Manuscripts on fluctuation growth in the Gaussian metric

The [current intervals](../../README.md#current-fluctuation-bounds) distinguish the manuscripts from the [formal Lean theorem](../../lean/Frozen/FluctuationGrowth.lean). The [existence guide](existence.md) records the reductions for comparing the lower and upper indices. Their equality remains open.

These are AI-written research drafts under review. Each proof states the estimates it uses. This folder contains selected supporting notes. Some additional companion estimates are cited by name and are outside this collection. The upper-bound argument also uses [two manuscripts in the external survey](../../AGENT-PAPERS.md).

## Checking the calculations

Run these commands from the repository root with Python 3.9 or later.

```sh
python3 research/gaussian-bounds/check.py
python3 research/gaussian-bounds/parameters.py
```

The first command verifies the finite inequalities of the [lower-bound proof](repeated.pdf) using integer arithmetic. The second evaluates the numerical margins in the current upper-bound proof with 50-digit decimal arithmetic. The arguments applying those calculations to passage times require the manuscript inputs.

The TeX files compile from their respective directories with `latexmk -pdf`. The existing repository verification script checks the archived papers in `papers/`. This research folder is separate from that archive.
