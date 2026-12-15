module

public import FPP3.Braids.PathConfinement
public import FPP3.Braids.RestoreLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A maximal inequality for bounded trajectories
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


theorem maximal_absorption {I : Type*} {S : Set I} {V : I → ℝ}
    (hs : S.Nonempty) (hb : BddAbove (V '' S)) (hH : H ≤ B)
    (hu : ∀ M : ℝ, H ≤ M → (∀ t ∈ S, V t ≤ M) → ∀ t ∈ S, 2 * V t ≤ B + M) :
    ∀ t ∈ S, V t ≤ B := by
  let M := max H (sSup (V '' S))
  have he (t : I) (ht : t ∈ S) : V t ≤ M :=
    (le_csSup hb (mem_image_of_mem V ht)).trans (le_max_right _ _)
  have hh := hu M (le_max_left _ _) he
  have hc : sSup (V '' S) ≤ (B+M)/2 := by
    refine csSup_le (hs.image V) ?_
    rintro _ ⟨t,ht,rfl⟩
    linarith only [hh t ht]
  have hm : M ≤ B := by
    rcases max_choice H (sSup (V '' S)) with h | h
    · exact h.trans_le hH
    change M = _ at h
    linarith only [h,hc]
  exact fun t ht => (he t ht).trans hm

theorem RationalGeodesic.bounded (hg : RationalGeodesic X g a b)
    (hX : RegularField X) (hab : a ≤ b) :
    BddAbove ((fun t => ‖(g t).1‖) '' Icc a b) := by
  obtain ⟨K,hK,hh⟩ := hX.2.1 a b
  let T := (b:ℝ)-a
  have ht : 0 ≤ T := sub_nonneg.mpr (by exact_mod_cast hab)
  refine ⟨confinementRadius T K ‖(g a).1‖ ((g b).2 - (g a).2),?_⟩
  rintro _ ⟨t,hu,rfl⟩
  exact budget_confinement (w:=fun t => (g t).1) (p₀:=fun t => (g t).2)
    hh hK ht le_rfl (geodesic_fitsBudget hg) (left_mem_Icc.mpr hab)
    (right_mem_Icc.mpr hab) hu hu le_rfl le_rfl

end FPP3
