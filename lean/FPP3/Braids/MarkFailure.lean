module

public import FPP3.Braids.MappedStability
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform conditional smallness of the mark tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}


def testFailure (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace)
    (B D K τ δ u : ℝ) (r : ℚ) (y : MarkCenter) : Set RationalField :=
  {X | ∃ hr : 0 < r, centerValid r y ∧
    priceFailure (testStart r y) (testStop r y) B D K τ δ u
      (testField ν hr y X) (testPrices ν ℓ p r y X)}

def RowTolerance (B D K τ δ u ξ : ℝ) :=
  ∀ (ν : ProbabilityMeasure RationalField), MomentLimit ν →
  ∀ (S : Finset ℕ) (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ),
  RecordedRows ν S r₀ → (∀ j ∈ S, D < (H₀ j)^3) →
  ∀ (ℓ : ℝ) (p : BraidSpace), SmallFailures ν S r₀ H₀
    (fun j => testFailure ν ℓ p B D K τ δ u (r₀ j)) ξ

theorem testField_preserving (hν : MomentLimit ν) (hr : 0 < r)
    (he : r = i.val.2-i.val.1) (y : MarkCenter) :
    MeasurePreserving (testField ν hr y)
      (ν : Measure RationalField) (scaleLaw ν (1/5) i : Measure RationalField) := by
  subst r
  exact localField_preserving hν _ _ _

theorem row_tolerance (hB : 0 ≤ B) (hD : B < D) (K : ℝ)
    (hδ : 0 < δ) (hu : 0 < u) (hε : 0 < ε) :
    ∃ τ : ℝ, 0 < τ ∧ RowTolerance B D K τ δ u ε := by
  have hr : (1:ℝ)/5 ≤ 1/3 := by norm_num
  obtain ⟨τ,hτ,hh⟩ := uniform_price_stability (by norm_num) hr
    (by norm_num : (0:ℝ) < 12) 24 hB hD K hδ hu hε
  refine ⟨τ,hτ,?_⟩
  intro ν hν S r₀ H₀ hs hH ℓ p j hj y
  dsimp only
  by_cases hy : centerValid (r₀ j) y
  · obtain ⟨i,hi,he⟩ := hs j hj
    have hu' : 0 < r₀ j := he.symm ▸ sub_pos.mpr i.property
    have hl : (r₀ j:ℝ) ≤ 1 := by rw [he,stepSize_rat]; exact hi.1
    have hν' : RecordLaw (scaleLaw ν (1/5) i) (1/5) := ⟨ν,i,hν,hi,rfl⟩
    have hp : MeasurePreserving (testField ν hu' y)
        (ν : Measure RationalField) (scaleLaw ν (1/5) i : Measure RationalField) :=
      testField_preserving hν _ he y
    have hf : testFailure ν ℓ p B D K τ δ u (r₀ j) y = {X |
        priceFailure (testStart (r₀ j) y) (testStop (r₀ j) y) B D K τ δ u
          (testField ν hu' y X) (testPrices ν ℓ p (r₀ j) y X)} := by
      ext X
      exact ⟨fun ⟨_,_,h⟩ => h,fun h => ⟨hu',hy,h⟩⟩
    rw [hf]
    exact mapped_failure (test_order hu' hy) hD.le hu
      (markExterior_le _ _ _ _) (interiorInfo_le _ _ _)
      (test_independent hν hu' hl (hH j hj) y).symm
      (testField_interior hν hu' hl D y) (priceSlice_exterior _ _ _ _ _ _ _ _)
      (hν'.scaled hr).perturbation hp hε.le
      (fun g => hh _ hν' _ _ (test_duration hu' hy) g g.continuous)
  have he : testFailure ν ℓ p B D K τ δ u (r₀ j) y = ∅ := by
    exact eq_empty_iff_forall_notMem.mpr fun _ ⟨_,hc,_⟩ => hy hc
  rw [he]
  refine ⟨MeasurableSet.empty,fun A _ => ?_⟩
  simpa only [inter_empty,measureReal_empty] using mul_nonneg hε.le
    (measureReal_nonneg (μ:=(ν : Measure RationalField)) (s:=A))

end FPP3
