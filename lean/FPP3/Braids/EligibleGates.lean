module

public import FPP3.Braids.MatchedSlope
public import FPP3.Braids.EligibleShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The price and slope data at every eligible gate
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


theorem PriceMatch.eligible (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ)
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hu : ControlledWindow X ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hu' : ControlledWindow Y ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hz : ‖p‖ ≤ R) (hz' : ‖p'‖ ≤ R)
    (ht : T ≤ freeMinimum X ℓ p + 4*B) (e₀ : BraidSpace) :
    let a := hatTime N (j-1)
    EligibleShift (familyGate X ℓ p q a c₀ R d₀).Nonempty
      (familyGate Y ℓ p' q' a (c₀+C-D) R d₀).Nonempty
      (familyMinimum X ℓ p q a c₀ R d₀) (familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀) T C
      (familySlope 1 N j ℓ p q e₀ a c₀ R d₀ X)
      (familySlope 1 N j ℓ p' q' e₀ a (c₀+C-D) R d₀ Y) := by
  have hh := hp.gate_iff hq hB hc hX hY hℓ (hatTime_mem hN _) hu hu' hz hz' ht
  refine ⟨hh.1,fun hg => ⟨hh.2 hg,?_⟩⟩
  exact hp.slope hq hB hc hX hY hℓ hN hj hj' hu hu' hz hz' (hg.2.trans ht) (hh.2 hg) e₀

theorem PriceMatch.responses (hp : PriceMatch X Y ℓ p p' (hatTime N (j-1)) (20*B) C)
    (hq : PriceMatch X Y ℓ q q' (hatTime N (j-1)) (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ)
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j)
    (hu : ControlledWindow X ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hu' : ControlledWindow Y ℓ (hatTime N (j-1)) (hatTime N (j+1)) R d₀ B)
    (hz : ‖p‖ ≤ R) (hz' : ‖p'‖ ≤ R)
    (hv : ‖q‖ ≤ R) (hv' : ‖q'‖ ≤ R)
    (ht : T ≤ freeMinimum X ℓ p + 4*B)
    (ht' : T-c₀ ≤ freeMinimum X ℓ q + 4*B) (e₀ : BraidSpace) :
    let a := hatTime N (j-1)
    let T₀ := comparisonCap X ℓ p q a (hatTime N (j+1)) c₀ R + B
    let T₁ := comparisonCap Y ℓ p' q' a (hatTime N (j+1)) (c₀+C-D) R + B
    T₀ = T → T₁ = T+C →
      familyResponse N j ℓ p' q' e₀ (c₀+C-D) R d₀ B Y =
        familyResponse N j ℓ p q e₀ c₀ R d₀ B X := by
  intro a T₀ T₁ h₀ h₁
  have hc' : |-c₀ - (freeMinimum X ℓ q - freeMinimum X ℓ p)| ≤ B := by
    rw [show -c₀ - (freeMinimum X ℓ q - freeMinimum X ℓ p) =
      -(c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)) by ring,abs_neg]
    exact hc
  have hl := hp.eligible hq hB hc hX hY hℓ hN hj hj' hu hu' hz hz' ht e₀
  have hr := hq.eligible hp hB hc' hX hY hℓ hN hj hj' hu hu' hv hv' ht' e₀
  dsimp only at hl hr
  rw [show -c₀+D-C = -(c₀+C-D) by ring] at hr
  have he := hl.response (hr.lag C)
  dsimp only [familyResponse]
  dsimp only [T₀,T₁,a] at h₀ h₁
  rw [h₀,h₁]
  exact he

end FPP3
