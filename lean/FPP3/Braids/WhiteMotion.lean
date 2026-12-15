module

public import FPP3.Braids.RationalBundle
public import IsotropicVariance.Paper.Proofs.Bridge.Pullback
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint covariance of the white-noise metric under every rigid motion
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

theorem white_motion_preserving (hμ : IsWhiteNoise id μ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) :
    MeasurePreserving (whiteAct g) μ μ := by
  refine ⟨measurable_whiteAct g,?_⟩
  rw [Infra.WhiteNoiseProps.rigidMotion_law_eq (V := whiteAct g) hμ g
    (fun ω => isMovedBy_whiteAct g ω),Measure.map_id]

theorem white_motion_passage (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (ω : WhiteNoiseConfig (Pt 2)) (p q : Pt 2) :
    passageTime (convolutionDensity f σ (whiteAct g ω)) (g p) (g q) =
      passageTime (convolutionDensity f σ ω) p q := by
  have hh : convolutionDensity f σ (whiteAct g ω) ∘ g.toIsometryEquiv =
      convolutionDensity f σ ω := by
    funext z
    exact Infra.Example.convolutionDensity_covariant f hrad σ g ω _ (isMovedBy_whiteAct g ω) z
  rw [← Infra.TimeConstant.passage_eq_surface,← Infra.TimeConstant.passage_eq_surface]
  exact (Infra.TimeConstant.passage_comp_isometry g.toIsometryEquiv
    (convolutionDensity f σ (whiteAct g ω)) p q).trans
      (congrArg (fun ρ => Infra.TimeConstant.passage ρ p q) hh)

theorem white_motion_error (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (ω : WhiteNoiseConfig (Pt 2)) (p q : Pt 2) :
    passageTime (convolutionDensity f σ (whiteAct g ω)) (g p) (g q) - dist (g p) (g q) =
      passageTime (convolutionDensity f σ ω) p q - dist p q := by
  rw [white_motion_passage hrad,g.dist_map]

end FPP3
