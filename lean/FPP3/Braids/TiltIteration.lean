module

public import FPP3.Braids.SignedIteration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling the total mass after tilting the delayed recurrence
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


theorem DelayStep.tilt_integrable (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hg : Integrable g μ) (k : ℕ) :
    Integrable (fun x => g x*trialProduct d a (trialTilt θ P₁ Q₁) k x) μ :=
  integrable_times_bounded hg (trialProduct_measurable d a
    (trialTilt_measurable (fun j => (ht j).1) (fun j => (ht j).2.1) θ) k)
    (h.tilt_bounds hθ ht k)

theorem DelayStep.mass_step (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hg : Integrable g μ) (hn : ∀ x, 0 ≤ g x) (he : 0 ≤ e) (n : ℕ) :
    (∫ x, g x*trialProduct d a (trialTilt θ P₁ Q₁) (n+1) x ∂μ) - (∫ x, g x*trialProduct d a (trialTilt θ P₁ Q₁) n x ∂μ) ≤ (1+θ)^n*e := by
  let V := trialProduct d a (trialTilt θ P₁ Q₁)
  have hm := trialProduct_measurable d a (trialTilt_measurable
    (P₁:=P₁) (Q₁:=Q₁) (fun j => (ht j).1) (fun j => (ht j).2.1) θ)
  have hc : 1 ≤ 1+θ := le_add_of_nonneg_right hθ.1
  have hc' := zero_le_one.trans hc
  have hv : ∀ x, V (n-d) x ∈ Icc (0:ℝ) ((1+θ)^n) := fun x =>
    ⟨(h.tilt_bounds hθ ht (n-d) x).1,(h.tilt_bounds hθ ht (n-d) x).2.trans
      (pow_le_pow_right₀ hc (Nat.sub_le n d))⟩
  have hh := ((ht n).2.2.2.2 ((1+θ)^n) (pow_nonneg hc' n) (V (n-d)) (hm (n-d))
    hv (fun _ _ hxy => (hxy.products d a θ).2)).2
  have hi := h.tilt_integrable hθ ht hg
  rw [← integral_sub (hi (n+1)) (hi n)]
  have hx (x : Ω) : g x * V (n+1) x - g x * V n x =
      a*(θ*(g x*V (n-d) x*Q₁ n x) - g x*V (n-d) x*P₁ n x) := by
    unfold V
    rw [trialProduct_succ,trialTilt]
    ring
  change (∫ x, g x * V (n+1) x - g x * V n x ∂μ) ≤ _
  simp_rw [hx]
  have hQ := integrable_times_unit (hi (n-d)) (ht n).2.1 (ht n).2.2.2.1
  have hP := integrable_times_unit (hi (n-d)) (ht n).1 (ht n).2.2.1
  rw [integral_const_mul,integral_sub (hQ.const_mul θ) hP,integral_const_mul]
  have hq : 0 ≤ ∫ x, g x * V (n-d) x * Q₁ n x ∂μ :=
    integral_nonneg fun x => mul_nonneg (mul_nonneg (hn x) (hv x).1) ((ht n).2.2.2.1 x).1
  refine le_trans (mul_le_mul_of_nonneg_left ?_ h.1.le)
    (mul_le_of_le_one_left (mul_nonneg (pow_nonneg hc' n) he) (by linarith only [h.2.1] : a ≤ 1))
  linarith only [hh,mul_le_of_le_one_left hq hθ.2]

theorem DelayStep.mass_iterate (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hg : Integrable g μ) (hn : ∀ x, 0 ≤ g x) (he : 0 ≤ e) (n : ℕ) :
    (∫ x, g x*trialProduct d a (trialTilt θ P₁ Q₁) n x ∂μ) ≤ (∫ x, g x ∂μ) + (n:ℝ)*(1+θ)^n*e := by
  induction n with
  | zero => simp [trialProduct_zero]
  | succ n ih =>
    have hp : (1+θ)^n ≤ (1+θ)^(n+1) := pow_le_pow_right₀ (le_add_of_nonneg_right hθ.1 : 1 ≤ 1+θ) (Nat.le_succ n)
    have hh := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hp
      (by positivity : 0 ≤ (n:ℝ)+1)) he
    rw [Nat.cast_succ]
    linarith only [ih,hh,h.mass_step hθ ht hg hn he n]

end FPP3
