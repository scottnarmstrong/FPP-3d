module

public import FPP3.Braids.WinnerDefect
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Agreement on a later interval and the terminal price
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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


theorem restriction_subinterval (hh : restrictRational s t X = restrictRational s t Y)
    (ha : s ≤ (a:ℝ)) (hb : (b:ℝ) ≤ t) :
    restrictRational a b X = restrictRational a b Y := by
  funext i
  by_cases hi : (a:ℝ) ≤ stepStart i ∧ stepEnd i ≤ b
  · have he := congrFun hh i
    rw [restrictRational_eq (ha.trans hi.1) (hi.2.trans hb),
      restrictRational_eq (ha.trans hi.1) (hi.2.trans hb)] at he
    rw [restrictRational_eq hi.1 hi.2,restrictRational_eq hi.1 hi.2,he]
  rw [restrictRational_zero hi,restrictRational_zero hi]

theorem departurePrice_future (hh : restrictRational a 1 X = restrictRational a 1 Y)
    (hab : a ≤ b) (x : BraidSpace) : departurePrice X b x = departurePrice Y b x := by
  have he := restriction_subinterval hh (by exact_mod_cast hab : (a:ℝ) ≤ b)
    (by simp : ((1:ℚ):ℝ) ≤ 1)
  rw [Rat.cast_one] at he
  rw [← departurePrice_restrict,← departurePrice_restrict Y,he]

theorem Departs.future (hw : Departs X a x w)
    (hh : restrictRational a 1 X = restrictRational a 1 Y) : Departs Y a x w := by
  refine ⟨hw.1,?_⟩
  rw [← departurePrice_future hh le_rfl]
  exact action_restriction_eq (restriction_subinterval hh le_rfl (by simp)) hw.2

theorem suffix_hat_eq (hw : (Icc (hatTime N (j-1)) 1).EqOn w w')
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (ℓ : ℝ) (p p' e₀ : BraidSpace) :
    hatDot N j ℓ p e₀ w = hatDot N j ℓ p' e₀ w' := by
  have hc := hatTime_cut hN hj
  have ha := hw (left_mem_Icc.mpr (hatTime_mem hN _).2)
  have hu := hw (show hatTime N j ∈ Icc _ 1 from ⟨hc.1,(hatTime_mem hN _).2⟩)
  have hb := hw (show hatTime N (j+1) ∈ Icc _ 1 from ⟨hc.2.2.le,(hatTime_mem hN _).2⟩)
  simp only [hatDot,ite_eq_right hj'.ne',hatFlux,Nat.add_sub_cancel,ha,hu,hb]

end FPP3
