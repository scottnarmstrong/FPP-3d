module

public import FPP3.Braids.FieldCopies
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common separating radius along a subsequence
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
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {κ : ProbabilityMeasure (I → RationalField)}

theorem separating_translations
    (hd : Pairwise fun i k => Tendsto (fun n => dist (V n i) (V n k)) atTop atTop) :
    ∃ γ : ℕ → ℕ, Tendsto γ atTop atTop ∧
      ∀ n : ℕ, Pairwise fun i k => 2*(n:ℝ) + 2 < dist (V (γ n) i) (V (γ n) k) := by
  have hh (n : ℕ) : ∀ᶠ j in atTop,
      Pairwise fun i k => 2*(n:ℝ) + 2 < dist (V j i) (V j k) := by
    refine eventually_all.mpr fun i => eventually_all.mpr fun k => ?_
    by_cases h : i = k
    · exact Eventually.of_forall fun _ he => (he h).elim
    · exact ((hd h).eventually (eventually_gt_atTop _)).mono fun _ he _ => he
  choose γ hγ using fun n => ((eventually_ge_atTop n).and (hh n)).exists
  exact ⟨γ,tendsto_atTop_mono (fun n => (hγ n).1) tendsto_id,fun n => (hγ n).2⟩

end FPP3
