module

public import FPP3.Braids.RemoteSelection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exponential discount for independent trials on a subset of the slabs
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

theorem discounted_event {A : Set Ω} (hA : MeasurableSet A) (h : p₁ ≤ P.real A) :
    IntegralBound P (fun ω => exp (A.indicator (fun _ => -1) ω)) (exp (-(p₁/2))) := by
  let c := 1 - exp (-1)
  have hc : 1/2 ≤ c := by
    have hh := Real.add_one_le_exp (1:ℝ)
    have he : exp (-1) ≤ 1/2 := by
      rw [Real.exp_neg,inv_eq_one_div]
      exact one_div_le_one_div_of_le (by norm_num) (by linarith)
    unfold c
    linarith
  have he : (fun ω => exp (A.indicator (fun _ => -1) ω)) =
      fun ω => 1 - A.indicator (fun _ => c) ω := by
    funext ω
    by_cases hw : ω ∈ A
    · simp [Set.indicator_of_mem hw,c]
    simp [Set.indicator_of_notMem hw]
  rw [he]
  have hi := (integrable_const c : Integrable (fun _ : Ω => c) P).indicator hA
  refine ⟨(integrable_const _).sub hi,?_⟩
  rw [integral_sub (integrable_const _) hi,integral_const,probReal_univ,one_smul,
    integral_indicator hA,setIntegral_const,smul_eq_mul]
  linarith only [mul_le_mul_of_nonneg_left hc (measureReal_nonneg (μ := P) (s := A)),
    h,Real.add_one_le_exp (-(p₁/2))]

noncomputable def trialScore (S : Finset (Fin N)) (A : Fin N → Set E)
    (p : ℝ) (i : Fin N) : E → ℝ :=
  if i ∈ S then (A i).indicator (fun _ => -1) else fun _ => -(p/2)

theorem trial_tail (hY : ∀ i, Measurable (Y₀ i)) (hi : iIndepFun Y₀ P)
    (hA : ∀ i, MeasurableSet (A₀ i))
    (h : ∀ i ∈ S, p₁ ≤ P.real (Y₀ i ⁻¹' A₀ i)) :
    P.real {ω | -(3*p₁*N/8) ≤ ∑ i, trialScore S A₀ p₁ i (Y₀ i ω)} ≤
      exp (-(p₁*N/8)) := by
  have hm (i : Fin N) : Measurable (trialScore S A₀ p₁ i) := by
    by_cases he : i ∈ S
    · rw [trialScore,ite_eq_left he]
      exact measurable_const.indicator (hA i)
    rw [trialScore,ite_eq_right he]
    exact measurable_const
  have hg (i : Fin N) : IntegralBound P (fun ω => exp (trialScore S A₀ p₁ i (Y₀ i ω)))
      (exp (-(p₁/2))) := by
    by_cases he : i ∈ S
    · have hh (ω : Ω) : trialScore S A₀ p₁ i (Y₀ i ω) =
          (Y₀ i ⁻¹' A₀ i).indicator (fun _ => -1) ω := by
        by_cases hw : Y₀ i ω ∈ A₀ i <;> simp [trialScore,he,Set.indicator,Set.mem_preimage,hw]
      simp_rw [hh]
      exact discounted_event ((hA i).preimage (hY i)) (h i he)
    simp only [trialScore,ite_eq_right he]
    exact ⟨integrable_const _,by simp⟩
  refine (collective_exponential hY hi hm (exp_pos _).le hg _).trans_eq ?_
  rw [← Real.exp_nat_mul,← Real.exp_add]
  congr 1
  ring

end FPP3
