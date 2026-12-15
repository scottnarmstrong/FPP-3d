module

public import FPP3.Braids.CellScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform estimates on pairs of cells at every fixed short duration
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C V : ℝ}
variable {X : Setting 2} {D : ℝ}

theorem cell_estimate (h : CriticalRecords P F M L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b) (hX : X.IsNormalized)
    (hp : ∀ j, ProfileScale X (recordAmplitude M j) (criticalIndex j) (L j)) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℝ, 0 < s → s ≤ 1 → ∀ B : ℝ,
      ∀ᶠ j in atTop, ∀ (t u : ℝ) (p q : BraidSpace),
      u-t ∈ Icc s (2*s) → ‖p‖ ≤ B → ‖q‖ ≤ B →
      ∃ U : X.Ω → ℝ, IsOs X.P 1 (C*s^((1:ℝ)/3)) U ∧
        (∀ ω, 0 ≤ U ω) ∧ ∀ ω, ∀ x y, dist x p ≤ s^((2:ℝ)/3) → dist y q ≤ s^((2:ℝ)/3) →
        |(X.passTime ω (recordPoint L M j t x) (recordPoint L M j u y) -
          dist (recordPoint L M j t x) (recordPoint L M j u y)) / recordScale M j (L j)| ≤ U ω := by
  obtain ⟨D,hD,hh⟩ := extended_profile (by decide : 1 ≤ 2) h hb hb' hX hp
    (by norm_num : (0:ℝ) < 6)
  refine ⟨_,cellBudget_pos hb hD,?_⟩
  intro s hs hs' B
  filter_upwards [hh,cell_distances h hs B,cell_scale_upper h hs,
    (tendsto_recordAmplitude h.1).eventually (eventually_ge_atTop 1)] with j hj hd he hA
  intro t u p q htu hp' hq'
  obtain ⟨hr,hr',hw⟩ := hd t u p q htu hp' hq'
  exact cell_metric_estimate h hs hs' hD hA hj hb hb' rfl hr hr' hw
    (he _ ((mul_pos hs (critical_length_pos h j)).trans_le hr.1) hr.2)

end FPP3
