module

public import FPP3.Orbit.SavingGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# One-step tests for the two sharp exponents
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {B : ProbabilityMeasure RealField → ℝ → ℝ} {ρ κ : ℝ}

variable {F : ℝ → ℝ} {lo hi : ℝ}

/-- Any bounded correction can certify a closed interval. No convergence
of a ratio or of a distribution over scales is assumed. -/
theorem SpaceTimeLimits.corrected_bounds (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ∀ Q, IsScalingLimit V Q → IsScalingLimit V (zoomTwo Q))
    {φ : ProbabilityMeasure RealField → ℝ} {D : ℝ}
    (hf : CorrectedStep (IsScalingLimit V) zoomTwo savingChange φ D a b) :
    a ≤ lowerIndex A ∧ upperIndex A ≤ b :=
  saving_enclose (h.saving_tests hp hT hc hK hc₀ hc₁ hβ).2
    (h.saving_orbit hp hK hc₀ hc₁ hβ hz) hf

/-- For every strictly larger interval, one may take the correction to
be an explicit function of finitely many expected savings. -/
theorem SpaceTimeLimits.finite_correction (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ∀ Q, IsScalingLimit V Q → IsScalingLimit V (zoomTwo Q))
    (ha : a < lowerIndex A) (hb : upperIndex A < b) :
    ∃ (k : ℕ) (D : ℝ), 0 < k ∧ 0 ≤ D ∧ CorrectedStep (IsScalingLimit V) zoomTwo
      savingChange (orbitAverage savingChange k) D a b := by
  obtain ⟨a',haa,ha'⟩ := exists_between ha
  obtain ⟨b',hb',hbb⟩ := exists_between hb
  obtain ⟨C,_,hw⟩ := h.saving_growth hp hT hc hK hc₀ hc₁ hβ ha' hb'
  exact (h.saving_orbit hp hK hc₀ hc₁ hβ hz).correct haa hbb hw

theorem SpaceTimeLimits.correction_criterion (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hp : AxisPowers A T c α β) (hT : 1 ≤ T) (hc : 0 < c)
    (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ∀ Q, IsScalingLimit V Q → IsScalingLimit V (zoomTwo Q)) (k : ℝ) :
    ((lowerIndex A = k ∧ upperIndex A = k) ∧
      Tendsto (fun n => log (A n) / log n) atTop (𝓝 k) ∧
      ∀ Q, IsScalingLimit V Q → FieldExponent Q k) ↔
    ∀ δ : ℝ, 0 < δ → ∃ (φ : ProbabilityMeasure RealField → ℝ) (D : ℝ), 0 ≤ D ∧
      CorrectedStep (IsScalingLimit V) zoomTwo savingChange φ D (k-δ) (k+δ) := by
  constructor
  · rintro ⟨⟨hl,hu⟩,_⟩ δ hδ
    obtain ⟨j,D,_,hD,hf⟩ := h.finite_correction hp hT hc hK hc₀ hc₁ hβ hz
      (a := k-δ) (b := k+δ) (by linarith only [hl,hδ]) (by linarith only [hu,hδ])
    exact ⟨_,D,hD,hf⟩
  intro hh
  apply (h.squeeze hp hT hc hc₀ hc₁).mp
  intro q hq
  obtain ⟨hl,hu⟩ := h.sandwich hp hT hc hq
  have he (δ : ℝ) (hδ : 0 < δ) : k-δ ≤ q ∧ q ≤ k+δ := by
    obtain ⟨φ,D,_,hf⟩ := hh δ hδ
    obtain ⟨hl',hu'⟩ := h.corrected_bounds hp hT hc hK hc₀ hc₁ hβ hz hf
    exact ⟨hl'.trans hl,hu.trans hu'⟩
  apply Set.mem_singleton_iff.mpr
  rcases lt_trichotomy q k with hq'|hq'|hq'
  · linarith only [hq',(he _ (half_pos (sub_pos.mpr hq'))).1]
  · exact hq'
  linarith only [hq',(he _ (half_pos (sub_pos.mpr hq'))).2]

end FPP3
