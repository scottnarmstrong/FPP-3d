module

public import FPP3.Braids.MixingSkeleton
public import FPP3.Braids.PairLimit
public import FPP3.Braids.FlatCovariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A pair of copies linked by a spatial shift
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
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {D : ℕ → BraidSpace} {G : RationalField → ℝ}

noncomputable def shiftPair (v : BraidSpace) : RationalField → Bool → RationalField :=
  shiftSamples (fun b => if b then v else 0)

theorem shiftPair_measurable (v : BraidSpace) : Measurable (shiftPair v) :=
  shiftSamples_measurable _

theorem shiftPair_mixing (hm : RationalMixing ν) (hD : Tendsto (fun n => ‖D n‖) atTop atTop) :
    Tendsto (fun n => ν.map (shiftPair (D n))) atTop (𝓝 (fieldCopies Bool ν)) := by
  refine hm Bool (fun n b => if b then D n else 0) ?_
  intro i j hij
  cases i <;> cases j
  · exact (hij rfl).elim
  · simpa using hD
  · simpa using hD
  · exact (hij rfl).elim

end FPP3
