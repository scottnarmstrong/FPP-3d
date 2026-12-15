module

public import FPP3.Braids.ActionWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact additivity of rational action over adjacent intervals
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}

theorem fitsBudget_join_interval (hX : RationalComposes X) {γ : BudgetPath}
    (hl : FitsBudget X γ (Icc a u)) (hr : FitsBudget X γ (Icc u b)) :
    FitsBudget X γ (Icc a b) := by
  intro i hi j hj hij
  rcases le_or_gt j u with hj' | hj'
  · exact hl _ ⟨hi.1,hij.le.trans hj'⟩ _ ⟨hj.1,hj'⟩ hij
  rcases le_or_gt u i with hi' | hi'
  · exact hr _ ⟨hi',hi.2⟩ _ ⟨hj'.le,hj.2⟩ hij
  exact budget_step_trans hX
    (hl _ ⟨hi.1,hi'.le⟩ _ (right_mem_Icc.mpr (hi.1.trans hi'.le)) hi')
    (hr _ (left_mem_Icc.mpr (hj'.le.trans hj.2)) _ ⟨hj'.le,hj.2⟩ hj')

theorem actionLe_join (hX : RationalComposes X) (ha : a ≤ u) (hb : u ≤ b)
    (hl : ActionLe X w (Icc a u) a u D₁) (hr : ActionLe X w (Icc u b) u b D₂)
    (hD : D₁ + D₂ ≤ D) : ActionLe X w (Icc a b) a b D := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff ha).mp hl
  obtain ⟨q,hq,hq'⟩ := (actionLe_interval_iff hb).mp hr
  let r : ℚ → ℝ := fun i => if i ≤ u then p i else p u + (q i - q u)
  have he (i : ℚ) (hi : u ≤ i) : r i = p u + (q i - q u) := by
    rcases hi.eq_or_lt with rfl | hi
    · simp [r]
    · simp [r,hi.not_ge]
  refine actionLe_of_budget ⟨r,?_,fitsBudget_join_interval (u := u) hX ?_ ?_⟩
  · rw [he b hb,show r a = p a from ite_eq_left ha]
    linarith only [hp,hq,hD]
  · exact fitsBudget_eqOn hp' (fun _ hi => Prod.ext rfl (ite_eq_left hi.2).symm)
  · intro i hi j hj hij
    change X (rationalStep i j hij) (w i,w j) ≤ r j - r i
    rw [he i hi.1,he j hj.1]
    have hh := budget_link hq' hi hj hij.le
    rw [linkCost_strict _ _ hij] at hh
    linarith only [hh]

theorem actionLe_split (ha : a ≤ u) (hb : u ≤ b)
    (hw : ActionLe X w (Icc a b) a b D) :
    ∃ D₁ D₂ : ℝ, ActionLe X w (Icc a u) a u D₁ ∧
      ActionLe X w (Icc u b) u b D₂ ∧ D₁ + D₂ ≤ D := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff (ha.trans hb)).mp hw
  exact ⟨p u - p a,p b - p u,
    actionLe_of_budget ⟨p,le_rfl,fitsBudget_mono hp' (Icc_subset_Icc le_rfl hb)⟩,
    actionLe_of_budget ⟨p,le_rfl,fitsBudget_mono hp' (Icc_subset_Icc ha le_rfl)⟩,by linarith⟩

theorem actionLe_split_iff (hX : RationalComposes X) (ha : a ≤ u) (hb : u ≤ b) :
    ActionLe X w (Icc a b) a b D ↔ ∃ D₁ D₂ : ℝ, ActionLe X w (Icc a u) a u D₁ ∧
      ActionLe X w (Icc u b) u b D₂ ∧ D₁ + D₂ ≤ D :=
  ⟨actionLe_split ha hb,fun ⟨_,_,hl,hr,hd⟩ => actionLe_join hX ha hb hl hr hd⟩

end FPP3
