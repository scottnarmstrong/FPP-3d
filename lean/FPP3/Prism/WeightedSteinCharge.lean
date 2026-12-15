module

public import FPP3.Prism.LinearCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The integrated error bound for the strip translation model
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}
variable {p p' : ℝ → ι → ℝ} {S' : Set ℝ}
variable {A B C D₀ E₀ : (ι → ℝ) → ℝ}


theorem bounded_remainder_energy (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) :
    BoundedTest (fun w => (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι)) := by
  have hn := hy.remainder_family hz hd
  simp only [sq]
  exact (hn.mul hn).mean

theorem weighted_stein_charge (hm : StripDensity α J m dm) (hp : ∀ x, 0 ≤ m x)
    (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hi : Integrable (fun x => m x * stripNormSq J (V x)) (normalVector ι))
    (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hk : ∀ w, stripNormSq J (blockCoefficient J (Y w)) ≤ K) :
    Integrable (fun w => m w * (steinCharge K (stripDiv α J (fun x => blockCoefficient J (Y x)) (pairJacobian J Y) w)
        (stripNormSq J (V w)) (stripJacobianSq J (pairJacobian J Y) w) (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι))) (normalVector ι) ∧
    (∫ w, m w * (steinCharge K (stripDiv α J (fun x => blockCoefficient J (Y x)) (pairJacobian J Y) w)
        (stripNormSq J (V w)) (stripJacobianSq J (pairJacobian J Y) w) (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι)) ∂normalVector ι) ≤ linearCharge K (α^2 * (∫ w, m w ∂normalVector ι))
        (∫ w, m w * stripNormSq J (V w) ∂normalVector ι)
        (∫ w, m w * (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι) ∂normalVector ι) := by
  have ha := hm.1.moments (normalVector ι)
  have hg := hy.jacobian
  have hc := (ha.mul hg.sq_moments).integrable
  have he := (ha.mul ((bounded_remainder_energy hy hz hd).moments _)).integrable
  refine integral_stein_charge (A := stripDiv α J (fun x => blockCoefficient J (Y x)) (pairJacobian J Y)) (B := fun w => stripNormSq J (V w))
    (C := stripJacobianSq J (pairJacobian J Y)) (D₀ := (fun w => (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι)))
    (ha.mul (hg.div_moments.pow 2)).integrable hi hc he
    (weighted_divergence hm hg hp hV hk hi) ?_
  rw [← integral_const_mul]
  refine integral_mono hc (he.const_mul _) fun w => ?_
  rw [mul_left_comm (2:ℝ) (m w)]
  exact mul_le_mul_of_nonneg_left
    (pairJacobian_remainder hy ((normalFamily_bounded hz).slice w) (hd w)) (hp w)

end FPP3
