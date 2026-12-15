module

public import FPP3.Braids.TransverseTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The frame of a macroscopic tube with arbitrary spatial center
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
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem physicalShift_start (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t : ℝ) (v : BraidSpace) :
    physicalShift L M j t v 0 = recordPoint L M j t v := by
  simp [physicalShift]

theorem physicalShift_end (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t : ℝ) (v : BraidSpace) (u : ℝ) :
    physicalShift L M j t v (((u-t)*L j) • e₁) = recordPoint L M j u v := by
  have he : ((u-t)*L j) • e₁ = recordPoint L M j (u-t) 0 :=
    (braidPoint_axis _ _ _).symm
  rw [he,physicalShift_point,sub_add_cancel,zero_add]

theorem physicalShift_radius (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (t : ℝ) (v : BraidSpace) (z : Pt 2) :
    ‖Pt.tr ((physicalShift L M j t v).symm z)‖ = dist (Pt.tr z) (recordWidth M j (L j) • v) := by
  rw [dist_eq_norm]
  have he := (physicalShift L M j t v).apply_symm_apply z
  apply_fun Pt.tr at he
  simp only [physicalShift,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,Pt.tr_add] at he
  change recordWidth M j (L j) • v + Pt.tr ((physicalShift L M j t v).symm z) = Pt.tr z at he
  rw [← he,add_sub_cancel_left]

end FPP3
