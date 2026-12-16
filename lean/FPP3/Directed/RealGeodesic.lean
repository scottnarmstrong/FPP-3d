module

public import FPP3.Directed.ArcCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A continuous minimizing path between every ordered pair of space-time points
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

/-- Optimality holds on every subinterval of the trip, including at the
two original endpoints. -/
def RealGeodesic (X : RealField) (a b : ℝ) (γ : C(ℝ,BraidSpace)) : Prop :=
  ∀ s t u : ℝ, a ≤ s → s < t → t < u → u ≤ b →
    realCost X s u (γ s) (γ u) =
      realCost X s t (γ s) (γ t) + realCost X t u (γ t) (γ u)

def HasRealGeodesics (X : RealField) : Prop :=
  ∀ a b : ℝ, a < b → ∀ x y : BraidSpace,
    ∃ (γ : C(ℝ,BraidSpace)) (R : ℝ), 0 ≤ R ∧ γ a = x ∧ γ b = y ∧
      (∀ s t : ℝ, a ≤ s → s < t → t ≤ b → dist (γ s) (γ t) ≤ R * √(t-s)) ∧
      RealGeodesic X a b γ

theorem real_geodesics (hc : CostComposes (realCost X))
    (h : GlobalEnvelope (restrictTimes X)) : HasRealGeodesics X := by
  intro a b hab x y
  obtain ⟨K,hK,he⟩ := real_envelope h a b
  have hp := sub_pos.mpr hab
  obtain ⟨w,R,hR,hx,hy,hmod,hg⟩ := rational_arc (blockField_composes hc hab)
    (blockField_envelope he hab) (mul_nonneg hp.le hK) x y
  let f (t : ℝ) := (t-a)/(b-a)
  have h₀ : f a = 0 := by simp [f]
  have h₁ : f b = 1 := div_self hp.ne'
  have hf : StrictMono f :=
    fun _ _ ht => div_lt_div_of_pos_right (sub_lt_sub_right ht a) hp
  have hleft (s) (hs : a ≤ s) : 0 ≤ f s := h₀.ge.trans (hf.monotone hs)
  have hright (u) (hu : u ≤ b) : f u ≤ 1 := (hf.monotone hu).trans_eq h₁
  let γ : C(ℝ,BraidSpace) := ⟨w ∘ f,w.continuous.comp
    ((continuous_id.sub continuous_const).div_const _)⟩
  have ht (s) : intervalTime a b (f s) = s := by
    unfold intervalTime f
    rw [mul_div_cancel₀ _ hp.ne']
    ring
  have hγ (s) : γ s = w (f s) := rfl
  refine ⟨γ,R/√(b-a),by positivity,by rw [hγ,h₀,hx],by rw [hγ,h₁,hy],?_,?_⟩
  · intro s t hs hst ht
    refine (hmod _ _ (hleft _ hs) (hf hst) (hright _ ht)).trans_eq ?_
    have heq : f t - f s = (t-s)/(b-a) := by unfold f; ring
    rw [heq,Real.sqrt_div (sub_pos.mpr hst).le]
    ring
  intro s t u hs hst htu hu
  have hh := blockArcCost_split hab hg (hleft _ hs) (hf hst) (hf htu) (hright _ hu)
  simp only [blockArcCost,ht] at hh
  exact hh

end FPP3
