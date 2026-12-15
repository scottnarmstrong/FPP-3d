module

public import FPP3.Braids.KineticWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The local uniform Euclidean limit and the metric correction
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}

noncomputable def recordExcess (L : ℕ → ℝ) (M : ℝ) (j : ℕ) : BraidCost :=
  distanceExcess (L j) (recordScale M j (L j)) (recordWidth M j (L j))

noncomputable def recordMetricError (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : BraidCost :=
  fun t u x y =>
    (passageTime (convolutionDensity f σ ω) (recordPoint L M j t x) (recordPoint L M j u y) -
      dist (recordPoint L M j t x) (recordPoint L M j u y)) / recordScale M j (L j)

theorem critical_euclidean (h : CriticalRecords P F M L)
    (hδ : 0 < δ) (B : ℝ) (hε : 0 < ε) :
    ∀ᶠ j in atTop, ∀ t u : ℝ, ∀ x y : BraidSpace,
      δ ≤ u-t → ‖x‖ ≤ B → ‖y‖ ≤ B →
      |recordExcess L M j t u x y - kinetic (u-t) x y| ≤ ε := by
  have hh := (critical_scale_ratio h).mul_const ((2*B^2/δ)^2/(2*δ))
  rw [zero_mul] at hh
  filter_upwards [hh.eventually (ge_mem_nhds hε)] with j hj
  intro t u x y hs hx hy
  have hl := critical_length_pos h j
  exact (distanceExcess_window hl (recordScale_pos h.1 j hl)
    (recordWidth_square h.1 j hl) hδ hs hx hy).trans hj

theorem record_field_split (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2))
    (t u : ℝ) (x y : BraidSpace) :
    recordField f σ L M j ω t u x y = recordMetricError f σ L M j ω t u x y + recordExcess L M j t u x y := by
  unfold recordField directedCost recordMetricError recordPoint recordExcess distanceExcess
  rw [← add_div,sub_add_sub_cancel]

theorem critical_correction (h : CriticalRecords P F M L)
    (hδ : 0 < δ) (B : ℝ) (hε : 0 < ε)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) :
    ∀ᶠ j in atTop, ∀ t u : ℝ, ∀ x y : BraidSpace,
      δ ≤ u-t → ‖x‖ ≤ B → ‖y‖ ≤ B →
      ∀ ω, |fieldCorrection (recordField f σ L M j ω) t u x y - recordMetricError f σ L M j ω t u x y| ≤ ε := by
  filter_upwards [critical_euclidean h hδ B hε] with j hj
  intro t u x y hs hx hy ω
  rw [fieldCorrection,record_field_split,sub_right_comm,add_sub_cancel_left]
  exact hj t u x y hs hx hy

end FPP3
