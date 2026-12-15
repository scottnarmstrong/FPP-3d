module

public import FPP3.Braids.VisitTimes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Surrounding the first and last visit by nearby rational points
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
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}

theorem action_uniform (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hw : ActionLe X w (Icc a b) a b D) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ d ∈ Icc a b, ∀ e ∈ Icc a b, d ≤ e → (e:ℝ)-d ≤ δ →
      dist (w d) (w e) ≤ ε := by
  obtain ⟨K,hK,hl⟩ := hX a b
  let T := (b:ℝ)-(a:ℝ)
  have ht : 0 ≤ T := sub_nonneg.mpr (by exact_mod_cast hab)
  let A := actionModulus T K ‖w a‖ D
  have ha : 0 ≤ A := sqrt_nonneg _
  refine ⟨(ε/(A+1))^2,by positivity,?_⟩
  intro d hd e he hde hδ
  refine (action_modulus hl hK ht le_rfl (Subset.refl _) (left_mem_Icc.mpr hab)
    (right_mem_Icc.mpr hab) le_rfl hw hd he hde).trans ?_
  have h₁ := Real.sqrt_le_sqrt hδ
  rw [Real.sqrt_sq (by positivity : 0 ≤ ε/(A+1))] at h₁
  refine (mul_le_mul (le_add_of_nonneg_right zero_le_one) h₁ (sqrt_nonneg _) (by positivity)).trans ?_
  exact le_of_eq (mul_div_cancel₀ _ (by positivity))

def visits (E : Set BraidSpace) (w : RationalTrajectory) (a b : ℚ) : Set ℚ :=
  {u | u ∈ Icc a b ∧ w u ∈ E}

def EnclosingCuts (E U : Set BraidSpace) (w : RationalTrajectory) (a b d e : ℚ) : Prop :=
  a ≤ d ∧ d < e ∧ e ≤ b ∧ w d ∈ U ∧ w e ∈ U ∧
  (∀ i ∈ Icc a d, a = d ∨ w i ∉ E) ∧ (∀ i ∈ Icc e b, e = b ∨ w i ∉ E)


theorem enclosing_cuts (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D)
    (hs : (visits E w a b).Nonempty) (hε : 0 < ε)
    (hU : ∀ x ∈ E, closedBall x ε ⊆ E') :
    ∃ d e, EnclosingCuts E E' w a b d e := by
  obtain ⟨δ,hδ,hu⟩ := action_uniform hX hab.le hw hε
  obtain ⟨d,e,ha,hde,hb,hl,hr,⟨i,hi,hdi,hdi'⟩,⟨j,hj,hje,hje'⟩⟩ :=
    visit_cuts (fun _ hu => hu.1) hs hab hδ
  have hd : d ∈ Icc a b := ⟨ha,hde.le.trans hb⟩
  have he : e ∈ Icc a b := ⟨ha.trans hde.le,hb⟩
  refine ⟨d,e,ha,hde,hb,hU _ hi.2 ?_,hU _ hj.2 ?_,?_,?_⟩
  · exact mem_closedBall.mpr (hu d hd i hi.1 hdi hdi')
  · rw [mem_closedBall,dist_comm]
    exact hu j hj.1 e he hje hje'
  · intro l hh
    exact or_iff_not_imp_left.mpr fun hne hin =>
      ((hl l ⟨Icc_subset_Icc le_rfl hd.2 hh,hin⟩).resolve_left hne).not_ge hh.2
  · intro l hh
    exact or_iff_not_imp_left.mpr fun hne hin =>
      ((hr l ⟨Icc_subset_Icc he.1 le_rfl hh,hin⟩).resolve_left hne).not_ge hh.1

end FPP3
