module

public import FPP3.Braids.SpaceTimeShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translation covariance of the entire finite-record cost field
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

theorem record_shift_cost (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (s : ℝ) (v : BraidSpace) (ω : WhiteNoiseConfig (Pt 2))
    (t u : ℝ) (x y : BraidSpace) :
    recordField f σ L M j (whiteAct (physicalShift L M j s v) ω) (t+s) (u+s) (x+v) (y+v) =
      recordField f σ L M j ω t u x y := by
  have he := white_motion_passage hrad σ (physicalShift L M j s v) ω
    (recordPoint L M j t x) (recordPoint L M j u y)
  rw [physicalShift_point,physicalShift_point] at he
  unfold recordPoint at he
  rw [recordField,directedCost,he,add_sub_add_right_eq_sub]
  rfl

end FPP3
