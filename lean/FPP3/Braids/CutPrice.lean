module

public import FPP3.Braids.CommonFuture
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The shift of a minimum through a common time window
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


def CutWindow (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (u : ℚ)
    (S : Set BraidSpace) (T : ℝ) : Prop :=
  ∀ w, FreeNear X ℓ p T w → w u ∈ S

def CutMatch (X Y : RationalField) (ℓ : ℝ) (p p' : BraidSpace) (u : ℚ)
    (S : Set BraidSpace) (T C : ℝ) : Prop :=
  restrictRational u 1 X = restrictRational u 1 Y ∧
  CutWindow X ℓ p u S T ∧ CutWindow Y ℓ p' u S T ∧
  ∀ x ∈ S, arrivalPrice Y ℓ p' u x = arrivalPrice X ℓ p u x + C

theorem CutMatch.symm (hh : CutMatch X Y ℓ p p' u S T C) :
    CutMatch Y X ℓ p' p u S T (-C) := by
  refine ⟨hh.1.symm,hh.2.2.1,hh.2.1,fun x hx => ?_⟩
  rw [hh.2.2.2 _ hx]
  ring

theorem CutMatch.minimum_le (hh : CutMatch X Y ℓ p p' u S T C)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hℓ : 1 ≤ ℓ)
    (hu : u ∈ Icc (0:ℚ) 1) (ht : 0 ≤ T) :
    freeMinimum Y ℓ p' ≤ freeMinimum X ℓ p + C := by
  obtain ⟨w,hw⟩ := freeOptimizer_exists hX.1 hx hℓ p
  have he := hw.through_eq hX.1 hX.2.1 hx hℓ hu
  have hf := freeMinimum_le_through hY.1 hY.2.1 hy hℓ p' (w u) hu
  have hw' := hh.2.1 w (hw.increase ht)
  rw [throughPrice,hh.2.2.2 _ hw',← departurePrice_future hh.1 le_rfl] at hf
  unfold throughPrice at he
  linarith only [hf,he]

theorem CutMatch.minimum (hh : CutMatch X Y ℓ p p' u S T C)
    (hX : RegularField X) (hY : RegularField Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hℓ : 1 ≤ ℓ)
    (hu : u ∈ Icc (0:ℚ) 1) (ht : 0 ≤ T) :
    freeMinimum Y ℓ p' = freeMinimum X ℓ p + C := by
  refine le_antisymm (hh.minimum_le hX hY hx hy hℓ hu ht) ?_
  linarith only [hh.symm.minimum_le hY hX hy hx hℓ hu ht]

end FPP3
