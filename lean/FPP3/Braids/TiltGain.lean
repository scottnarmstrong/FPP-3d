module

public import FPP3.Braids.TiltCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing the tilt before the fine-scale loss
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}
variable {a₀ s₀ t₀ b₀ p₂ q₂ θ₀ U₀ Z₀ F₀ : ℝ} {β₀ α₀ γ₀ : ℝ}


def TiltGain (β a ρ θ η : ℝ) :=
  θ ∈ Ioc (0:ℝ) 1 ∧ η ∈ Ioc (0:ℝ) (1/4) ∧
  (51:ℝ)/20*η < a*θ/2*ρ/log 2 ∧
  (51:ℝ)/20*η < β-3*θ/log 2 ∧ (51:ℝ)/20*η < 1-3*θ/log 2

theorem tilt_gain (hβ : 0 < β) (ha : 0 < a₀) (hρ : 0 < ρ) :
    ∃ θ η : ℝ, TiltGain β a₀ ρ θ η := by
  have hp := Real.log_pos (by norm_num : (1:ℝ) < 2)
  let θ := min 1 (min 1 β * log 2 / 6)
  have ht : 0 < θ := lt_min zero_lt_one (by positivity)
  have hh : 3*θ/log 2 < min 1 β := by
    rw [div_lt_iff₀ hp]
    have hm : 0 < min 1 β * log 2 := by positivity
    linarith only [hm,show θ ≤ min 1 β * log 2 / 6 from min_le_right _ _]
  let c := min (a₀*θ/2*ρ/log 2) (min 1 β - 3*θ/log 2)
  have hc : 0 < c := lt_min (by positivity) (sub_pos.mpr hh)
  let η := min (1/4) (c/4)
  have he : 0 < η := lt_min (by norm_num) (by positivity)
  have hu : (51:ℝ)/20*η < c := by
    linarith only [hc,show η ≤ c/4 from min_le_right _ _]
  have hi := hu.trans_le (show c ≤ min 1 β - 3*θ/log 2 from min_le_right _ _)
  exact ⟨θ,η,⟨ht,min_le_left _ _⟩,⟨he,min_le_left _ _⟩,hu.trans_le (min_le_left _ _),
    hi.trans_le (sub_le_sub (min_le_right _ _) le_rfl),
    hi.trans_le (sub_le_sub (min_le_left _ _) le_rfl)⟩

end FPP3
