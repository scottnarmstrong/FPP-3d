module

public import FPP3.Braids.NearArc
public import FPP3.Braids.PathConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finiteness of the weighted supremum for a near geodesic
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


theorem NearArc.bounded (h : NearArc X a b v K w) (hX : GlobalEnvelope X) (hab : a ≤ b) :
    BddAbove ((fun t => ‖w t‖) '' Icc a b) := by
  obtain ⟨C,hC,hc⟩ := hX a b
  let T := (b:ℝ)-a
  let P := rationalCost X a b (w a) (w b) + K
  let R := ‖w a‖ + ‖w b‖
  let G := confinementRadius T C R P
  have ht : 0 ≤ T := sub_nonneg.mpr (by exact_mod_cast hab)
  have he : ‖w a‖ ≤ R := le_add_of_nonneg_right (norm_nonneg _)
  have hf : ‖w b‖ ≤ R := le_add_of_nonneg_left (norm_nonneg _)
  refine ⟨max R G,?_⟩
  rintro _ ⟨t,hu,rfl⟩
  rcases hu.1.eq_or_lt with hh | ha
  · subst t
    exact he.trans (le_max_left _ _)
  rcases hu.2.eq_or_lt with hh | hb
  · subst t
    exact hf.trans (le_max_left _ _)
  have h₁ := hc.potential hC ht le_rfl le_rfl ha.le hb.le w (by positivity : 0 ≤ 3*C+1)
  have h₂ := hc.potential hC ht le_rfl ha.le hb.le le_rfl w hC
  have h₃ : rationalCost X a t (w a) (w t) + rationalCost X t b (w t) (w b) ≤ P :=
    h.1 _ _ _ le_rfl ha hb le_rfl
  rw [linkCost_strict _ _ ha] at h₁
  rw [linkCost_strict _ _ hb] at h₂
  rw [rationalCost_apply _ ha,rationalCost_apply _ hb] at h₃
  refine le_trans ?_ (le_max_right R G)
  have h₄ := mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ 4*C+1)
  have h₅ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hC
    (by linarith : C ≤ 3*C+1) 2) ht
  change ‖w t‖ ≤ G
  unfold G confinementRadius
  linarith only [h₁,h₂,h₃,h₄,h₅,le_abs_self P]

noncomputable def arcScale (H B : ℝ) (s t : ℚ) :=
  pathScale H (max B (arcDuration s t))

theorem arcScale_one (hH : 1 ≤ H) (B : ℝ) (s t : ℚ) : 1 ≤ arcScale H B s t :=
  pathScale_one hH ((arcDuration_nonneg _ _).trans (le_max_right _ _))

theorem NearArc.ratio_bounded (h : NearArc X a b v K w) (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hH : 1 ≤ H) (B : ℝ) (s : ℚ) :
    BddAbove ((fun t => dist (w s) (w t) / arcScale H B s t) '' Icc a b) := by
  obtain ⟨R,hR⟩ := h.bounded hX hab
  refine ⟨‖w s‖+R,?_⟩
  rintro _ ⟨t,ht,rfl⟩
  exact (div_le_self dist_nonneg (arcScale_one hH B s t)).trans
    ((dist_le_norm_add_norm _ _).trans (add_le_add le_rfl (hR (mem_image_of_mem _ ht))))

end FPP3
