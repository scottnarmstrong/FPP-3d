module

public import FPP3.Braids.CanonicalConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The directed costs in the original fluctuation units
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}

abbrev BraidSpace := EuclideanSpace ℝ (Fin 2)

abbrev BraidCost := ℝ → ℝ → BraidSpace → BraidSpace → ℝ

noncomputable def braidPoint (L W t : ℝ) (x : BraidSpace) : Pt 2 :=
  WithLp.toLp 2 (t*L,W • x)

noncomputable def kinetic (s : ℝ) (x y : BraidSpace) : ℝ :=
  dist x y ^ 2 / (2*s)

noncomputable def distanceExcess (L Q W : ℝ) : BraidCost :=
  fun t u x y => (dist (braidPoint L W t x) (braidPoint L W u y) - (u-t)*L)/Q

noncomputable def directedCost (σ : Pt 2 → ℝ) (L Q W : ℝ) : BraidCost :=
  fun t u x y => (passageTime σ (braidPoint L W t x) (braidPoint L W u y) - (u-t)*L)/Q

noncomputable def fieldCorrection (D : BraidCost) : BraidCost :=
  fun t u x y => D t u x y - kinetic (u-t) x y

noncomputable def recordPoint (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t : ℝ) (x : BraidSpace) : Pt 2 :=
  braidPoint (L j) (recordWidth M j (L j)) t x

noncomputable def recordField (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : BraidCost :=
  directedCost (convolutionDensity f σ ω) (L j) (recordScale M j (L j)) (recordWidth M j (L j))

end FPP3
