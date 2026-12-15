module

public import FPP3.Braids.PassageShift
public import FPP3.Braids.RationalShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The full joint law at finite scale is translation invariant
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

theorem recordRational_shift (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : ℝ) (j : ℕ)
    (s : ℚ) (v : BraidSpace) :
    (translateRational s v ∘ recordRational hf hσ hb L M j) ∘ whiteAct (physicalShift L M j s v) = recordRational hf hσ hb L M j := by
  funext ω i
  apply ContinuousMap.ext
  intro p
  change recordField f σ L M j (whiteAct (physicalShift L M j s v) ω)
    (stepStart (translateStep s i)) (stepEnd (translateStep s i)) (p.1+v) (p.2+v) =
    recordField f σ L M j ω (stepStart i) (stepEnd i) p.1 p.2
  rw [translateStep_start,translateStep_end,record_shift_cost hrad]

theorem rationalLaw_shift (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (s : ℚ) (v : BraidSpace) :
    (rationalLaw hμ hf hσ ha hb L M j).map (translateRational s v) = rationalLaw hμ hf hσ ha hb L M j := by
  apply ProbabilityMeasure.toMeasure_injective
  have hm := recordRational_measurable hf hσ ha hb L M j
  have hg := white_motion_preserving hμ (physicalShift L M j s v)
  have hv := (translateRational_continuous s v).measurable
  rw [ProbabilityMeasure.toMeasure_map,rationalLaw_measure,Measure.map_map hv hm]
  calc
    _ = (μ.map (whiteAct (physicalShift L M j s v))).map
        (translateRational s v ∘ recordRational hf hσ hb L M j) := by rw [hg.map_eq]
    _ = _ := by
      rw [Measure.map_map (hv.comp hm) hg.measurable,
        recordRational_shift hrad hf hσ hb]

end FPP3
