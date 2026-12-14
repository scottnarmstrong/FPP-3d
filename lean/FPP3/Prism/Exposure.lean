module

public import FPP3.Prism.Gibbs
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut
import Mathlib.Tactic.Linarith

/-!
# Entropy budget for ordered exposures

Use exponential tests on the entire input at a fixed record. If the
conditional exponential cost of each test is at most one under the fresh
law, all the tests together cost only one copy of the input entropy. The
tests can depend on previous observations.
-/

public section

open MeasureTheory InformationTheory Filter Real Finset
open scoped ENNReal

namespace FPP3

variable {Ω : Type*} [mΩ : MeasurableSpace Ω] {P Q : Measure Ω}
  [IsProbabilityMeasure P] [IsProbabilityMeasure Q]

theorem conditional_exponential_step {m : MeasurableSpace Ω} (hm : m ≤ mΩ)
    {A F : Ω → ℝ} (ha : AEStronglyMeasurable[m] A Q)
    (hi : Integrable (fun ω => exp (A ω)) Q)
    (hf : Integrable (fun ω => exp (F ω)) Q)
    (hs : Integrable (fun ω => exp (A ω + F ω)) Q)
    (hcond : ∀ᵐ ω ∂Q, Q[fun x => exp (F x) | m] ω ≤ 1) :
    (∫ ω, exp (A ω + F ω) ∂Q) ≤ ∫ ω, exp (A ω) ∂Q := by
  let X := fun ω => exp (A ω)
  let Y := fun ω => exp (F ω)
  have hxy : Integrable (X * Y) Q := by
    simpa only [X, Y, Pi.mul_def, exp_add] using hs
  have hx : AEStronglyMeasurable[m] X Q := continuous_exp.comp_aestronglyMeasurable ha
  have h := condExp_mul_of_aestronglyMeasurable_left hx hxy hf
  have hb : (∫ ω, Q[X * Y | m] ω ∂Q) ≤ ∫ ω, X ω ∂Q := by
    refine integral_mono_ae integrable_condExp hi ?_
    filter_upwards [h, hcond] with ω hω hω'
    exact hω.le.trans (mul_le_of_le_one_right (exp_nonneg _) hω')
  rw [integral_condExp hm] at hb
  simpa only [X, Y, Pi.mul_apply, exp_add] using hb

/-- Chain the one-step bounds. The sigma fields need only contain the
previous tests and may also contain any additional observed data. -/
theorem ordered_exponential_bound {N : ℕ} {m : ℕ → MeasurableSpace Ω} {F : ℕ → Ω → ℝ}
    (hm : ∀ j < N, m j ≤ mΩ)
    (ha : ∀ j < N, AEStronglyMeasurable[m j] (fun ω => ∑ i ∈ range j, F i ω) Q)
    (hi : ∀ j ≤ N, Integrable (fun ω => exp (∑ i ∈ range j, F i ω)) Q)
    (hf : ∀ j < N, Integrable (fun ω => exp (F j ω)) Q)
    (hc : ∀ j < N, ∀ᵐ ω ∂Q, Q[fun x => exp (F j x) | m j] ω ≤ 1) :
    (∫ ω, exp (∑ i ∈ range N, F i ω) ∂Q) ≤ 1 := by
  have h (j : ℕ) (hj : j ≤ N) : (∫ ω, exp (∑ i ∈ range j, F i ω) ∂Q) ≤ 1 := by
    induction j with
    | zero => simp
    | succ j ih =>
      have hs := hi (j + 1) hj
      simp only [sum_range_succ] at hs ⊢
      exact (conditional_exponential_step (hm j hj) (ha j hj) (hi j (Nat.le_of_lt hj))
        (hf j hj) hs (hc j hj)).trans (ih (Nat.le_of_lt hj))
  exact h N le_rfl

theorem ordered_gibbs {N : ℕ} {m : ℕ → MeasurableSpace Ω} {F : ℕ → Ω → ℝ}
    (hkl : klDiv P Q ≠ ∞) (hF : ∀ j < N, Integrable (F j) P)
    (hm : ∀ j < N, m j ≤ mΩ)
    (ha : ∀ j < N, AEStronglyMeasurable[m j] (fun ω => ∑ i ∈ range j, F i ω) Q)
    (hi : ∀ j ≤ N, Integrable (fun ω => exp (∑ i ∈ range j, F i ω)) Q)
    (hf : ∀ j < N, Integrable (fun ω => exp (F j ω)) Q)
    (hc : ∀ j < N, ∀ᵐ ω ∂Q, Q[fun x => exp (F j x) | m j] ω ≤ 1) :
    (∑ i ∈ range N, ∫ ω, F i ω ∂P) ≤ (klDiv P Q).toReal := by
  have hint : ∀ i ∈ range N, Integrable (F i) P := fun i hi => hF i (mem_range.mp hi)
  rw [← integral_finsetSum _ hint]
  exact gibbs_exponential hkl (integrable_finsetSum _ hint) (hi N le_rfl)
    (ordered_exponential_bound hm ha hi hf hc)

/-- Ordered conditional log-likelihood ratios give the sum of the
relative entropy charges. A dominating exponential suffices as well. -/
theorem ordered_charge_bound {N : ℕ} {m : ℕ → MeasurableSpace Ω} {F : ℕ → Ω → ℝ}
    {D : ℕ → ℝ} (hkl : klDiv P Q ≠ ∞) (hF : ∀ j < N, Integrable (F j) P)
    (hm : ∀ j < N, m j ≤ mΩ)
    (ha : ∀ j < N, AEStronglyMeasurable[m j] (fun ω => ∑ i ∈ range j, F i ω) Q)
    (hi : ∀ j ≤ N, Integrable (fun ω => exp (∑ i ∈ range j, F i ω)) Q)
    (hf : ∀ j < N, Integrable (fun ω => exp (F j ω)) Q)
    (hc : ∀ j < N, ∀ᵐ ω ∂Q, Q[fun x => exp (F j x) | m j] ω ≤ 1)
    (hD : ∀ j < N, D j ≤ ∫ ω, F j ω ∂P) :
    (∑ i ∈ range N, D i) ≤ (klDiv P Q).toReal :=
  (sum_le_sum fun i hi => hD i (mem_range.mp hi)).trans (ordered_gibbs hkl hF hm ha hi hf hc)

end FPP3
