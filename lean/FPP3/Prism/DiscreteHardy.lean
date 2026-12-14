module

public import FPP3.Prism.InformationSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite Hardy estimate for polarized increments
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

theorem geom_charge_sum {x y b : ℕ → ℝ} {M : ℝ} (hM : 0 ≤ M) (hb : ∀ k, b k ≤ M)
    (hx : ∀ k, 0 ≤ x k) (h0 : x 0 ≤ y 0 + b 0)
    (hs : ∀ k, x (k+1) ≤ 3/4*x k + y (k+1) + (b (k+1)-b k)) (K : ℕ) :
    (∑ k ∈ Finset.range K, x k) ≤ 4 * (∑ k ∈ Finset.range K, y k) + 4*M := by
  have hh (n : ℕ) : (∑ k ∈ Finset.range (n+1), x k) + 3*x n ≤
      4 * (∑ k ∈ Finset.range (n+1), y k) + 4*b n := by
    induction n with
    | zero =>
      simp only [Finset.sum_range_succ,Finset.range_zero,Finset.sum_empty,zero_add]
      linarith only [h0]
    | succ n ih =>
      rw [Finset.sum_range_succ,Finset.sum_range_succ (f := y)]
      linarith only [ih,hs n]
  cases K with
  | zero => simp [hM]
  | succ n => linarith only [hh n,hb n,hx n]

theorem quadratic_abs {p a b c : ℝ} (hp : 0 ≤ p)
    (h : ∀ u v : ℝ, 0 ≤ u^2*a + v^2*b + 2*u*v*c) (t : ℝ) :
    2*t*√p*|c| ≤ p*a+t^2*b := by
  rcases le_total 0 c with hc|hc
  · have hh := h √p (-t)
    rw [sq_sqrt hp] at hh
    rw [abs_of_nonneg hc]
    linarith only [hh]
  have hh := h √p t
  rw [sq_sqrt hp] at hh
  rw [abs_of_nonpos hc]
  linarith only [hh]

theorem quadratic_step {p s a b c a' b' c' t : ℝ}
    (hp : 0 ≤ p) (hs : s = p/2) (ha : 0 ≤ a) (ht : 0 ≤ t)
    (h : ∀ u v : ℝ, u^2*a + v^2*b + 2*u*v*c ≤ u^2*a' + v^2*b' + 2*u*v*c') :
    2*t*√s*|c'| ≤ 3/4*(2*t*√p*|c|) + s*a' + (t^2*b'-t^2*b) := by
  have hs0 : 0 ≤ s := by linarith only [hp,hs]
  have hh : 0 ≤ (3/4:ℝ)*√p := by positivity
  have hroot : √s ≤ 3/4 * √p := by
    rw [sqrt_le_iff]
    refine ⟨hh,?_⟩
    rw [mul_pow,sq_sqrt hp]
    linarith only [hp,hs]
  have hq := quadratic_abs (a := a'-a) (b := b'-b) (c := c'-c) hs0
    (fun u v => by linarith only [h u v]) t
  have hab : |c'| ≤ |c|+|c'-c| := by
    simpa only [add_sub_cancel,add_sub_cancel_right] using abs_add_le c (c'-c)
  have he := mul_le_mul_of_nonneg_left hroot (show 0 ≤ 2*t*|c| by positivity)
  have hf := mul_le_mul_of_nonneg_left hab (show 0 ≤ 2*t*√s by positivity)
  linarith only [he,hf,hq,mul_nonneg hs0 ha]

theorem discrete_hardy {p a b c : ℕ → ℝ} {M t : ℝ}
    (hM : 0 ≤ M) (hb : ∀ k, b k ≤ M) (ha : ∀ k, 0 ≤ a k)
    (hp : ∀ k, 0 ≤ p k) (hs : ∀ k, p (k+1) = p k / 2)
    (h0 : ∀ u v : ℝ, 0 ≤ u^2*a 0 + v^2*b 0 + 2*u*v*c 0)
    (h : ∀ k (u v : ℝ), u^2*a k + v^2*b k + 2*u*v*c k ≤
      u^2*a (k+1) + v^2*b (k+1) + 2*u*v*c (k+1)) (ht : 0 ≤ t) (K : ℕ) :
    (∑ k ∈ Finset.range K, 2*t*√(p k)*|c k|) ≤
      4 * (∑ k ∈ Finset.range K, p k * a k) + 4*(t^2*M) := by
  exact geom_charge_sum (b := fun k => t^2*b k) (by positivity)
    (fun k => mul_le_mul_of_nonneg_left (hb k) (sq_nonneg _))
    (fun k => by positivity) (quadratic_abs (hp 0) h0 t)
    (fun k => quadratic_step (hp k) (hs k) (ha k) ht (h k)) K

end FPP3
