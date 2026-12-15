module

public import FPP3.Prism.SteinPotentialDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding the error after the observed integration by parts
-/

@[expose] public section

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


noncomputable def steinSpeedMean (u t : ℝ) (J : Finset ι)
    (Y Z : (ι → ℝ) → (ι → ℝ) → ℝ) (w : ι → ℝ) : ℝ :=
  (∫ x, normalSteinSpeed u t (blockCoefficient J (Y w)) x * blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι)

theorem bounded_steinSpeedMean (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) :
    BoundedTest (steinSpeedMean u t J Y Z) := by
  have ha := normalFamily_linear hy.bounded_slope
  have hb := normalFamily_fixed (ι := ι) (boundedTest_normSq hy.bounded_slope)
  have hc := (ha.mul (normalFamily_stein ht hy.bounded_slope)).sub
    (hb.mul (normalFamily_steinX ht hy.bounded_slope))
  exact (hc.mul (hy.remainder_family hz hd)).mean

theorem steinPotential_charge (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hk : ∀ w, stripNormSq J (blockCoefficient J (Y w)) ≤ K) (hp : ∀ x, 0 ≤ m x)
    (w : ι → ℝ) :
    |m w * steinSpeedMean u t J Y Z w -
      stripParts α J m V (fun x => blockCoefficient J (Y x)) (pairJacobian J Y)
        (steinPotential u t J Y Z) (steinPotentialDerivative u t J Y Z) w| ≤
      m w * (u^2 * (steinCharge K (stripDiv α J (fun x => blockCoefficient J (Y x)) (pairJacobian J Y) w)
        (stripNormSq J (V w)) (stripJacobianSq J (pairJacobian J Y) w) (∫ x, (blockRemainder J (fun y => Y w y - Z w y) x)^2 ∂normalVector ι))) := by
  let a := stripDiv α J (fun x => blockCoefficient J (Y x)) (pairJacobian J Y) w
  let b := ∑ i ∈ J, V w i * blockCoefficient J (Y w) i
  have hh := normalStein_charge ht (fun _ hi => blockCoefficient_out hi _) (hk w)
    (D' := pairJacobian J Y w) (fun _ _ _ hj => pairJacobian_out hj _ _ _)
    ((hy.remainder_family hz hd).slice w) a (V w)
  have he : m w * steinSpeedMean u t J Y Z w - stripParts α J m V (fun x => blockCoefficient J (Y x)) (pairJacobian J Y)
        (steinPotential u t J Y Z) (steinPotentialDerivative u t J Y Z) w =
      m w * ((a-b) * steinPotential u t J Y Z w - (∫ x, normalSteinD u t (blockCoefficient J (Y w))
        (slopeDirection J (blockCoefficient J (Y w)) (pairJacobian J Y w)) x *
        blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι)) := by
    unfold stripParts
    rw [steinPotential_sum ht hy hz hd w]
    unfold steinSpeedMean a b
    ring
  rw [he,abs_mul,abs_of_nonneg (hp w)]
  exact mul_le_mul_of_nonneg_left hh (hp w)

end FPP3
