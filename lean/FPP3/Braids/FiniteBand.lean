module

public import FPP3.Braids.ExteriorSplit
public import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence of an observed slab and two finite outside windows
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem triple_band (hi : RationalIndependent ν) (hst : s ≤ t) (l r : ℚ) :
    Indep (bandInfo l s ⊔ bandInfo t r) (bandInfo s t) (ν : Measure RationalField) := by
  let a : Fin 3 → ℚ := fun i => if i = 0 then s else if i = 1 then l else t
  let b : Fin 3 → ℚ := fun i => if i = 0 then t else if i = 1 then s else r
  let F : Fin 3 → MeasurableSpace RationalField := fun i => bandInfo (a i) (b i)
  have he : Pairwise (Function.onFun Disjoint fun i => Ioo (a i:ℝ) (b i)) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp [a,b,Function.onFun,hst] at hij ⊢
  have hh : iIndep F (ν : Measure RationalField) :=
    hi (Fin 3) (fun i => (a i:ℝ)) (fun i => (b i:ℝ)) he
  let U : Set (Fin 3) := {1,2}
  let V : Set (Fin 3) := {0}
  have hd : Disjoint U V := by simp [U,V]
  have hw := indep_iSup_of_disjoint (m:=F) (fun _ => bandInfo_le _ _) hh hd
  refine indep_of_indep_of_le hw (sup_le ?_ ?_) ?_
  · exact le_iSup_of_le (1:Fin 3) (le_iSup_of_le (by simp [U]) le_rfl)
  · exact le_iSup_of_le (2:Fin 3) (le_iSup_of_le (by simp [U]) le_rfl)
  exact le_iSup_of_le (0:Fin 3) (le_iSup_of_le (by simp [V]) le_rfl)

end FPP3
