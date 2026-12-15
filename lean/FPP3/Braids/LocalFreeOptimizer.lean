module

public import FPP3.Braids.WinnerTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transfer of a free optimizer confined on the hat interval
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}


theorem hatDot_eqOn (hN : 0 < N) (he : (Icc (0:ℚ) 1).EqOn w w') (j : ℕ)
    (ℓ : ℝ) (p e₀ : BraidSpace) : hatDot N j ℓ p e₀ w = hatDot N j ℓ p e₀ w' := by
  simp only [hatDot,hatFlux,initialGradient,he (left_mem_Icc.mpr zero_le_one),
    he (hatTime_mem hN _)]

theorem FreeNear.increase (h : FreeNear X ℓ p τ₀ w) (hle : τ₀ ≤ T) :
    FreeNear X ℓ p T w := by
  obtain ⟨d,hd,hh⟩ := h
  exact ⟨d,hd,fun z c hc => (hh z c hc).trans (add_le_add le_rfl hle)⟩

theorem SameLocalHat.freeMinimum_le (hh : SameLocalHat N j S X Y)
    (hX : RegularField X) (hY : RationalComposes Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hN : 0 < N) (hj : j ≤ N)
    (hℓ : 1 ≤ ℓ) (hw : FreeNear X ℓ p 0 w)
    (hs : ∀ t ∈ Icc (hatTime N (j-1)) (hatTime N (j+1)), w t ∈ S) :
    freeMinimum Y ℓ p ≤ freeMinimum X ℓ p := by
  have ha := hh.action hX.2.1 hY hN hj hs ((freeNear_iff_action hX.1 hx hℓ).mp hw)
  exact (freeMinimum_le_action hy hℓ p ha).trans_eq (by rw [sub_add_cancel,add_zero])

theorem SameLocalHat.free_transfer (hh : SameLocalHat N j S X Y)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hN : 0 < N) (hj : j ≤ N)
    (hℓ : 1 ≤ ℓ) (hw : FreeNear X ℓ p 0 w) (hw' : FreeNear Y ℓ p 0 w')
    (hs : ∀ t ∈ Icc (hatTime N (j-1)) (hatTime N (j+1)), w t ∈ S)
    (hs' : ∀ t ∈ Icc (hatTime N (j-1)) (hatTime N (j+1)), w' t ∈ S) :
    freeMinimum X ℓ p = freeMinimum Y ℓ p ∧ FreeNear Y ℓ p 0 w := by
  have he := le_antisymm (hh.symm.freeMinimum_le hY hX.1 hy hx hN hj hℓ hw' hs')
    (hh.freeMinimum_le hX hY.1 hx hy hN hj hℓ hw hs)
  refine ⟨he,(freeNear_iff_action hY.1 hy hℓ).mpr ?_⟩
  rw [← he]
  exact hh.action hX.2.1 hY.1 hN hj hs ((freeNear_iff_action hX.1 hx hℓ).mp hw)

end FPP3
