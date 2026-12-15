module

public import FPP3.Braids.CellMaximum
public import FPP3.Braids.CellCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exponential estimate for the cell maximum as a field observable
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

theorem cellMaximum_record (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) :
    ∃ C : ℝ, 0 < C ∧ ∀ i : RationalStep, stepSize i ≤ 1 → ∀ p q : BraidSpace,
      ∀ᶠ j in atTop, IsOs μ 1 (C*(stepSize i)^((1:ℝ)/3))
        (fun ω => cellMaximum i p q ((stepSize i)^((2:ℝ)/3)) (recordRational hf hσ hb L M j ω)) := by
  obtain ⟨C,hC,hh⟩ := cell_correction hμ hrad hf hσ ha hb hX h
  refine ⟨C,hC,?_⟩
  intro i hi p q
  have hs := stepSize_pos i
  have hu : stepEnd i-stepStart i ∈ Icc (stepSize i) (2*stepSize i) :=
    ⟨le_rfl,show stepSize i ≤ 2*stepSize i by linarith only [hs]⟩
  filter_upwards [hh (stepSize i) hs hi (max ‖p‖ ‖q‖)] with j hj
  obtain ⟨U,hU,_,hk⟩ := hj _ _ p q hu (le_max_left _ _) (le_max_right _ _)
  have he := cellMaximum_continuous i p q ((stepSize i)^((2:ℝ)/3))
  refine hU.mono zero_le_one (by positivity)
    (he.measurable.comp (recordRational_measurable hf hσ ha hb L M j)).aemeasurable (ae_of_all _ ?_)
  intro ω
  exact cellMaximum_le (by positivity) (hk ω)

end FPP3
