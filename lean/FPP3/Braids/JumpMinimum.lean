module

public import FPP3.Braids.LabelGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Free-endpoint minima of continuous time slices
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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}

noncomputable def jumpMinimum (i : RationalStep) (r : ℝ) (k : BraidLabel) (X : RationalField) : ℝ :=
  sInf (X i '' jumpCells r k)

theorem jumpMinimum_continuous (i : RationalStep) (hr : 0 ≤ r) (k : BraidLabel) :
    Continuous (jumpMinimum i r k) :=
  (jumpCells_compact hr k).continuous_sInf
    (f := fun (X : RationalField) v => X i v) (continuous_rational_move i)

theorem jumpMinimum_attained (i : RationalStep) (hr : 0 ≤ r)
    (k : BraidLabel) (X : RationalField) :
    ∃ x y, (x,y) ∈ jumpCells r k ∧ jumpMinimum i r k X = X i (x,y) := by
  obtain ⟨⟨x,y⟩,hxy,he,_⟩ := (jumpCells_compact hr k).exists_sInf_image_eq_and_le
    (jumpCells_nonempty hr k) (X i).continuous.continuousOn
  exact ⟨x,y,hxy,he⟩

theorem jumpMinimum_le (i : RationalStep) (hr : 0 ≤ r) (X : RationalField)
    (h : (x,y) ∈ jumpCells r k) : jumpMinimum i r k X ≤ X i (x,y) :=
  csInf_le ((jumpCells_compact hr k).image (X i).continuous).bddBelow (mem_image_of_mem _ h)

end FPP3
