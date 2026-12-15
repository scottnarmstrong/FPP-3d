module

public import FPP3.Prism.BlockLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The Gaussian estimate for a finite set of directions in a larger experiment
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : Ω → (ι → ℝ) → ℝ} {S : Set ℝ}
    {U V : Ω → ι → ℝ} {u : ℝ} {J : Finset ι}
variable {m : Ω → ℝ} {Y : Ω → (ι → ℝ) → ℝ} {τ : ℝ}
variable {X : Ω → (ι → ℝ) → Ω} {Z : Ω → (ι → ℝ) → ℝ}
    {dm : Ω → ι → ℝ} {K α : ℝ} [IsProbabilityMeasure P]


theorem gaussian_linear (hτ : 0 < τ) (hX : MeasurePreserving (Function.uncurry X) (P.prod (normalVector ι)) P)
    (hm : BoundedTest m) (hp : ∀ x, 0 ≤ m x)
    (hA : ∀ w, StripDensity α J (fun z => m (X w z)) (fun z => dm (X w z)))
    (hV : ∀ x i, i ∈ J → dm x i = m x * V x i)
    (hr : Measurable (fun x => m x * stripNormSq J (V x)))
    (hi : Integrable (fun x => m x * stripNormSq J (V x)) P)
    (hy : BoundedTest (Function.uncurry Y))
    (ht : ∀ w, StripTranslation J (observationDirection α) (fun z => Y (X w z)))
    (hz : BoundedTest (Function.uncurry Z))
    (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hk : ∀ w, blockEnergy J (fun y => Y w y - Z w y) ≤ K) :
    |(∫ w, m w * blockLossPair J τ (fun w y => Y w y - Z w y) w ∂P)| ≤
      2/τ^2 * linearCharge K (α^2 * (∫ w, m w ∂P))
        (∫ w, m w * stripNormSq J (V w) ∂P)
        (∫ w, m w * blockSecondMoment J (fun w y => Y w y - Z w y) w ∂P) := by
  have hf : BoundedTest (Function.uncurry (fun w y => Y w y - Z w y)) := hy.sub hz
  refine linear_reintegration (α := α) hX
    (hm.mul (boundedTest_blockLossPair hf J τ)) hm hr hi
    (hm.mul (boundedTest_blockSecondMoment hf J)) (fun w h => ?_)
  have he : Measurable (X w) := hX.measurable.comp (measurable_const.prodMk measurable_id)
  have hz' : BoundedTest (Function.uncurry (fun z => Z (X w z))) :=
    hz.comp ((he.comp measurable_fst).prodMk measurable_snd)
  exact increment_linear (V := fun z => V (X w z)) hτ (hA w) (fun z => hp _)
    (fun z i hi => hV _ i hi) h (ht w) hz' (fun z => hd _) (fun z => hk _)

end FPP3
