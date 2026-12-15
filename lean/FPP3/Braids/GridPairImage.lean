module

public import FPP3.Braids.GridImage
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One physical translation for both endpoint cubes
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

theorem gridPair_image_first (hW : 0 < W) (D t u r : ℝ) (n : ℕ) (k k' : BraidLabel) :
    (gridPair ((u-t)*D) (r*W) n k k').first =
      (fun x => gridPlacement D W t u r n k (braidPoint D W t x)) '' labelCube r 0 := by
  rw [gridPair_first,gridPlacement_image (a₁ := n) (a := t) hW r k k (by ring),sub_self]

theorem gridPair_image_second (hW : 0 < W) (D t u r : ℝ) (n : ℕ) (k k' : BraidLabel) :
    (gridPair ((u-t)*D) (r*W) n k k').second =
      (fun x => gridPlacement D W t u r n k (braidPoint D W u x)) '' labelCube r (k'-k) := by
  rw [gridPair_second,gridPlacement_image (a₁ := n) (a := u) hW r k k'
    (by push_cast; ring)]

theorem gridPair_image (hW : 0 < W) (D t u r : ℝ) (n : ℕ) (k k' : BraidLabel) :
    let g := gridPlacement D W t u r n k
    let p := gridPair ((u-t)*D) (r*W) n k k'
    p.first ×ˢ p.second =
      (fun z : BraidPair => (g (braidPoint D W t z.1),g (braidPoint D W u z.2))) ''
        jumpCells r (k'-k) := by
  dsimp only
  rw [gridPair_image_first hW,gridPair_image_second hW,jumpCells,Set.prod_image_image_eq]

end FPP3
