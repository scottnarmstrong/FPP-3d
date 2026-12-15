module

public import FPP3.Braids.MeshNegligible
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform confinement during the first mesh step
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}


theorem priceBarrier_eventually (hK : 1 ≤ K) (hR : 0 ≤ R) (hα : 2 < α) (hδ : 0 < δ) :
    ∀ᶠ h : ℝ in 𝓝[>] 0,
      8*(2*meshBudget K h+2*R+5)/priceBarrier δ < meshSteepness α h := by
  have hp := priceBarrier_pos hδ
  have he := meshSteepness_tendsto (sub_pos.mpr hα)
  filter_upwards [meshLog_tendsto.eventually (eventually_ge_atTop (1:ℝ)),
    he.eventually (eventually_gt_atTop (8*(4*K+2*R+5)/priceBarrier δ))] with h hh ht
  have hs : 1 ≤ meshLog h ^ 2 := one_le_pow₀ hh
  have hu : 8*(2*meshBudget K h+2*R+5) ≤ (meshLog h)^2 * (8*(4*K+2*R+5)) := by
    unfold meshBudget
    linarith only [hs,mul_le_mul_of_nonneg_right hs hR,
      mul_le_mul_of_nonneg_right hs (zero_le_one.trans hK)]
  refine (div_le_div_of_nonneg_right hu hp.le).trans_lt ?_
  rw [mul_div_assoc]
  refine (mul_lt_mul_of_pos_left ht (zero_lt_one.trans_le hs)).trans_eq ?_
  unfold meshSteepness
  rw [← Real.rpow_natCast,← Real.rpow_add (zero_lt_one.trans_le hh)]
  norm_num

theorem freeControl_mesh (hK : 1 ≤ K) (hR : 0 ≤ R) (hδ : 0 < δ) :
    ∀ᶠ h : ℝ in 𝓝[>] 0, freeControl (meshBudget K h) R * √h ≤ δ := by
  have hh := (powerBound_const (zero_le_one.trans hK)).mul
    ((powerBound_const zero_le_one).add (powerBound_id.pow 2))
  exact (hh.free (powerBound_const hR)).mesh_sqrt hδ

theorem FreeNear.initial_step (hw : FreeNear X ℓ p τ₀ w) (hX : RationalComposes X)
    (h : UnitEnvelope X K) (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1)
    (hδ : 0 < δ) (he : 8*(2*K+2*R+5)/priceBarrier δ < ℓ)
    (hm : freeControl K R * √H ≤ δ) (hu : u ∈ Icc (0:ℚ) 1) (ht : (u:ℝ) ≤ H) :
    dist (w u) p < 2*δ := by
  have hi := hw.initial_near hX h hK hℓ hp hτ hδ he
  have hl := (hw.control hX h hK hℓ hp hτ).2.2 u hu 0 (left_mem_Icc.mpr zero_le_one)
  have hc := (freeControl_bounds (zero_le_one.trans hK) ((norm_nonneg _).trans hp)).1
  have ha : 0 ≤ (u:ℝ) := by exact_mod_cast hu.1
  rw [Rat.cast_zero,sub_zero,abs_of_nonneg ha] at hl
  have hh := hl.trans ((mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt ht)
    (zero_le_one.trans hc)).trans hm)
  linarith only [hh,hi,dist_triangle (w u) (w 0) p]

end FPP3
