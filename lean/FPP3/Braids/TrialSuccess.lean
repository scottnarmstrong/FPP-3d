module

public import FPP3.Braids.TrialScore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Obtaining linearly many improvements among the eligible slabs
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
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {k₀ k₁ k₂ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ}
variable {D₀ : Fin N → ℝ} {p₀ : ℚ → ℝ}
variable {Ω E : Type*} [MeasurableSpace Ω] [MeasurableSpace E]
    {P : Measure Ω} [IsProbabilityMeasure P] {Y₀ : Fin N → Ω → E}

    {A₀ : Fin N → Set E} {S : Finset (Fin N)} {p₁ : ℝ}

def trialSuccess (Y : Fin N → Ω → E) (A : Fin N → Set E) (S : Finset (Fin N))
    (p : ℝ) (ω : Ω) : Prop :=
  ∃ T : Finset (Fin N), T ⊆ S ∧ p*N/8 ≤ (T.card : ℝ) ∧ ∀ i ∈ T, Y i ω ∈ A i

theorem sum_on_set (S : Finset (Fin N)) (R : ℝ) :
    (∑ i, if i ∈ S then R else 0) = (S.card:ℝ)*R := by
  rw [← Finset.sum_filter,show Finset.univ.filter (fun i => i ∈ S) = S by ext i; simp,
    Finset.sum_const,nsmul_eq_mul]

omit [MeasurableSpace Ω] [MeasurableSpace E] in
theorem trialSuccess_of_score (hS : (N:ℝ)/2 ≤ S.card) (hp : 0 ≤ p₁) (ω : Ω)
    (h : ∑ i, trialScore S A₀ p₁ i (Y₀ i ω) < -(3*p₁*N/8)) :
    trialSuccess Y₀ A₀ S p₁ ω := by
  classical
  let T := S.filter fun i => Y₀ i ω ∈ A₀ i
  have he (i : Fin N) : trialScore S A₀ p₁ i (Y₀ i ω) =
      (if i ∈ T then -1 else 0) + (if i ∈ S then p₁/2 else 0) - p₁/2 := by
    by_cases hi : i ∈ S
    · by_cases hw : Y₀ i ω ∈ A₀ i <;> simp [trialScore,T,hi,hw,Set.indicator]
    simp [trialScore,T,hi]
  simp_rw [he] at h
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,sum_on_set,sum_on_set,
    Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at h
  refine ⟨T,Finset.filter_subset _ _,?_,fun _ hi => (Finset.mem_filter.mp hi).2⟩
  linarith only [h,mul_le_mul_of_nonneg_right hS hp]

theorem trialSuccess_bound (hY : ∀ i, Measurable (Y₀ i)) (hi : iIndepFun Y₀ P)
    (hA : ∀ i, MeasurableSet (A₀ i))
    (hS : (N:ℝ)/2 ≤ S.card) (hp : 0 ≤ p₁)
    (h : ∀ i ∈ S, p₁ ≤ P.real (Y₀ i ⁻¹' A₀ i)) :
    P.real {ω | ¬ trialSuccess Y₀ A₀ S p₁ ω} ≤ exp (-(p₁*N/8)) := by
  refine (measureReal_mono ?_).trans (trial_tail hY hi hA h)
  exact fun ω hw => le_of_not_gt fun he => hw (trialSuccess_of_score hS hp ω he)

end FPP3
