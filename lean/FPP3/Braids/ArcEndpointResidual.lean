module

public import FPP3.Braids.ArcMidpointResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The near-boundary case of the weighted displacement inequality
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


theorem ArcTrial.slope (h : ArcTrial w a b s H B M) (hr : 0 < r)
    (hv : v ≤ (r:ℝ)^((21:ℝ)/100)) (hu : 0 < u) (hu' : u ≤ U) (hu'' : u ≤ 1/(r:ℝ))
    (hU : B ≤ U) (hl : l ∈ Icc a b) (hd : arcDuration s l ≤ 2*U) :
    u * (v * dist (w s) (w l)) ≤ 2 * (M * (pathScale H U)^2) := by
  have hh := pathScale_slope h.1 (h.2.1.trans hU) hu hu' hr hu'' hv
  have ht := zero_le_one.trans (pathScale_one h.1 (zero_le_one.trans (h.2.1.trans hU)))
  rw [← mul_assoc]
  exact (mul_le_mul hh (h.distance hU hl hd) dist_nonneg ht).trans_eq (by ring)

theorem ArcTrial.endpoint (h : ArcTrial w a b s H B M) (hw : ArcWindow r a b s B)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hK : 0 ≤ K) (hn : NearArc X a b v K w)
    (hr : 0 < r) (hv : v ≤ (r:ℝ)^((21:ℝ)/100)) (he : ArcEnds a b s l)
    (ht : t ∈ Icc a b) (hst : s ≠ t)
    (hu : arcDuration s l ≤ 2*arcDuration s t) (hu' : arcDuration s l ≤ 1/(r:ℝ)) :
    (2*dist (w s) (w t))^2 ≤ arcAllowance L K * (M*(arcScale H B s t)^2) := by
  obtain ⟨m,hm,hm₃⟩ := hn.whole he ht
  let U := max B (arcDuration s t)
  have hU : B ≤ U := le_max_left _ _
  have hU' : arcDuration s t ≤ U := le_max_right _ _
  have hp := arcDuration_pos hst
  obtain ⟨hs,hl⟩ := he.mem (ht.1.trans ht.2)
  have hh : arcDuration s l ≤ 2*U := by linarith only [hu,hU']
  have hd : arcDuration s s ≤ 2*U := by rw [arcDuration_self];linarith only [hp,hU']
  have hf : arcDuration s t ≤ 2*U := by linarith only [hp,hU']
  have hx := h.norm hU hm ((he.distance hm).trans hh)
  have h₁ := arcError_negative hp.le (h.error hw hc hL hU hU' hs ht hd hf)
  have h₂ := arcError_negative hp.le (h.error hw hc hL hU hU' ht hl hf hh)
  have h₃ := arcError_positive hp.le (hw.price hc hL h.1 h.2.2.1 hU hU' hs hl hd hh hx hx)
  rw [show kinetic (arcDuration s l) (w m) (w m) = 0 by simp [kinetic],mul_zero,zero_add] at h₃
  have hk := mul_le_mul_of_nonneg_right
    (pathScale_slack h.1 (h.2.1.trans hU) hU' h.2.2.1) hK
  have ha := mul_le_mul_of_nonneg_left hm₃ hp.le
  have ho := mul_nonneg hp.le (kinetic_duration_nonneg t l (w t) (w l))
  have hs' := h.slope hr hv hp hU' ((he.distance ht).trans hu') hU hl hh
  rw [kinetic_endpoint_residual hp]
  change _ ≤ arcAllowance L K * (M*(pathScale H U)^2)
  unfold arcAllowance
  linarith only [h₁,h₂,h₃,hk,ha,ho,hs']

end FPP3
