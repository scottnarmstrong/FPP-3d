module

public import FPP3.Braids.ProfileJointCut
public import FPP3.Braids.LocalEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A correction bound for either orientation of a short profile chord
-/

public section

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


theorem arcDuration_variation (s t m : ℚ) :
    |arcDuration s m - arcDuration t m| ≤ arcDuration s t := by
  refine abs_le.mpr ⟨?_,?_⟩
  · linarith only [arcDuration_triangle t m s,arcDuration_comm t s]
  linarith only [arcDuration_triangle s m t]

theorem localHorizon_arc (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b)
    (ht : t ∈ Icc a b) (hD : 1 ≤ D) (hs' : |(s:ℝ)| ≤ D) (ht' : |(t:ℝ)| ≤ D) :
    LocalHorizon r s t D :=
  ⟨hD,ha.trans hs.1,ht.2.trans hb,(abs_le.mp hs').1,(abs_le.mp ht').2⟩

theorem profile_time_radius (hs : |(s:ℝ)| ≤ B) (ht : arcDuration s t ≤ 3*u) :
    |(t:ℝ)| ≤ B+3*u := by
  have hh : |(t:ℝ)| ≤ arcDuration s t + |(s:ℝ)| := by
    simpa only [arcDuration,sub_add_cancel] using abs_add_le ((t:ℝ)-s) (s:ℝ)
  linarith only [hs,ht,hh]

theorem LocalCorrection.short_arc (h : LocalCorrection X r L) (hL : 0 ≤ L)
    (ha : -(1/r) ≤ a) (hb : b ≤ 1/r) (hs : s ∈ Icc a b) (ht : t ∈ Icc a b)
    (hB : 1 ≤ B) (hs' : |(s:ℝ)| ≤ B) (hu : 0 < u) (ht' : arcDuration s t ≤ 3*u)
    (hR : 1 ≤ R) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    |arcError X s t x y| ≤ localErrorBound L (B+3*u) R * shellTime (3*u) := by
  have hd : 1 ≤ B+3*u := by linarith only [hB,hu]
  have hp := zero_le_one.trans hd
  have hr := zero_le_one.trans hR
  have hh : |(s:ℝ)| ≤ B+3*u := by linarith only [hs',hu]
  have he := profile_time_radius hs' ht'
  have hf : L*(B+3*u)^((58:ℝ)/100)*shellTime (arcDuration s t)*R^((1:ℝ)/100) ≤
      localErrorBound L (B+3*u) R * shellTime (3*u) := by
    have hc := shellTime_mono (arcDuration_nonneg s t) ht'
    unfold localErrorBound
    exact (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hc
      (show 0 ≤ L*(B+3*u)^((58:ℝ)/100) by positivity))
      (show 0 ≤ R^((1:ℝ)/100) by positivity)).trans_eq (by ring)
  refine le_trans ?_ hf
  rcases lt_trichotomy s t with ho | rfl | ho
  · rw [arcError_ordered _ ho.le,arcDuration_ordered ho.le]
    exact h _ _ _ (localHorizon_arc ha hb hs ht hd hh he) ho _ hR _ _ hx hy
  · rw [arcError,arcCost_self,arcDuration_self,kinetic,mul_zero,div_zero,sub_zero,abs_zero]
    have hq := shellTime_nonneg (le_refl (0:ℝ))
    positivity
  rw [arcError_comm,arcError_ordered _ ho.le,arcDuration_comm,arcDuration_ordered ho.le]
  exact h _ _ _ (localHorizon_arc ha hb ht hs hd he hh) ho _ hR _ _ hy hx

end FPP3
