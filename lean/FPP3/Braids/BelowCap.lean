module

public import FPP3.Braids.MatchedCap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# How the gated minimum changes below the cap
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
variable {p' q' : BraidSpace} {S' : Set BraidSpace} {w₁ w₂ : RationalTrajectory}


def GateBelow (X : RationalField) (ℓ : ℝ) (p q : BraidSpace) (a : ℚ)
    (c₀ R d₀ T : ℝ) : Prop :=
  (familyGate X ℓ p q a c₀ R d₀).Nonempty ∧ familyMinimum X ℓ p q a c₀ R d₀ ≤ T

theorem PriceMatch.gate_le (hp : PriceMatch X Y ℓ p p' a (20*B) C)
    (hq : PriceMatch X Y ℓ q q' a (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hu : ControlledWindow X ℓ a b R d₀ B) (hz : ‖p‖ ≤ R)
    (ht : T ≤ freeMinimum X ℓ p + 4*B)
    (hg : GateBelow X ℓ p q a c₀ R d₀ T) :
    GateBelow Y ℓ p' q' a (c₀+C-D) R d₀ (T+C) ∧
    familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀ ≤ familyMinimum X ℓ p q a c₀ R d₀ + C := by
  have hs := familyGate_compact X ℓ p q a c₀ R d₀
  obtain ⟨w,hw⟩ := gateOptimum_exists hX.1 hX.2.1 hℓ ha p hs hg.1
  have he : throughPrice X ℓ p a (w a) = familyMinimum X ℓ p q a c₀ R d₀ :=
    hw.through hX.1 hX.2.1 hℓ ha hs
  have hm := he.le.trans (hg.2.trans ht)
  have hy := hp.gate hq hB hc hX hY hℓ hu hz hm hw.2.1
  have he' := hp.2.2 (w a) (Or.inl (by linarith only [hm,hB]))
  have hf : familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀ ≤ throughPrice Y ℓ p' a (w a) :=
    gateMinimum_le_through hY.1 hY.2.1 hℓ ha p' (familyGate_compact _ _ _ _ _ _ _ _) hy
  rw [he',he] at hf
  exact ⟨⟨⟨_,hy⟩,hf.trans (add_le_add hg.2 le_rfl)⟩,hf⟩

theorem PriceMatch.lag_shift (hp : PriceMatch X Y ℓ p p' a T C)
    (hq : PriceMatch X Y ℓ q q' a T D) (c₀ : ℝ) :
    c₀+C-D - (freeMinimum Y ℓ p' - freeMinimum Y ℓ q') =
      c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q) := by
  rw [hp.2.1,hq.2.1]
  ring

end FPP3
