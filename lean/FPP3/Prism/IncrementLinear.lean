module

public import FPP3.Prism.WeightedLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The Gaussian estimate written in terms of the full price difference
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


theorem blockCoefficient_norm (J : Finset ι) (F : (ι → ℝ) → ℝ) :
    stripNormSq J (blockCoefficient J F) = blockEnergy J F := by
  rw [stripNormSq_univ (fun _ hi => blockCoefficient_out hi _),blockCoefficient_sq]

theorem increment_linear (hτ : 0 < τ)
    (hm : StripDensity α J m dm) (hp : ∀ x, 0 ≤ m x)
    (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hi : Integrable (fun x => m x * stripNormSq J (V x)) (normalVector ι))
    (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hk : ∀ w, blockEnergy J (fun y => Y w y - Z w y) ≤ K) :
    |(∫ w, m w * normalLossPair τ (blockCoefficient J (fun y => Y w y - Z w y))
        (blockRemainder J (fun y => Y w y - Z w y)) ∂normalVector ι)| ≤
      2/τ^2 * (linearCharge K (α^2 * (∫ w, m w ∂normalVector ι))
        (∫ w, m w * stripNormSq J (V w) ∂normalVector ι)
        (∫ w, m w * (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι) ∂normalVector ι)) := by
  have he (w : ι → ℝ) :
      blockCoefficient J (fun y => Y w y - Z w y) = blockCoefficient J (Y w) :=
    blockCoefficient_remove (hy.section_moments w) ((normalFamily_bounded hz).slice w) (hd w)
  simp_rw [he]
  refine weighted_linear hτ hm hp hV hi hy hz hd (fun w => ?_)
  rw [← he w,blockCoefficient_norm]
  exact hk w

end FPP3
