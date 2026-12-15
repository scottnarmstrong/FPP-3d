module

public import FPP3.Braids.FamilySlope
public import FPP3.Braids.LocalFreeOptimizer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Agreement of restricted slopes at available winners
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


def UniqueFree (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (w : RationalTrajectory) : Prop :=
  FreeNear X ℓ p 0 w ∧ ∀ z, FreeNear X ℓ p 0 z → (Icc (0:ℚ) 1).EqOn z w

theorem Optimum.unique_free (hw : Optimum ν ℓ p P₀) (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ) :
    ∀ᵐ X ∂(ν : Measure RationalField), UniqueFree X ℓ p (P₀ X) := by
  filter_upwards [hw.2,free_unique hν.perturbation hℓ p] with X hn hu
  exact ⟨hn,fun w h => hu _ _ h hn⟩

theorem UniqueFree.gate_slope (hw : UniqueFree X ℓ p w)
    (hX : RegularField X) (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (ha : a ∈ Icc (0:ℚ) 1)
    (hN : 0 < N) (hs : IsCompact S) (hx : w a ∈ S) (j : ℕ) (e₀ : BraidSpace) :
    gateSlope 1 N j ℓ p e₀ a S X = hatDot N j ℓ p e₀ w := by
  have he := hw.1.gate_eq hX.1 hX.2.1 h hℓ ha hs hx
  obtain ⟨u,hu⟩ := gateOptimum_exists hX.1 hX.2.1 (zero_le_one.trans hℓ) ha p hs ⟨_,hx⟩
  have ht (z : RationalTrajectory) (hz : GateOptimum X ℓ p a S z) :
      hatDot N j ℓ p e₀ z = hatDot N j ℓ p e₀ w := by
    refine hatDot_eqOn hN (hw.2 z (freeNear_of_action h hℓ ?_)) _ _ _ _
    rw [add_zero,← he]
    exact hz.2.2
  have hm : (fun z => hatDot N j ℓ p e₀ z) '' {z | GateOptimum X ℓ p a S z} =
      {hatDot N j ℓ p e₀ w} := by
    ext d
    constructor
    · rintro ⟨z,hz,rfl⟩
      exact ht z hz
    · rintro (rfl : d = _)
      exact ⟨u,hu,ht u hu⟩
  simp only [gateSlope,one_mul,gateStatistic,hm,csInf_singleton]

end FPP3
