module

public import FPP3.Braids.PathLibrary
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A measurable price from paths with one unit of clearance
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

def PriceClearance (S : Set (Pt 2)) (ρ : Pt 2 → ℝ) (u₁ u₂ : Pt 2) : Prop :=
  ∀ z, passageTime ρ u₁ z + passageTime ρ z u₂ ≤ passageTime ρ u₁ u₂ + 1 →
    closedBall z 1 ⊆ S

noncomputable def regionalLibraryPrice (S : Set (Pt 2)) (Γ : ℕ × ℕ → RectifiableCurve (Pt 2))
    (ρ : Pt 2 → ℝ) : ℝ :=
  (⨅ j : {j // WithinNoise S (Γ j)}, pathCost ρ (Γ j.val))

theorem regionalLibraryPrice_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (S : Set (Pt 2)) (Γ : ℕ × ℕ → RectifiableCurve (Pt 2)) :
    Measurable[regionInfo S] (fun ω => regionalLibraryPrice S Γ (convolutionDensity f σ ω)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact Measurable.iInf (fun j : {j // WithinNoise S (Γ j)} =>
    regional_pathCost hf hσ _ j.property)

theorem regionalLibraryPrice_le (Γ : ℕ × ℕ → RectifiableCurve (Pt 2)) {j : ℕ × ℕ}
    (hj : WithinNoise S (Γ j)) (ρ : Pt 2 → ℝ) :
    regionalLibraryPrice S Γ ρ ≤ pathCost ρ (Γ j) := by
  refine ciInf_le (f := (fun j : {j // WithinNoise S (Γ j)} => pathCost ρ (Γ j.val))) ?_ ⟨j,hj⟩
  exact ⟨0,by rintro _ ⟨_,rfl⟩; exact ENNReal.toReal_nonneg⟩

end FPP3
