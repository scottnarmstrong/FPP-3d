module

public import FPP3.Braids.ExchangeTestsBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common finite list on every sufficiently regular partition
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}

theorem uniform_opportunities (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ (B : ℝ) (M : ℕ), 0 ≤ B ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∃ m : ℕ, 0 < m ∧ m ≤ M ∧ ∀ (τ : ℕ → ℚ) (N : ℕ), LargeBlocks τ N → ∀ H : ℝ,
        (fieldPairLaw ν).real {V | ¬ AllOpportunities τ N m H B V} ≤
          (2*(⌈H⌉₊:ℝ)+3)^2 * (4*exp (-(N:ℝ))) := by
  have hr' : ρ ≤ 1 := by linarith
  obtain ⟨B,R,hB,_,hg⟩ := uniform_good_starts hρ hr' (by norm_num : (0:ℝ) < 1/4)
  obtain ⟨C,hC,hc⟩ := uniform_cell_moment hρ hr' zero_lt_one
    (by norm_num : (0:ℝ)<4) zero_lt_one zero_le_one
  obtain ⟨M,hh⟩ := uniform_exchange hρ hr B (exp_pos (-testCost (listCost C) (1/8)))
  refine ⟨B,M,hB,?_⟩
  intro ν hν
  obtain ⟨m,hm,ht⟩ := hh ν hν
  have hs := hν.scaled hr
  refine ⟨m,ht.1,hm,?_⟩
  intro τ N hτ H
  exact opportunity_failure hs hτ (zero_le_one.trans hC) hc ht (hg ν hs τ N hτ.timed H)

end FPP3
