module

public import FPP3.Braids.TiltIteration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The residual integral outside and inside the exceptional set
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


theorem DelayStep.residual (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hf : Integrable f μ) (hg : Integrable g μ) (ha : ∀ x, |f x| ≤ g x)
    (hD : MeasurableSet D) (hc : ∀ᵐ x ∂μ, x ∉ D → 0 < g x → ρ*(n:ℝ) ≤ ∑ j ∈ Finset.range (n+1), Q₁ j x) :
    |(∫ x, f x*trialProduct d a P₁ (n+1) x ∂μ)| ≤
      exp (-(a*θ/2*ρ)*(n:ℝ)) * (∫ x, g x*trialProduct d a (trialTilt θ P₁ Q₁) (n+1) x ∂μ) +
      ∫ x in D, g x ∂μ := by
  let V := trialProduct d a (trialTilt θ P₁ Q₁)
  let C := exp (-(a*θ/2*ρ)*(n:ℝ))
  have hi := h.signed_integrable ht hf (n+1)
  have hj := h.tilt_integrable hθ ht hg (n+1)
  have hh : (∫ x, C*(g x*V (n+1) x) + D.indicator g x ∂μ) =
      C * (∫ x, g x*V (n+1) x ∂μ) + ∫ x in D, g x ∂μ := by
    rw [integral_add (hj.const_mul C) (hg.indicator hD),integral_const_mul,integral_indicator hD]
  refine abs_integral_le_integral_abs.trans ((integral_mono_ae hi.abs
    ((hj.const_mul C).add (hg.indicator hD)) ?_).trans_eq hh)
  filter_upwards [hc] with x hx
  have hn := (abs_nonneg _).trans (ha x)
  have hw := h.trial_bounds ht (n+1) x
  have hv : 0 ≤ C*(g x*V (n+1) x) :=
    mul_nonneg (exp_pos _).le (mul_nonneg hn (h.tilt_bounds hθ ht (n+1) x).1)
  change |f x * trialProduct d a P₁ (n+1) x| ≤ C*(g x*V (n+1) x) + D.indicator g x
  rw [abs_mul,abs_of_nonneg hw.1]
  by_cases hd : x ∈ D
  · rw [indicator_of_mem hd]
    exact ((mul_le_of_le_one_right (abs_nonneg _) hw.2).trans (ha x)).trans
      (le_add_of_nonneg_left hv)
  rw [indicator_of_notMem hd,add_zero]
  rcases hn.eq_or_lt with hg'|hg'
  · exact ((mul_le_of_le_one_right (abs_nonneg _) hw.2).trans (ha x)).trans
      (hg'.symm.le.trans hv)
  rw [mul_left_comm C]
  exact mul_le_mul (ha x) (h.drop hθ ht (hx hd hg')) hw.1 hn

end FPP3
