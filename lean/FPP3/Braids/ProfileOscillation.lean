module

public import FPP3.Braids.ProfileOscillationPowers
public import FPP3.Braids.DirectedVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A four-fifths power oscillation estimate for the local profiles
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


theorem oscillationBoundary (hB : 1 ≤ B) (hH : 1 ≤ H) (hV : 0 ≤ V) (hv : V*H ≤ 1) :
    V*(2*B*H) + 3*oscillationTime B H*V^2 ≤ 8*B := by
  have hp := zero_le_one.trans hB
  have hq := zero_le_one.trans hH
  have hh : H^((6:ℝ)/5) ≤ H^2 :=
    (Real.rpow_le_rpow_of_exponent_le hH (by norm_num : (6:ℝ)/5 ≤ 2)).trans_eq (Real.rpow_two _)
  have he : H^2*V^2 ≤ 1 := by
    rw [mul_comm,← mul_pow]
    exact pow_le_one₀ (mul_nonneg hV hq) hv
  have hu := mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_right hh (sq_nonneg V)).trans he) hp
  unfold oscillationTime
  linarith only [hu,mul_le_mul_of_nonneg_left hv hp]

noncomputable def oscillationFactor (L B M : ℝ) :=
  8*B + (M*(1+6*B))^2 + 2*(L*(7*B)*(M*(1+6*B)))

theorem profileVariation_large (hL : 0 ≤ L) (hB : 1 ≤ B) (hH : 1 ≤ H)
    (hM : 1 ≤ M) (hV : 0 ≤ V) (hv : V*H ≤ 1) :
    profileVariation L V B (oscillationRadius B M H) (oscillationTime B H) (2*B*H)
      ≤ oscillationFactor L B M * H^((4:ℝ)/5) := by
  have hb := zero_le_one.trans hB
  have hp := zero_le_one.trans hH
  have hm := zero_le_one.trans hM
  have ht := oscillationTime_pos hB hH
  have he := oscillationError hL hB hH hM
  have hq := (oscillationBoundary hB hH hV hv).trans (le_mul_of_one_le_right
    (by positivity) (Real.one_le_rpow hH (by norm_num : (0:ℝ) ≤ 4/5)))
  have hh := oscillationKinetic hB hH M
  have hl := localErrorBound_nonneg hL (by positivity : 0 ≤ B+3*oscillationTime B H)
    (zero_le_one.trans (oscillationRadius_one hB hH hM))
  have hs := mul_le_of_le_one_right hl (shellTime_le_one (by positivity : 0 ≤ 3*oscillationTime B H))
  unfold profileVariation oscillationFactor
  have hu : 0 ≤ (M*(1+6*B))^2 * H^((4:ℝ)/5) := by positivity
  have hr : 0 ≤ 8*B * H^((4:ℝ)/5) := by positivity
  refine le_trans (b:=(8*B * H^((4:ℝ)/5) + (M*(1+6*B))^2 * H^((4:ℝ)/5)) +
    2*(L*(7*B)*(M*(1+6*B))*H^((4:ℝ)/5))) ?_ (le_of_eq (by ring))
  exact add_le_add (max_le (hq.trans (le_add_of_nonneg_right hu))
    ((min_le_left _ _).trans (hh.trans (le_add_of_nonneg_left hr))))
      (mul_le_mul_of_nonneg_left (hs.trans he) (by norm_num))

theorem DirectedProfile.oscillation (h : DirectedProfile X σ a b f V M)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hM : 1 ≤ M)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (ht' : |(t:ℝ)| ≤ B)
    (hH : 1 ≤ H) (hx : ‖x‖ ≤ H) (hy : ‖y‖ ≤ H) (hV : 0 ≤ V) (hv : V*H ≤ 1) :
    |f s x - f t y| ≤ oscillationFactor L B M * H^((4:ℝ)/5) := by
  have hp := zero_le_one.trans hB
  have hq := zero_le_one.trans hH
  have hd : arcDuration s t ≤ 2*B*H := by
    refine le_trans ?_ (le_mul_of_one_le_right (by positivity) hH)
    rw [arcDuration,two_mul]
    exact (abs_sub _ _).trans (add_le_add ht' hs')
  have he : dist x y ≤ 2*B*H := by
    have hh := (dist_le_norm_add_norm x y).trans (add_le_add hx hy)
    linarith only [hh,le_mul_of_one_le_left hq hB]
  exact (h.variation hc hL hM ha hb hs ht hB hs' ht' hH hx hy (oscillationTime_pos hB hH)
    (oscillationRadius_ge hB hH hM) hV (hd.trans (oscillationTime_le hB hH)) hd he).trans
    (profileVariation_large hL hB hH hM hV hv)

end FPP3
