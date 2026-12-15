module

public import FPP3.Braids.PairRows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Applying the exchange list at a prescribed starting cube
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

def LargeBlocks (τ : ℕ → ℚ) (N : ℕ) : Prop :=
  StrictMono τ ∧ ∀ j < N, τ (j+1)-τ j ∈ Icc (3:ℚ) 4

theorem LargeBlocks.timed (h : LargeBlocks τ N) : TimedBlocks τ N := by
  refine ⟨h.1,fun j hj => ⟨?_,?_⟩⟩
  · exact (show (1:ℝ) ≤ 3 by norm_num).trans
      (show (3:ℝ) ≤ (τ (j+1):ℝ)-τ j by exact_mod_cast (h.2 j hj).1)
  exact_mod_cast (h.2 j hj).2

def exchangeFailure (τ : ℕ → ℚ) (m : ℕ) (K B R : ℝ) (p : BraidSpace) (j : Fin N)
    (k : BraidLabel) : Set (RationalField × RationalField) :=
  pairTranslate (τ j.val) (labelPosition 1 k) ⁻¹'
    (readyBlock m K B R p (τ (j.val+1)-τ j.val))ᶜ

theorem exchangeFailure_measurable (hm : 0 < m) (τ : ℕ → ℚ) (K B R : ℝ) (p : BraidSpace)
    (j : Fin N) (k : BraidLabel) : MeasurableSet (exchangeFailure τ m K B R p j k) :=
  ((translateRational_continuous _ _).measurable.prodMap
    (translateRational_continuous _ _).measurable)
      (readyBlock_measurable hm K B R p _).compl

theorem exchangeFailure_restrict (hm : 0 < m) (hτ : LargeBlocks τ N)
    (K B R : ℝ) (p : BraidSpace) (j : Fin N) (k : BraidLabel) :
    pairRows τ N j ⁻¹' exchangeFailure τ m K B R p j k = exchangeFailure τ m K B R p j k := by
  ext V
  simp only [exchangeFailure,pairRows,Set.mem_preimage,mem_compl_iff,pairTranslate_restrict]
  exact not_congr (readyBlock_restrict hm (hτ.2 j.val j.isLt).1)

theorem exchangeFailure_probability (hm : 0 < m) (hτ : LargeBlocks τ N)
    (hν : RationalStationary ν)
    (h : ∀ b : ℚ, b ∈ Icc (3:ℚ) 4 → (fieldPairLaw ν).real (readyBlock m K B R p b)ᶜ ≤ δ)
    (j : Fin N) (k : BraidLabel) :
    (fieldPairLaw ν).real (pairRows τ N j ⁻¹' exchangeFailure τ m K B R p j k) ≤ δ := by
  rw [exchangeFailure_restrict hm hτ,exchangeFailure,measureReal_def,
    (pairTranslate_preserving hν _ _).measure_preimage
      (readyBlock_measurable hm K B R p _).compl.nullMeasurableSet]
  exact h _ (hτ.2 _ j.isLt)

end FPP3
