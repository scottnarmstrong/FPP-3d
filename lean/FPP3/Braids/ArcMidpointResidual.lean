module

public import FPP3.Braids.ArcResidual
public import FPP3.Braids.ArcWindowPrice
public import FPP3.Braids.ArcExtension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The midpoint case of the weighted displacement inequality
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


noncomputable def arcAllowance (L K : ℝ) := 8 * (27*L + K + 2)

theorem arcAllowance_nonneg (hL : 0 ≤ L) (hK : 0 ≤ K) : 0 ≤ arcAllowance L K := by
  unfold arcAllowance
  positivity

theorem ArcTrial.midpoint (h : ArcTrial w a b s H B M) (hw : ArcWindow r a b s B)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hK : 0 ≤ K) (hn : NearArc X a b v K w)
    (he : ArcEnds a b s l) (ht : t ∈ Icc a b) (hst : s ≠ t)
    (hu : 2*arcDuration s t ≤ arcDuration s l) :
    ∃ d : ℝ, 2*dist (w s) (w t) ≤ pathDoubling*M*arcScale H B s t + d ∧
      d^2 ≤ arcAllowance L K * (M*(arcScale H B s t)^2) := by
  obtain ⟨m,hm,hm₁,hm₂,hm₃⟩ := hn.extend he ht hst hu
  let U := max B (arcDuration s t)
  have hU : B ≤ U := le_max_left _ _
  have hU' : arcDuration s t ≤ U := le_max_right _ _
  have hp := arcDuration_pos hst
  have hh : arcDuration s m ≤ 2*U := by rw [hm₁]; linarith only [hU']
  have hs := (he.mem (ht.1.trans ht.2)).1
  have hd : arcDuration s s ≤ 2*U := by rw [arcDuration_self];linarith only [hp,hU']
  have hf : arcDuration s t ≤ 2*U := by linarith only [hp,hU']
  refine ⟨2*dist (w s) (w t)-dist (w s) (w m),by
    unfold arcScale
    linarith only [h.double hU hm hh],?_⟩
  have h₁ := arcError_negative hp.le (h.error hw hc hL hU hU' hs ht hd hf)
  have h₂ := arcError_negative hp.le (h.error hw hc hL hU hU' ht hm hf hh)
  have h₃ := arcError_positive hp.le (h.error hw hc hL hU hU' hs hm hd hh)
  rw [hm₂] at h₂
  rw [hm₁] at h₃
  have hk := mul_le_mul_of_nonneg_right
    (pathScale_slack h.1 (h.2.1.trans hU) hU' h.2.2.1) hK
  have hl := kinetic_midpoint_residual hp (w s) (w t) (w m)
  have ha := mul_le_mul_of_nonneg_left hm₃ hp.le
  have ho : 0 ≤ (27*L+K+4) * (M*(pathScale H U)^2) :=
    mul_nonneg (by positivity) (mul_nonneg (zero_le_one.trans h.2.2.1) (sq_nonneg _))
  change _ ≤ arcAllowance L K * (M*(pathScale H U)^2)
  unfold arcAllowance
  linarith only [hl,h₁,h₂,h₃,hk,ha,ho]

end FPP3
