module

public import FPP3.Braids.FineSpreadScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Small probability for diameter loss after the change
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}


def spreadPair (ℓ : ℝ) (p : BraidSpace) (V δ : ℝ) :=
  measuredSpread ℓ 0 V δ ∪ measuredSpread ℓ p V δ

theorem measurableSet_spreadPair (ℓ : ℝ) (p : BraidSpace) (V δ : ℝ) :
    MeasurableSet (spreadPair ℓ p V δ) :=
  (measurableSet_measuredSpread _ _ _ _).union (measurableSet_measuredSpread _ _ _ _)

theorem measuredSpread_prob (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ) :
    (ν : Measure RationalField).real (measuredSpread ℓ p₀ V δ) =
      (ν : Measure RationalField).real (freeSpread ℓ p₀ V δ) := by
  have he : measuredSpread ℓ p₀ V δ =ᵐ[(ν : Measure RationalField)] freeSpread ℓ p₀ V δ := by
    filter_upwards [hν.1.regular,hν.1.unit_budget] with X hx hu
    exact propext (measuredSpread_iff ⟨hx,hu⟩ hℓ)
  exact congrArg ENNReal.toReal (measure_congr he)

theorem spreadPair_prob (hν : MomentLimit ν) (hα : 0 ≤ α) (hR : 0 ≤ R) :
    ∀ᶠ n in atTop, ∀ p : BraidSpace, ‖p‖ ≤ R →
      (ν : Measure RationalField).real (spreadPair (meshSteepness α (dyadicSize n)) p
        ((dyadicSize n)^((3:ℝ)/20)) ((dyadicSize n)^((1:ℝ)/100))) ≤ (dyadicSize n)^((1:ℝ)/25) := by
  have hf := free_diameter hν.1 hα hR zero_lt_one zero_lt_one
  filter_upwards [dyadicSize_small.eventually hf,dyadic_gap_power
    (by norm_num : (1:ℝ)/25 < 1/20) (by norm_num : (0:ℝ) ≤ 2)] with n hn hc
  intro p hp
  have hl := meshSteepness_one hα (dyadicSize_pos n) (dyadicSize_le n)
  have he := hn _ hl le_rfl
  simp only [one_mul] at he
  refine (measureReal_union_le _ _).trans ?_
  rw [measuredSpread_prob hν hl,measuredSpread_prob hν hl]
  refine (add_le_add (he 0 (by simpa only [norm_zero] using hR)) (he p hp)).trans ?_
  rwa [← two_mul]

end FPP3
