module

public import FPP3.Braids.BelowCap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equality of eligible values under a two-sided price match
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


theorem PriceMatch.gate_iff (hp : PriceMatch X Y ℓ p p' a (20*B) C)
    (hq : PriceMatch X Y ℓ q q' a (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hu : ControlledWindow X ℓ a b R d₀ B) (hu' : ControlledWindow Y ℓ a b R d₀ B)
    (hz : ‖p‖ ≤ R) (hz' : ‖p'‖ ≤ R) (ht : T ≤ freeMinimum X ℓ p + 4*B) :
    (GateBelow X ℓ p q a c₀ R d₀ T ↔ GateBelow Y ℓ p' q' a (c₀+C-D) R d₀ (T+C)) ∧
    (GateBelow X ℓ p q a c₀ R d₀ T →
      familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀ = familyMinimum X ℓ p q a c₀ R d₀ + C) := by
  have hc' : |c₀+C-D - (freeMinimum Y ℓ p' - freeMinimum Y ℓ q')| ≤ B := by
    rwa [hp.lag_shift hq]
  have hl := hp.gate_le hq hB hc hX hY hℓ ha hu hz ht
  have hr := hp.symm.gate_le hq.symm hB hc' hY hX hℓ ha hu' hz'
    (show T+C ≤ freeMinimum Y ℓ p' + 4*B by linarith only [ht,hp.2.1])
  rw [show c₀+C-D + -C - -D = c₀ by ring,show T+C + -C = T by ring] at hr
  refine ⟨⟨fun h => (hl h).1,fun h => (hr h).1⟩,fun h => ?_⟩
  exact le_antisymm (hl h).2 (by linarith only [(hr (hl h).1).2])

end FPP3
