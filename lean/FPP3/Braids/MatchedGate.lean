module

public import FPP3.Braids.LowPrices
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Agreement of strict preference tests near low entrances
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


theorem PriceMatch.strict_delay (hp : PriceMatch X Y ℓ p p' a (20*B) C)
    (hq : PriceMatch X Y ℓ q q' a (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hy : throughPrice X ℓ p a y ≤ freeMinimum X ℓ p + 8*B)
    (hd : c₀ + C - D < entranceDelay Y ℓ p' q' a y) :
    c₀ < entranceDelay X ℓ p q a y := by
  rw [entranceDelay_diff] at hd ⊢
  have he := hp.2.2 y (Or.inl (by linarith only [hy,hB]))
  have hf := hq.2.2 y (Or.inr (by linarith only [he,hy,(abs_le.mp hc).1,hq.2.1,hB,hd]))
  linarith only [hd,he,hf]

theorem PriceMatch.gate (hp : PriceMatch X Y ℓ p p' a (20*B) C)
    (hq : PriceMatch X Y ℓ q q' a (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ)
    (hu : ControlledWindow X ℓ a b R d₀ B) (hz : ‖p‖ ≤ R)
    (hx : throughPrice X ℓ p a x ≤ freeMinimum X ℓ p + 4*B)
    (hg : x ∈ familyGate X ℓ p q a c₀ R d₀) :
    x ∈ familyGate Y ℓ p' q' a (c₀+C-D) R d₀ := by
  have hm := (entranceGate_iff (entranceDelay_continuous hX.2.1 hℓ p q a)).mp hg
  refine (entranceGate_iff (entranceDelay_continuous hY.2.1 hℓ p' q' a)).mpr
    ⟨hm.1,fun y hy => ?_⟩
  have he : dist x y ≤ d₀ := by
    rw [dist_comm]
    linarith only [hy,dist_nonneg (x:=y) (y:=x)]
  have hh := (abs_le.mp ((hu.2 x hm.1).2 y he p hz)).1
  by_contra! h
  exact (hm.2 _ hy).not_gt (hp.strict_delay hq hB hc (by linarith only [hh,hx,hB]) h)

end FPP3
