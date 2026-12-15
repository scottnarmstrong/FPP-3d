module

public import FPP3.Braids.GridInterval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The full physical cube as an image of a centered label cube
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}

theorem gridPlacement_image (hW : 0 < W) (r : ℝ) (k k' : BraidLabel)
    (he : (a₁:ℝ) * ((u-t)*D) - t*D + a*D = (a₂:ℝ) * ((u-t)*D)) :
    gridCube ((u-t)*D) (r*W) 0 a₂ k' =
      (fun x => gridPlacement D W t u r a₁ k (braidPoint D W a x)) ''
        labelCube r (k'-k) := by
  ext z
  constructor
  · intro hz
    let g := gridPlacement D W t u r a₁ k
    have hh := hz.1
    rw [sub_zero] at hh
    have hp : Pt.lon (g.symm z) = a*D := by
      have hl := gridPlacement_lon D W t u r a₁ k (g.symm z)
      change Pt.lon (g (g.symm z)) = _ at hl
      rw [AffineIsometryEquiv.apply_symm_apply] at hl
      linarith only [he,hl,hh]
    have hi : g (braidPoint D W a (W⁻¹ • Pt.tr (g.symm z))) = z := by
      rw [braidPoint_on_plane hW hp,AffineIsometryEquiv.apply_symm_apply]
    refine ⟨_,(gridPlacement_iff hW r k k' he _).mp ?_,hi⟩
    exact hi.symm ▸ hz
  rintro ⟨x,hx,rfl⟩
  exact (gridPlacement_iff hW r k k' he x).mpr hx

end FPP3
