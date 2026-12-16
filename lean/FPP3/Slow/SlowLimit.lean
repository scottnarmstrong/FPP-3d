module

public import FPP3.Slow.SlowTransfer
public import FPP3.Slow.SlowRegularity
public import FPP3.Slow.SlowTightness
public import FPP3.Slow.SlowCompact
public import FPP3.Slow.SlowShift
public import FPP3.Slow.SlowShear
public import FPP3.Slow.SlowSlabArray
public import FPP3.Slow.SlowPressure
public import FPP3.Slow.SlowSpatialLaw
public import FPP3.Slow.SlowPairLaw
public import FPP3.Slow.SlowAssociated
public import FPP3.Slow.SlowMixing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single directed law at the slow records
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {M : SlowParameters} {L : ℕ → ℝ} {a b d s : ℝ} {φ : ℕ → ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}

theorem slow_envelope_of_convergence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    ScaledModel ν (slowIndex M) ∧ RationalSpatialIndependence ν ∧
      RationalPairComparison ν ∧ RationalAssociated ν ∧ RationalMixing ν := by
  have hc := slow_rational_compose hμ hrad hf hσ ha hb hX h hφ hν
  have ht := slow_rational_stationary hμ hrad hf hσ ha hb hν
  have hO := slow_origin_moments hμ hrad hf hσ ha hb hX h hφ hν
  have hR := slow_regularity h.1.1 (slow_rational_cell_moments hμ hrad hf hσ ha hb hX h hφ hν)
    (slow_rational_time_limit hμ hrad hf hσ ha hb hX h hφ hν) hc
  exact ⟨⟨hR,ht,slow_rational_shear_invariant hμ hrad hf hσ ha hb hX h hφ hν,
    slow_rational_independent hμ hrad hf hσ ha hb hX h hφ hν,
    slow_rational_pressure hμ hrad hf hσ ha hb hX h hφ hν,hO,
    slow_origin_mean (fun _ hm =>
      slow_rational_origin_mean hμ hrad hf hσ ha hb hX h hφ hν hm) ht,
    slow_past hμ hrad hf hσ ha hb hX h hφ hν ht hO⟩,
    slow_rational_spatial_independence hμ hrad hf hσ ha hb hX h hφ hν hc,
    slow_rational_pair_comparison hμ hrad hf hσ ha hb hX h hφ hν hf₀ hm hc,
    slow_limit_associated hμ hf hσ ha hb h hν hf₀ hm,
    slow_rational_mixing hμ hrad hf hσ ha hb hX h hφ hν⟩

theorem slow_base_of_convergence (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    SlowBase ν (slowIndex M) := by
  obtain ⟨h₁,h₂⟩ :=
    slow_envelope_of_convergence hμ hrad hf hσ ha hb hX h.envelope hφ hν hf₀ hm
  exact ⟨h₁,slow_rational_normalized hμ hrad hf hσ ha hb hX h hφ hν,h₂⟩

theorem slow_base_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      SlowBase ν (slowIndex M) := by
  obtain ⟨φ,ν,hφ,hν⟩ := slow_rational_limit hμ hrad hf hσ ha hb hX h.envelope
  exact ⟨φ,ν,hφ,hν,slow_base_of_convergence hμ hrad hf hσ ha hb hX h hφ hν hf₀ hm⟩

/-- Each fixed long step only needs an eventual estimate on the original sequence. -/
theorem slow_law_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hfuture : ∀ t : ℝ, 1 ≤ t → ∀ᶠ j in atTop,
      braidMoment μ (axialError f σ (t * L j))
        (2 * t^((50:ℝ)/1099) * slowScale M j (L j)) ≤ 2) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      SlowLaw ν (slowIndex M) := by
  obtain ⟨φ,ν,hφ,hν,hb'⟩ := slow_base_limit hμ hrad hf hσ ha hb hX h hf₀ hm
  refine ⟨φ,ν,hφ,hν,hb',?_⟩
  intro i hi
  have hs := stepSize_pos i
  exact slow_axis_transfer hμ hrad hf hσ ha hb hX h.envelope hφ hν hb'.stationary hb'.moments
    i (by positivity) (hfuture _ hi)

end FPP3
