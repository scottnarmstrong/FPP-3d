module

public import FPP3.Braids.PathModulus
public import FPP3.Braids.PathWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact windows recover every bounded-action witness
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}

theorem actionLe_eqOn (hS : S ⊆ Icc a b) (ha : a ∈ S) (hb : b ∈ S)
    (hw : ActionLe X w S a b D) (he : S.EqOn w w') : ActionLe X w' S a b D := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_iff_budget hS ha hb).mp hw
  refine actionLe_of_budget ⟨p,hp,fitsBudget_eqOn hp' ?_⟩
  intro i hi
  exact Prod.ext (he hi) rfl

theorem action_zero_window (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hS : S ⊆ Icc a b) (ha : a ∈ S) (hb : b ∈ S)
    (hx : ‖w a‖ ≤ B) (hw : ActionLe X w S a b D) (hE : ∀ i ∈ S, w i ∈ E) :
    S.indicator w ∈ pathWindow S E (confinementRadius H K B D) (actionModulus H K B D) := by
  have hB := (norm_nonneg _).trans hx
  obtain ⟨p,hp,hp'⟩ := (actionLe_iff_budget hS ha hb).mp hw
  refine ⟨?_,?_,?_⟩
  · intro i _
    rw [mem_closedBall,dist_zero_right]
    by_cases hi : i ∈ S
    · rw [indicator_of_mem hi]
      exact budget_confinement h hK hH hT hp' ha hb hi (hS hi) hx hp
    · rw [indicator_of_notMem hi,norm_zero]
      exact confinementRadius_nonneg hH hK hB D
  · intro i hi
    rw [indicator_of_mem hi]
    exact hE i hi
  · intro i hi j hj hij
    rw [indicator_of_mem hi,indicator_of_mem hj]
    exact action_modulus h hK hH hT hS ha hb hx hw hi hj hij.le

def LocalTrajectories (S : Set ℚ) (V : Set RationalTrajectory) : Prop :=
  ∀ ⦃w w' : RationalTrajectory⦄, S.EqOn w w' → w ∈ V → w' ∈ V

theorem action_witness_window (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hS : S ⊆ Icc a b) (ha : a ∈ S) (hb : b ∈ S) (hV : LocalTrajectories S V)
    (hx : ∀ w ∈ V, ‖w a‖ ≤ B) (hE : ∀ w ∈ V, ∀ i ∈ S, w i ∈ E) :
    X ∈ actionHit V S a b D ↔ X ∈ actionHit
      (V ∩ pathWindow S E (confinementRadius H K B D) (actionModulus H K B D)) S a b D := by
  constructor
  · rintro ⟨w,hw,hc⟩
    have he : S.EqOn w (S.indicator w) := fun i hi => (indicator_of_mem hi w).symm
    exact ⟨_,⟨hV he hw, action_zero_window h hK hH hT hS ha hb (hx _ hw) hc (hE _ hw)⟩,
      actionLe_eqOn hS ha hb hc he⟩
  · rintro ⟨w,hw,hc⟩
    exact ⟨w,hw.1,hc⟩

theorem action_witness_exhaustion (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hS : S ⊆ Icc a b) (ha : a ∈ S) (hb : b ∈ S) (hV : LocalTrajectories S V)
    (hE : ∀ w ∈ V, ∀ i ∈ S, w i ∈ E) :
    X ∈ actionHit V S a b D ↔ ∃ n : ℕ,
      X ∈ actionHit (V ∩ pathWindow S E n n) S a b D := by
  constructor
  · rintro ⟨w,hw,hc⟩
    obtain ⟨n,hn⟩ := exists_nat_ge (max (confinementRadius H K ‖w a‖ D)
      (actionModulus H K ‖w a‖ D))
    have he : S.EqOn w (S.indicator w) := fun i hi => (indicator_of_mem hi w).symm
    exact ⟨n,_,⟨hV he hw,pathWindow_mono (le_max_left _ _ |>.trans hn)
      (le_max_right _ _ |>.trans hn)
      (action_zero_window h hK hH hT hS ha hb le_rfl hc (hE _ hw))⟩,
      actionLe_eqOn hS ha hb hc he⟩
  · rintro ⟨_,w,hw,hc⟩
    exact ⟨w,hw.1,hc⟩

end FPP3
