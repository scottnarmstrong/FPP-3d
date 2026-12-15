module

public import FPP3.Prism.LossFlow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The Gaussian linear innovation estimate with arbitrary observed density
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


theorem weighted_linear (hτ : 0 < τ)
    (hm : StripDensity α J m dm) (hp : ∀ x, 0 ≤ m x)
    (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hi : Integrable (fun x => m x * stripNormSq J (V x)) (normalVector ι))
    (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hk : ∀ w, stripNormSq J (blockCoefficient J (Y w)) ≤ K) :
    |(∫ w, m w * normalLossPair τ (blockCoefficient J (Y w))
        (blockRemainder J (fun y => Y w y - Z w y)) ∂normalVector ι)| ≤
      2/τ^2 * (linearCharge K (α^2 * (∫ w, m w ∂normalVector ι))
        (∫ w, m w * stripNormSq J (V w) ∂normalVector ι)
        (∫ w, m w * (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι) ∂normalVector ι)) := by
  obtain ⟨t,ht,he⟩ := weighted_loss_flow hτ hm.1 hy hz hd
  have hh := weighted_stein_speed (Ioo_subset_Icc_self ht) hm hp hV hi hy hz hd hk
  rw [he,abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℝ) < 2)]
  refine (mul_le_mul_of_nonneg_left hh (by norm_num : (0:ℝ) ≤ 2)).trans_eq ?_
  rw [← mul_assoc,inv_pow,div_eq_mul_inv]

end FPP3
