module

public import FPP3.Braids.WhiteMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Physical translation corresponding to a shift of the scaled coordinates
-/

@[expose] public section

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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}

noncomputable def physicalShift (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (s : ℝ)
    (v : BraidSpace) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  AffineIsometryEquiv.constVAdd ℝ (Pt 2) (recordPoint L M j s v)

theorem braidPoint_add (L W t s : ℝ) (x v : BraidSpace) :
    braidPoint L W (t+s) (x+v) = braidPoint L W s v + braidPoint L W t x := by
  refine WithLp.ofLp_injective 2 (Prod.ext ?_ ?_)
  · change (t+s)*L = s*L+t*L
    ring
  · change W • (x+v) = W • v + W • x
    rw [smul_add,add_comm]

theorem physicalShift_point (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (s : ℝ)
    (v : BraidSpace) (t : ℝ) (x : BraidSpace) :
    physicalShift L M j s v (recordPoint L M j t x) = recordPoint L M j (t+s) (x+v) :=
  (braidPoint_add _ _ _ _ _ _).symm

end FPP3
