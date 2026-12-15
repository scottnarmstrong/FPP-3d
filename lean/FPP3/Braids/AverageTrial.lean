module

public import FPP3.Braids.TrialAverage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed and mass estimates after averaging the bands
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}


theorem average_bound (hN : 0 < N) {F : Fin N → ℝ} (hb : ∀ i, |F i| ≤ c) :
    |(N:ℝ)⁻¹ * ∑ i, F i| ≤ c := by
  rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ (N:ℝ)⁻¹),inv_mul_le_iff₀ (by positivity)]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa using Finset.sum_le_sum (s:=Finset.univ) fun i _ => hb i

theorem average_comparison (hN : 0 < N) {F G : Fin N → ℝ} (hb : ∀ i, G i ≤ F i+c) :
    (N:ℝ)⁻¹ * ∑ i, G i ≤ (N:ℝ)⁻¹ * ∑ i, F i + c := by
  have hh : ∑ i, G i ≤ ∑ i, F i + (N:ℝ)*c := by
    simpa [Finset.sum_add_distrib] using Finset.sum_le_sum (s:=Finset.univ) fun i _ => hb i
  refine (mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ (N:ℝ)⁻¹)).trans_eq ?_
  rw [mul_add,inv_mul_cancel_left₀ (by positivity : (N:ℝ) ≠ 0)]

theorem average_trial (hN : 0 < N) (hf : Integrable f μ) (hg : Integrable g μ)
    (ht : ∀ i, WeightedTrial μ f g e R (P i) (Q i)) :
    WeightedTrial μ f g e R (trialAverage P) (trialAverage Q) := by
  have hp := fun i => (ht i).1
  have hq := fun i => (ht i).2.1
  have hp' := fun i => (ht i).2.2.1
  have hq' := fun i => (ht i).2.2.2.1
  refine ⟨trialAverage_measurable hp,trialAverage_measurable hq,
    trialAverage_bounds hN hp',trialAverage_bounds hN hq',?_⟩
  intro c hc w hw hv hh
  have hi := integrable_times_bounded hf hw hv
  have hi' := integrable_times_bounded hg hw hv
  have hd := fun i => (ht i).2.2.2.2 c hc w hw hv hh
  rw [integral_trialAverage hi hp hp',integral_trialAverage hi' hq hq',
    integral_trialAverage hi' hp hp']
  exact ⟨average_bound hN (fun i => (hd i).1),average_comparison hN (fun i => (hd i).2)⟩

end FPP3
