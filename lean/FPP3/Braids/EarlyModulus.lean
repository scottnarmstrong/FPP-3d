module

public import FPP3.Braids.EarlyGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic modulus before the asymptotic threshold
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {η v t' u' : ℝ} {D : BraidCost}

noncomputable def earlySlope (L Q W b : ℝ) : ℝ := (2*b*(L+W)+2*L)/Q

theorem earlySlope_pos (hL : 0 < L) (hQ : 0 < Q) (hW : 0 < W) (hb : 0 ≤ b) :
    0 < earlySlope L Q W b := by
  unfold earlySlope
  positivity

theorem early_modulus {ρ : Pt 2 → ℝ} (hρ : Measurable ρ)
    (hb : 0 ≤ b) (hb' : ∀ z, ρ z ≤ b)
    (hL : 0 < L) (hQ : 0 < Q) (hW : 0 < W)
    (ht : |t-t'| ≤ η) (hu : |u-u'| ≤ η) (hε : earlySlope L Q W b*η ≤ ε)
    (B : ℝ) : HasEndpointModulus (directedCost ρ L Q W) t u t' u' B η ε := by
  intro x y p q _ _ _ _ hx hy
  have hh := abs_le.mp (passage_move hρ hb hb'
    (braidPoint_move hL hW ht hx) (braidPoint_move hL hW hu hy))
  have ht₁ := mul_le_mul_of_nonneg_right (abs_le.mp ht).1 hL.le
  have ht₂ := mul_le_mul_of_nonneg_right (abs_le.mp ht).2 hL.le
  have hu₁ := mul_le_mul_of_nonneg_right (abs_le.mp hu).1 hL.le
  have hu₂ := mul_le_mul_of_nonneg_right (abs_le.mp hu).2 hL.le
  refine le_trans ?_ hε
  rw [directedCost,directedCost,← sub_div,abs_div,abs_of_pos hQ,earlySlope,div_mul_eq_mul_div]
  refine div_le_div_of_nonneg_right (abs_le.mpr ⟨?_,?_⟩) hQ.le
  · linarith only [hh.1,ht₁,hu₂]
  · linarith only [hh.2,ht₂,hu₁]

end FPP3
