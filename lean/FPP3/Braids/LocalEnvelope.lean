module

public import FPP3.Braids.LocalCorrection
public import FPP3.Braids.KineticWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact interval prices and a uniform linear envelope in local units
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


noncomputable def localErrorBound (L D R : ℝ) :=
  L * D^((58:ℝ)/100) * R^((1:ℝ)/100)

theorem localErrorBound_nonneg (hL : 0 ≤ L) (hD : 0 ≤ D) (hR : 0 ≤ R) :
    0 ≤ localErrorBound L D R := by
  unfold localErrorBound
  positivity

theorem LocalCorrection.uniform (h : LocalCorrection X r L) (hL : 0 ≤ L)
    (hh : LocalHorizon r a b D) (hab : a < b) (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    |rationalError X a b x y| ≤ localErrorBound L D R := by
  have hp := zero_le_one.trans hh.1
  have hr := zero_le_one.trans hR
  have ht := shellTime_le_one (sub_nonneg.mpr (show (a:ℝ) ≤ b by exact_mod_cast hab.le))
  exact (h a b D hh hab R hR x y hx hy).trans
    (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (by positivity) ht) (by positivity))

theorem LocalCorrection.linear (h : LocalCorrection X r L) (hL : 0 ≤ L)
    (hh : LocalHorizon r a b D) : LinearEnvelope X a b (L*D^((58:ℝ)/100)) := by
  intro s t hs hst ht x y
  have hd := zero_le_one.trans hh.1
  have hx := norm_nonneg x
  have hy := norm_nonneg y
  have hr : 1 ≤ 1 + ‖x‖ + ‖y‖ := by linarith only [hx,hy]
  refine (h.uniform hL (hh.sub hs ht) hst hr (by linarith only [hy])
    (by linarith only [hx])).trans ?_
  exact mul_le_mul_of_nonneg_left ((Real.rpow_le_rpow_of_exponent_le hr
    (by norm_num : (1:ℝ)/100 ≤ 1)).trans_eq (Real.rpow_one _)) (by positivity)

theorem LocalCorrection.price_lower (h : LocalCorrection X r L) (hL : 0 ≤ L)
    (hh : LocalHorizon r a b D) (hab : a < b) (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    -localErrorBound L D R ≤ rationalCost X a b x y := by
  have he := (abs_le.mp (h.uniform hL hh hab hR hx hy)).1
  have hp := kinetic_nonneg (sub_pos.mpr (show (a:ℝ) < b by exact_mod_cast hab)) x y
  unfold rationalError at he
  linarith only [he,hp]

theorem LocalCorrection.price_upper (h : LocalCorrection X r L) (hL : 0 ≤ L)
    (hh : LocalHorizon r a b D) (hδ : 0 < δ) (hab : δ ≤ (b:ℝ)-a)
    (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    rationalCost X a b x y ≤ 2*R^2/δ + localErrorBound L D R := by
  have ht : a < b := by exact_mod_cast sub_pos.mp (hδ.trans_le hab)
  have he := (abs_le.mp (h.uniform hL hh ht hR hx hy)).2
  unfold rationalError at he
  linarith only [he,kinetic_window hδ hab hx hy]

end FPP3
