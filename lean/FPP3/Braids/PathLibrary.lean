module

public import FPP3.Prism.Selection
public import FPP3.Prism.HalfSpace
public import FPP3.Prism.PriceCuts
public import FPP3.Prism.SplitCost
public import FPP3.Braids.RationalCell
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A countable family of near minimizers at every accuracy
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

theorem configuration_path_library (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (u₁ u₂ : Pt 2) :
    ∃ Γ : ℕ × ℕ → RectifiableCurve (Pt 2),
      (∀ j, (Γ j).toFun 0 = u₁ ∧ (Γ j).toFun 1 = u₂) ∧
        ∀ (ω : WhiteNoiseConfig (Pt 2)) (k : ℕ),
          ∃ l, NearCurve (convolutionDensity f σ ω) (1 / ((k:ℝ)+1)) (Γ (k,l)) := by
  choose Γ s _ hΓ h₁ using fun k : ℕ =>
    configuration_near_path hf hσ ha hb u₁ u₂ (by positivity : 0 < 1 / ((k:ℝ)+1))
  exact ⟨fun j => Γ j.1 j.2,fun j => hΓ _ _,fun ω k => ⟨s k ω,h₁ k ω⟩⟩

end FPP3
