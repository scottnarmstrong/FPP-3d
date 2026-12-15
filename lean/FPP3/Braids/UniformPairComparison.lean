module

public import FPP3.Braids.ExchangeBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A comparison with fixed constants uniform in the record law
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
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {G₀ : PieceRow N m} {v₁ : Fin N → ℕ → BraidSpace}

def UniformPairComparison (ρ : ℝ) (k : ℕ) (ε : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
  ∀ (τ : ℕ → ℚ) (N : ℕ), LargeBlocks τ N → 0 < N →
  ∀ H D δ v : ℝ, 0 ≤ δ → 16*D ≤ gainFraction k*N →
    (∀ a : ℚ, (ν : Measure RationalField).real
      {X | ¬ RationalModulus X a (a+1) (1/(k:ℝ)) H δ ε} ≤ v) →
    (fieldPairLaw ν).real (closePair (τ 0) (τ N) H D δ) ≤
      opportunityError H N + 2*(N*v) +
      2^k * (2*(ν : Measure RationalField).real
        (endpointDiscount (τ 0) (τ N) H (blockDiscount k N)))

theorem uniform_pair_comparison (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ (k : ℕ) (ε : ℝ), 0 < k ∧ 0 < ε ∧ UniformPairComparison ρ k ε := by
  obtain ⟨B,M,_,hh⟩ := uniform_opportunities hρ hr
  let k := M+1
  have hk : 0 < k := Nat.succ_pos _
  let ε := gainFraction k/(8*(k:ℝ))
  have hg := gainFraction_pos k
  have he : 0 < ε := by unfold ε; positivity
  have hh' : 8*(k:ℝ)*ε ≤ gainFraction k :=
    (mul_div_cancel₀ _ (by positivity : 8*(k:ℝ) ≠ 0)).le
  refine ⟨k,ε,hk,he,?_⟩
  intro ν hν τ N hτ hN H D δ v hδ hD h
  obtain ⟨m,hm,hm',ho⟩ := hh ν hν
  have hs : m ≤ k := hm'.trans (Nat.le_succ _)
  have hl := exchange_bound (hν.scaled hr) hτ hN hm hs hδ he.le hh' hD (ho τ N hτ H)
  exact hl.trans (add_le_add (add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (middleControl_failure hm hs h τ N) (by norm_num))) le_rfl)

end FPP3
