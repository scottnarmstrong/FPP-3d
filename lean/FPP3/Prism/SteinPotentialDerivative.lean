module

public import FPP3.Prism.SteinPotential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Directional derivatives and the exact Stein interpolation identity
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


theorem steinPotential_deriv (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hi : i ∈ J) (w : ι → ℝ) :
    HasDerivAt (fun h => steinPotential u t J Y Z (observationDirection α i h w))
      (steinPotentialDerivative u t J Y Z w i) 0 := by
  let p := fun h => blockCoefficient J (Y (observationDirection α i h w))
  let p' := fun h => pairJacobian J Y (observationDirection α i h w) i
  have hp (j) : ∃ M, ∀ h, |p h j| ≤ M := by
    obtain ⟨M,_,hb⟩ := (hy.bounded_slope j).2
    exact ⟨M,fun _ => hb _⟩
  have hp' (j) : ∃ M, ∀ h, |p' h j| ≤ M := by
    obtain ⟨M,_,hb⟩ := (hy.bounded_jacobian i j).2
    exact ⟨M,fun _ => hb _⟩
  have hline (a : ℝ) (j : ι) : HasDerivAt (fun h => p h j) (p' a j) a := by
    have hh (y : ι → ℝ) :
        HasLineDerivAt ℝ (fun z => blockCoefficient J (Y z) j) (pairJacobian J Y y i j)
          y (α • Pi.basisFun ℝ ι i) := (hy.coefficient hi j).2.2 y
    exact line_derivative_shift hh w a
  have hh := normalStein_shift_deriv ht hp hp' hline ((hy.remainder_family hz hd).slice w) i
  simp_rw [steinPotential_shift ht hy hz hd hi w]
  simpa only [p,p',observationDirection_zero,id_eq,steinPotentialDerivative] using hh

theorem steinPotential_density (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) :
    StripDensity α J (steinPotential u t J Y Z) (steinPotentialDerivative u t J Y Z) :=
  ⟨bounded_steinPotential ht hy hz hd,fun i hi =>
    ⟨bounded_steinPotential ht hy hz hd,bounded_steinPotentialDerivative ht hy hz hd i,
      steinPotential_deriv ht hy hz hd hi⟩⟩

theorem steinPotential_sum (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (w : ι → ℝ) :
    (∑ i ∈ J, blockCoefficient J (Y w) i * steinPotentialDerivative u t J Y Z w i) =
      (∫ x, normalSteinSpeed u t (blockCoefficient J (Y w)) x * blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι) +
      (∫ x, normalSteinD u t (blockCoefficient J (Y w))
        (slopeDirection J (blockCoefficient J (Y w)) (pairJacobian J Y w)) x *
        blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι) :=
  steinDerivative_sum_integral ht (fun _ hi => blockCoefficient_out hi _) _
    ((hy.remainder_family hz hd).slice w)

end FPP3
