module

public import FPP3.Braids.RenewalMemory
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Each fixed time slab is resampled from its own data
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem restrictRational_idempotent (u v : ℝ) (X : RationalField) :
    restrictRational u v (restrictRational u v X) = restrictRational u v X := by
  funext i
  by_cases h : u ≤ stepStart i ∧ stepEnd i ≤ v
  · exact restrictRational_eq h.1 h.2 _
  rw [restrictRational_zero h,restrictRational_zero h]

theorem exterior_renewal_band (hν : MomentLimit ν) (hst : s < t)
    (u v : ℝ) (E : Set BraidSpace) :
    ∃ L : Kernel RationalField RationalField, ∀ᵐ X ∂(ν : Measure RationalField),
      (renewal (ν : Measure RationalField) (exteriorInfo_le u v E) X).map (restrictRational s t) =
        L (restrictRational s t X) :=
  renewal_memory (restrictRational_continuous s t).measurable (restrictRational_idempotent _ _)
    (restInfo_le s t) (exteriorInfo_le u v E)
    (band_independent hν.1.1.2.2.2.2.2.1 hst)
    (fun _ hA => exteriorInfo_split_ae hν hA s t)

theorem shell_interval_strict (t : ℚ) (σ : Bool) (j : ℕ) :
    shellStart t σ j < shellStop t σ j := by
  unfold shellStart shellStop
  refine add_lt_add_left (mul_lt_mul_of_pos_left ?_ (dyadicRat_pos j)) _
  cases σ <;> norm_num [shellLeft,shellRight]

theorem shellLocal_renewal (hν : MomentLimit ν) (t : ℚ)
    (u v : ℕ → ℝ) (E : ℕ → Set BraidSpace) :
    ShellLocal ν t (fun k => renewal (ν : Measure RationalField) (exteriorInfo_le (u k) (v k) (E k))) :=
  fun _k => ⟨renewal_stationary _ _,fun σ j =>
    exterior_renewal_band hν (shell_interval_strict t σ j) _ _ _⟩

end FPP3
