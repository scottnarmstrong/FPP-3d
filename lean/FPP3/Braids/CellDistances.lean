module

public import FPP3.Braids.CellPowers
public import FPP3.Braids.CriticalEuclidean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separation of the two small endpoint cells
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}

theorem cell_distances (h : CriticalRecords P F M L) (hs : 0 < s) (B : ℝ) :
    ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      dist (recordPoint L M j t p) (recordPoint L M j u q) ∈ Icc (s*L j) (3*s*L j) ∧
      256 ≤ dist (recordPoint L M j t p) (recordPoint L M j u q) ∧
      256 * (√2 * (s^((2:ℝ)/3) * recordWidth M j (L j))) ≤ dist (recordPoint L M j t p) (recordPoint L M j u q) := by
  let A := max (2*B) (256*√2*s^((2:ℝ)/3))
  have he := (critical_width_ratio h).const_mul A
  rw [mul_zero] at he
  have ht := Tendsto.const_mul_atTop hs (tendsto_critical_length h)
  filter_upwards [he.eventually (ge_mem_nhds hs),
    ht.eventually (eventually_ge_atTop (256:ℝ))] with j hj h₀
  intro t u p q htu hp hq
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hd : dist p q ≤ 2*B := by
    rw [dist_eq_norm,two_mul]
    exact (norm_sub_le _ _).trans (add_le_add hp hq)
  rw [← mul_div_assoc,div_le_iff₀ hl] at hj
  have h₁ : s * L j ≤ dist (recordPoint L M j t p) (recordPoint L M j u q) :=
    (mul_le_mul_of_nonneg_right htu.1 hl.le).trans (braidPoint_dist_lower _ _ _ _ _ _)
  refine ⟨⟨h₁,?_⟩,h₀.trans h₁,?_⟩
  · have hh := (mul_le_mul_of_nonneg_right (hd.trans (le_max_left _ _)) hw.le).trans hj
    refine (braidPoint_dist_upper hl.le hw.le (sub_nonneg.mp (hs.le.trans htu.1)) p q).trans ?_
    linarith only [hh,mul_le_mul_of_nonneg_right htu.2 hl.le]
  · have hh := (mul_le_mul_of_nonneg_right (le_max_right _ _) hw.le).trans hj
    linarith only [hh,h₁]

end FPP3
