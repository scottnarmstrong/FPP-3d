module

public import FPP3.Braids.ChainExponential
public import FPP3.Braids.ActiveAnnulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A dyadic power left after summing over residue classes
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace Classical

namespace FPP3

variable {Ω ι κ : Type*} [mΩ : MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]
variable {m n i j k N P : ℕ} {S T : Finset ℕ} {L : List ℕ}
variable {C D A B K ξ α β γ δ : ℝ} {G : Finset ι} {y z : κ} {E : Set Ω}
variable {F : ℕ → κ → MeasurableSpace Ω} {f : ℕ → ι → κ}
variable {J : ℕ → κ → ℕ → κ → Set Ω} {H : ℕ → κ → Set Ω} {V : ι → Set Ω}


theorem chain_decay (hP : 0 < P) :
    ∀ᶠ n : ℕ in atTop, (P:ℝ) * Real.exp (1-(n:ℝ)/P) ≤
      (dyadicSize n)^((1:ℝ)/(2*P)) := by
  have hp : (0:ℝ) < P := by exact_mod_cast hP
  filter_upwards [(tendsto_natCast_atTop_atTop (R:=ℝ)).eventually
    (eventually_ge_atTop ((1+Real.log P)*(2*P)))] with n hn
  have hl : Real.log 2 ≤ 1 := by
    linarith only [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ)<2)]
  have he := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg n)
  rw [Real.rpow_def_of_pos (dyadicSize_pos n),log_dyadicSize]
  conv_lhs =>
    lhs
    rw [← Real.exp_log hp]
  rw [← Real.exp_add,Real.exp_le_exp]
  field_simp
  linarith only [hn,he]

theorem chain_mesh_size (hα : 0 < α) (P : ℕ) :
    ∀ᶠ n : ℕ in atTop, 0 < n ∧ 2*(P:ℝ) ≤ α*n := by
  filter_upwards [eventually_gt_atTop 0,(tendsto_natCast_atTop_atTop (R:=ℝ)).eventually
    (eventually_ge_atTop (2*(P:ℝ)/α))] with n hn hh
  exact ⟨hn,(div_le_iff₀' hα).mp hh⟩

end FPP3
