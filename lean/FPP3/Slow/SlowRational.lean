module

public import FPP3.Slow.SlowField
public import FPP3.Braids.RationalIntegral
public import FPP3.Braids.RationalObservations
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational laws and weak transfer from slow records
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

noncomputable def slowRational (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : RationalField :=
  fun i => slowSlice hf hσ hb L M j (stepStart i) (stepEnd i) ω

theorem slowRational_apply (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) (h : l < m)
    (x y : BraidSpace) :
    slowRational hf hσ hb L M j ω (rationalStep l m h) (x,y) =
      slowField f σ L M j ω l m x y := rfl

theorem slowRational_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) : Measurable (slowRational hf hσ hb L M j) :=
  Measurable.of_eval fun i =>
    slowSlice_measurable hf hσ ha hb L M j (stepStart i) (stepEnd i)

noncomputable def slowLawAt (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) :
    ProbabilityMeasure RationalField :=
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  probabilityLaw μ (slowRational hf hσ hb L M j) (slowRational_measurable hf hσ ha hb L M j)

theorem slowLawAt_measure (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) :
    (slowLawAt hμ hf hσ ha hb L M j : Measure RationalField) = μ.map (slowRational hf hσ hb L M j) :=
  rfl

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_rational_distribution [IsProbabilityMeasure μ] (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    TendstoInDistribution (fun j => slowRational hf hσ hb L M (φ j))
      atTop id (fun _ => μ) (ν : Measure RationalField) := by
  refine ⟨fun j => (slowRational_measurable hf hσ ha hb L M (φ j)).aemeasurable,
    measurable_id.aemeasurable,?_⟩
  have he : (⟨(ν : Measure RationalField).map id,inferInstance⟩ :
      ProbabilityMeasure RationalField) = ν := Subtype.ext Measure.map_id
  rw [he]
  exact hν

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_rational_open_transfer (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    {G : Set RationalField} (hG : IsOpen G)
    (h : ∀ᶠ j in atTop, μ {ω | slowRational hf hσ hb L M j ω ∈ G} ≤ ζ) :
    (ν : Measure RationalField) G ≤ ζ := by
  refine (ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν hG).trans
    (liminf_le_of_frequently_le (Eventually.frequently ?_))
  filter_upwards [hφ.tendsto_atTop.eventually h] with j hj
  rw [slowLawAt_measure,Measure.map_apply
    (slowRational_measurable hf hσ ha hb L M (φ j)) hG.measurableSet]
  exact hj

theorem slow_rational_open_real (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    {G : Set RationalField} (hG : IsOpen G) (hδ : 0 ≤ δ)
    (h : ∀ᶠ j in atTop, μ.real {ω | slowRational hf hσ hb L M j ω ∈ G} ≤ δ) :
    (ν : Measure RationalField).real G ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hh : (ν : Measure RationalField) G ≤ ENNReal.ofReal δ := by
    refine slow_rational_open_transfer hμ hf hσ ha hb hφ hν hG ?_
    filter_upwards [h] with j hj
    have he := ENNReal.ofReal_le_ofReal hj
    rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at he
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hh).trans_eq (ENNReal.toReal_ofReal hδ)

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_rational_lintegral_bound (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hF : Continuous F₀) (hF' : ∀ X, 0 ≤ F₀ X)
    (h : ∀ᶠ j in atTop, (∫⁻ ω, ENNReal.ofReal (F₀ (slowRational hf hσ hb L M j ω)) ∂μ) ≤ ζ) :
    (∫⁻ X, ENNReal.ofReal (F₀ X) ∂(ν : Measure RationalField)) ≤ ζ := by
  let V := fun j => slowLawAt hμ hf hσ ha hb L M (φ j)
  have hop (G : Set RationalField) (hG : IsOpen G) :
      (ν : Measure RationalField) G ≤ atTop.liminf (fun j => (V j : Measure RationalField) G) :=
    ProbabilityMeasure.le_liminf_measure_open_of_tendsto hν hG
  have hh := lintegral_le_liminf_lintegral_of_forall_isOpen_measure_le_liminf_measure
    hF (show 0 ≤ F₀ from hF') hop
  refine hh.trans (liminf_le_of_frequently_le (Eventually.frequently ?_))
  filter_upwards [hφ.tendsto_atTop.eventually h] with j hj
  change (∫⁻ X, ENNReal.ofReal (F₀ X) ∂(slowLawAt hμ hf hσ ha hb L M (φ j) : Measure RationalField)) ≤ ζ
  rw [slowLawAt_measure,lintegral_map hF.measurable.ennreal_ofReal
    (slowRational_measurable hf hσ ha hb L M (φ j))]
  exact hj

end

end FPP3
