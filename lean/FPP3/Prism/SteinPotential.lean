module

public import FPP3.Prism.PairFamilies
public import FPP3.Prism.SteinRemainder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact translation identity for the observed Stein potential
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


noncomputable def steinPotential (u t : ℝ) (J : Finset ι)
    (Y Z : (ι → ℝ) → (ι → ℝ) → ℝ) (w : ι → ℝ) : ℝ :=
  ∫ x, normalStein u t (blockCoefficient J (Y w)) x * blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι

noncomputable def steinPotentialDerivative (u t : ℝ) (J : Finset ι)
    (Y Z : (ι → ℝ) → (ι → ℝ) → ℝ) (w : ι → ℝ) (i : ι) : ℝ :=
  ∫ x, steinDerivative u t (blockCoefficient J (Y w)) (pairJacobian J Y w i) i x *
    blockRemainder J (fun y => Y w y - Z w y) x ∂normalVector ι

theorem bounded_steinPotential (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) :
    BoundedTest (steinPotential u t J Y Z) :=
  ((normalFamily_stein ht hy.bounded_slope).mul (hy.remainder_family hz hd)).mean

theorem bounded_steinPotentialDerivative (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) (i : ι) :
    BoundedTest (fun w => steinPotentialDerivative u t J Y Z w i) :=
  ((normalFamily_steinDerivative ht hy.bounded_slope (hy.bounded_jacobian i) i).mul
    (hy.remainder_family hz hd)).mean

theorem steinPotential_price (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ) (w : ι → ℝ) :
    steinPotential u t J Y Z w =
      ∫ x, normalStein u t (blockCoefficient J (Y w)) x * Y w x ∂normalVector ι := by
  have hh := normalStein_remainder ht (hy.section_moments w) ((normalFamily_bounded hz).slice w)
    (hd w) (v := blockCoefficient J (Y w)) (w := 0)
    (fun _ hi => blockCoefficient_out hi _) (fun _ _ => rfl)
  simpa only [add_zero,steinPotential] using hh.symm

theorem steinPotential_shift (ht : t ∈ Icc 0 u) (hy : StripTranslation J (observationDirection α) Y)
    (hz : BoundedTest (Function.uncurry Z)) (hd : ∀ w, DependsOn (Z w) (↑J : Set ι)ᶜ)
    (hi : i ∈ J) (w : ι → ℝ) (h : ℝ) :
    steinPotential u t J Y Z (observationDirection α i h w) =
      ∫ x, normalStein u t (blockCoefficient J (Y (observationDirection α i h w))) x *
        blockRemainder J (fun y => Y w y - Z w y) (x+h • Pi.basisFun ℝ ι i) ∂normalVector ι := by
  classical
  rw [steinPotential_price ht hy hz hd]
  have he (x : ι → ℝ) : Y (observationDirection α i h w) x = Y w (x + h • Pi.basisFun ℝ ι i) :=
    hy.2 i hi h w x
  simp_rw [he]
  refine normalStein_remainder ht (hy.section_moments w) ((normalFamily_bounded hz).slice w)
    (hd w) (fun _ hj => blockCoefficient_out hj _) (fun j hj => ?_)
  have hji : j ≠ i := fun e => hj (e.symm ▸ hi)
  simp [Pi.basisFun_apply,hji]

end FPP3
