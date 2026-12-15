module

public import FPP3.Braids.RationalLimit
public import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing open exceptional sets to the rational-time limit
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

theorem rational_open_transfer (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    {G : Set RationalField} (hG : IsOpen G)
    (h : ∀ᶠ j in atTop, μ {ω | recordRational hf hσ hb L M j ω ∈ G} ≤ ζ) :
    (ν : Measure RationalField) G ≤ ζ := by
  refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν hG).trans
    (liminf_le_of_frequently_le (Eventually.frequently ?_))
  filter_upwards [hφ.tendsto_atTop.eventually h] with j hj
  rw [rationalLaw_measure,Measure.map_apply
    (recordRational_measurable hf hσ ha hb L M (φ j)) hG.measurableSet]
  exact hj

theorem rational_open_real (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    {G : Set RationalField} (hG : IsOpen G) (hδ : 0 ≤ δ)
    (h : ∀ᶠ j in atTop, μ.real {ω | recordRational hf hσ hb L M j ω ∈ G} ≤ δ) :
    (ν : Measure RationalField).real G ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hh : (ν : Measure RationalField) G ≤ ENNReal.ofReal δ := by
    refine rational_open_transfer hμ hf hσ ha hb hφ hν hG ?_
    filter_upwards [h] with j hj
    have he := ENNReal.ofReal_le_ofReal hj
    rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at he
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hh).trans_eq (ENNReal.toReal_ofReal hδ)

theorem rational_closed_ae (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    {G : Set RationalField} (hG : IsClosed G)
    (h : ∀ᶠ j in atTop, ∀ ω, recordRational hf hσ hb L M j ω ∈ G) :
    ∀ᵐ X ∂(ν : Measure RationalField), X ∈ G := by
  rw [ae_iff]
  refine nonpos_iff_eq_zero.mp (rational_open_transfer hμ hf hσ ha hb hφ hν hG.isOpen_compl ?_)
  filter_upwards [h] with j hj
  simp [hj]

end FPP3
