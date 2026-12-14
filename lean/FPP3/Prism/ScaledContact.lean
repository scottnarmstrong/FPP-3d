module

public import FPP3.Prism.RegionalFinePrice
public import FPP3.Prism.StripContact
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Absorbing the fraction term in the normalized contact estimate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps

theorem contact_scalar {R s K E d a b x y v F : ℝ} (hR : 0 < R) (hs : 0 < s) (h : s ≤ R)
    (hk : 0 ≤ K) (he : 0 ≤ E) (hd : 0 ≤ d)
    (hu : x ≤ a+y+√s*v+K*(s*d)+2*F*(√(4*E*R)*√(s*d))) :
    (x-b)/√(R*s) - (K+4*E)*d - v/√R ≤ (a-b+y)/√(R*s) + F^2 := by
  have hn : s ≤ √(R*s) := by
    rw [le_sqrt hs.le (by positivity)]
    rw [sq]
    exact mul_le_mul_of_nonneg_right h hs.le
  have hc : K*(s*d) ≤ K*(√(R*s)*d) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hn hd) hk
  have hz : 2*F*(√(4*E*R)*√(s*d)) ≤ (F^2+4*E*d)*√(R*s) := by
    rw [sqrt_mul (by positivity : 0 ≤ 4*E),sqrt_mul hs.le, sqrt_mul hR.le]
    have hh := sq_nonneg (F-√(4*E)*√d)
    rw [sub_sq,mul_pow,sq_sqrt (by positivity : 0 ≤ 4*E),sq_sqrt hd] at hh
    linarith only [mul_nonneg hh (mul_nonneg (sqrt_nonneg R) (sqrt_nonneg s))]
  rw [sqrt_mul hR.le] at hn hc hz ⊢
  field_simp
  linarith only [hu,hc,hz]

theorem contact_square (v : ι → ℝ) (hs : 0 ≤ s) :
    (∑ i, (√s • v) i^2) = s * (∑ i, v i^2) := by
  simp only [Pi.smul_apply,smul_eq_mul,mul_pow,sq_sqrt hs,Finset.mul_sum]

theorem contact_pair (v g : ι → ℝ) (s : ℝ) :
    (∑ i, (√s • v) i * g i) = √s*(∑ i, g i * v i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [Pi.smul_apply,smul_eq_mul]; ring

theorem contact_pair_scale (v g : ι → ℝ) (R : ℝ) :
    (∑ i, (g i / √R) * v i) = (∑ i, g i * v i) / √R := by
  simp only [div_mul_eq_mul_div,Finset.sum_div]

theorem stripEnergy_four (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (a b c D R : ℝ) :
    stripEnergy f a b c D (4*R) = 4*stripEnergy f a b c D 1*R := by
  unfold stripEnergy
  ring

end FPP3
