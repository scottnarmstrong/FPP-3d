module

public import FPP3.Braids.GateMatch
public import FPP3.Braids.CommonContinuation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every optimal continuation below the cap can be reused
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


theorem PriceMatch.gate_suffix (hp : PriceMatch X Y ℓ p p' a (20*B) C)
    (hq : PriceMatch X Y ℓ q q' a (20*B) D) (hB : 0 ≤ B)
    (hc : |c₀ - (freeMinimum X ℓ p - freeMinimum X ℓ q)| ≤ B)
    (hX : RegularField X) (hY : RegularField Y) (hℓ : 0 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hu : ControlledWindow X ℓ a b R d₀ B) (hz : ‖p‖ ≤ R)
    (ht : familyMinimum X ℓ p q a c₀ R d₀ ≤ freeMinimum X ℓ p + 4*B)
    (hf : familyMinimum Y ℓ p' q' a (c₀+C-D) R d₀ = familyMinimum X ℓ p q a c₀ R d₀ + C)
    (hw : GateOptimum X ℓ p a (familyGate X ℓ p q a c₀ R d₀) w) :
    ∃ z, GateOptimum Y ℓ p' a (familyGate Y ℓ p' q' a (c₀+C-D) R d₀) z ∧
      (Icc a 1).EqOn w z := by
  have hs := familyGate_compact X ℓ p q a c₀ R d₀
  have he : throughPrice X ℓ p a (w a) = familyMinimum X ℓ p q a c₀ R d₀ :=
    hw.through hX.1 hX.2.1 hℓ ha hs
  have hm := he.le.trans ht
  have hg := hp.gate hq hB hc hX hY hℓ hu hz hm hw.2.1
  have he' := hp.2.2 (w a) (Or.inl (by linarith only [hm,hB]))
  have hd := (hw.profiles hX.1 hX.2.1 hℓ ha hs).2.future hp.1
  obtain ⟨z,hr,hz',hh,hv⟩ := matched_departure hY hℓ ha hd p'
  rw [he',he,← hf] at hv
  exact ⟨z,⟨hr,by rwa [hz'],hv⟩,hh⟩

theorem suffix_statistic_subset {A A' : RationalTrajectory → Prop}
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (ℓ : ℝ) (p p' e₀ : BraidSpace)
    (hu : ∀ w, A w → ∃ z, A' z ∧ (Icc (hatTime N (j-1)) 1).EqOn w z) :
    hatDot N j ℓ p e₀ '' {w | A w} ⊆ hatDot N j ℓ p' e₀ '' {w | A' w} := by
  rintro _ ⟨w,hw,rfl⟩
  obtain ⟨z,hz,he⟩ := hu w hw
  exact ⟨z,hz,(suffix_hat_eq he hN hj hj' ℓ p p' e₀).symm⟩

end FPP3
