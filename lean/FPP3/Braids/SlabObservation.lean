module

public import FPP3.Braids.HatIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A countable code for all actions confined to a space-time slab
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


abbrev SlabIndex := ℕ × countableBasis RationalTrajectory × ℚ

abbrev SlabCode := SlabIndex → ℝ

noncomputable def slabTest (a b : ℚ) (S : Set BraidSpace) (u : SlabIndex) :
    Set RationalField :=
  actionHit (pathWindow (Icc a b) S u.1 u.1 ∩ closure u.2.1.val) (Icc a b) a b u.2.2

noncomputable def slabCode (a b : ℚ) (S : Set BraidSpace) (X : RationalField) : SlabCode :=
  fun i => (slabTest a b S i).indicator (fun _ => 1) X

theorem slabCode_spatial (hab : a < b) (hs : IsClosed S) :
    Measurable[spatialActionInfo S] (slabCode a b S) := by
  let : MeasurableSpace RationalField := spatialActionInfo S
  refine Measurable.of_eval fun i => measurable_const.indicator ?_
  exact actionHit_spatial hab (Nat.cast_nonneg i.1)
    ((pathWindow_compact hs _ _ _).inter_right isClosed_closure) inter_subset_left _

theorem slabCode_measurable (hab : a < b) (hs : IsClosed S) :
    Measurable (slabCode a b S) :=
  (slabCode_spatial hab hs).mono (spatialActionInfo_le S) le_rfl

theorem slabCode_restrict (a b : ℚ) (S : Set BraidSpace) (X : RationalField) :
    slabCode a b S (restrictRational a b X) = slabCode a b S X := by
  funext i
  have he : restrictRational a b X ∈ slabTest a b S i ↔ X ∈ slabTest a b S i :=
    Set.ext_iff.mp (actionHit_restrict (a:=(a:ℝ)) (b:=(b:ℝ)) (s:=a) (t:=b) le_rfl le_rfl
      (pathWindow (Icc a b) S i.1 i.1 ∩ closure i.2.1.val) i.2.2) X
  by_cases h : X ∈ slabTest a b S i
  · rw [slabCode,slabCode,indicator_of_mem (he.mpr h),indicator_of_mem h]
  rw [slabCode,slabCode,indicator_of_notMem (he.not.mpr h),indicator_of_notMem h]

theorem slabCode_test (h : slabCode a b S X = slabCode a b S Y) (i : SlabIndex) :
    X ∈ slabTest a b S i ↔ Y ∈ slabTest a b S i := by
  have he := congrFun h i
  by_cases hx : X ∈ slabTest a b S i <;> by_cases hy : Y ∈ slabTest a b S i <;>
    simp [slabCode,hx,hy] at he ⊢

theorem slabCode_window (h : slabCode a b S X = slabCode a b S Y)
    (hw : w ∈ pathWindow (Icc a b) S n n) (D : ℝ) :
    ActionLe X w (Icc a b) a b D ↔ ActionLe Y w (Icc a b) a b D :=
  simultaneous_actions _ _ _ _ (fun U q => slabCode_test h (n,U,q)) w hw D

end FPP3
