module

public import FPP3.Prism.WeightedSteinCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The integrated bound for the derivative in frequency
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


theorem residual_integral_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {f g h : Ω → ℝ} (hf : Integrable f P) (hg : Integrable g P)
    (hz : (∫ w, g w ∂P) = 0) (hh : Integrable h P)
    (he : ∀ w, |f w - g w| ≤ u^2*h w) (hb : (∫ w, h w ∂P) ≤ K) :
    |∫ w, f w ∂P| ≤ u^2*K := by
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hb (sq_nonneg u))
  rw [← integral_const_mul,← sub_zero (∫ w, f w ∂P),← hz,← integral_sub hf hg]
  exact abs_integral_le_integral_abs.trans (integral_mono (hf.sub hg).abs (hh.const_mul _) he)

theorem weighted_stein_speed (ht : t ∈ Icc 0 u)
    (hm : StripDensity α J m dm) (hp : ∀ x, 0 ≤ m x)
    (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hi : Integrable (fun x => m x * stripNormSq J (V x)) (normalVector ι))
    (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hk : ∀ w, stripNormSq J (blockCoefficient J (Y w)) ≤ K) :
    |(∫ w, m w * steinSpeedMean u t J Y Z w ∂normalVector ι)| ≤ u^2 * (linearCharge K (α^2 * (∫ w, m w ∂normalVector ι))
        (∫ w, m w * stripNormSq J (V w) ∂normalVector ι)
        (∫ w, m w * (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι) ∂normalVector ι)) := by
  obtain ⟨hb,hc⟩ := weighted_stein_charge hm hp hV hi hy hz hd hk
  obtain ⟨he,hz'⟩ := weighted_parts hm hy.jacobian hV (steinPotential_density ht hy hz hd)
  refine residual_integral_bound
    ((hm.1.mul (bounded_steinSpeedMean ht hy hz hd)).moments _).integrable
    he.integrable hz' hb ?_ hc
  intro w
  exact (steinPotential_charge ht hy hz hd hk hp w).trans_eq (mul_left_comm _ _ _)

end FPP3
