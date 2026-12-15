module

public import FPP3.Braids.ProductBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed cancellation tested against the delayed survival factors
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
variable {P₀ : ℕ → Ω → ℝ}


theorem DelayStep.signed_integrable (h : DelayStep d a) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hf : Integrable f μ) (k : ℕ) :
    Integrable (fun x => f x*trialProduct d a P₁ k x) μ :=
  integrable_times_unit hf (trialProduct_measurable d a (fun j => (ht j).1) k)
    (h.trial_bounds ht k)

theorem DelayStep.signed_step (h : DelayStep d a) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hf : Integrable f μ) (n : ℕ) :
    |(∫ x, f x*trialProduct d a P₁ n x ∂μ) - (∫ x, f x*trialProduct d a P₁ (n+1) x ∂μ)| ≤ e := by
  let W := trialProduct d a P₁
  have hm := trialProduct_measurable d a (P₁:=P₁) (fun j => (ht j).1)
  have he := ((ht n).2.2.2.2 1 zero_le_one (W (n-d)) (hm (n-d))
    (h.trial_bounds ht (n-d)) (fun _ _ hxy => (hxy.products d a 0).1)).1
  rw [one_mul] at he
  rw [← integral_sub (h.signed_integrable ht hf n) (h.signed_integrable ht hf (n+1))]
  have hh (x : Ω) : f x * W n x - f x * W (n+1) x = a*(f x*W (n-d) x*P₁ n x) := by
    unfold W
    rw [trialProduct_succ]
    ring
  change |∫ x, f x * W n x - f x * W (n+1) x ∂μ| ≤ e
  simp_rw [hh]
  rw [integral_const_mul,abs_mul,abs_of_pos h.1]
  exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith only [h.2.1] : a ≤ 1)).trans he

theorem DelayStep.signed_iterate (h : DelayStep d a) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hf : Integrable f μ) (n : ℕ) :
    |∫ x, f x ∂μ| ≤ |(∫ x, f x*trialProduct d a P₁ n x ∂μ)| + (n:ℝ)*e := by
  induction n with
  | zero => simp [trialProduct_zero]
  | succ n ih =>
    have hh := abs_sub_abs_le_abs_sub (∫ x, f x*trialProduct d a P₁ n x ∂μ) (∫ x, f x*trialProduct d a P₁ (n+1) x ∂μ)
    rw [Nat.cast_succ]
    linarith only [ih,hh,h.signed_step ht hf n]

end FPP3
