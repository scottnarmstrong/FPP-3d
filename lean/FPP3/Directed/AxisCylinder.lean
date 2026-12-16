module

public import FPP3.Directed.PhysicalCylinder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Uniform probability for a cylinder of excluded sites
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

variable {A u v η τ δ C : ℝ} {ω : WhiteNoiseConfig (Pt 2)}

theorem canonical_axis_gap (hμ : IsWhiteNoise id μ)
    (hf₀ : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hτ : τ ∈ Ioc (0:ℝ) (1/2)) :
    ∃ d : ℝ, 0 < d ∧ ∀ᶠ n in atTop,
      let A := axisFluctuation μ id f σ n
      0 < A ∧ ∀ s ∈ Icc τ (1-τ), ∃ E, MeasurableSet E ∧
        ENNReal.ofReal d ≤ μ E ∧ ∀ ω ∈ E, AxisGap f σ n A s d ω := by
  obtain ⟨ε,K,c,c₀,c₁,hε,hK,_,hc₀,hc₁,hw⟩ := common_axis_limits
  obtain ⟨T,u,hu,_,_,hp,h⟩ := hw hμ hf₀ hrad hf hI hσ ha hb hder hsign
  have ht := hτ.1
  have hη : τ/2 ∈ Ioo (0:ℝ) (1/2) :=
    ⟨by positivity,by linarith only [hτ.2]⟩
  obtain ⟨r,hr,he⟩ := h.cylinders hK hc₀ hc₁ (by linarith only [hε]) hη
  refine ⟨min (τ/2) (min r (r*√(u⁻¹))),by positivity,?_⟩
  filter_upwards [he,eventually_ge_atTop T,eventually_gt_atTop 0] with n hh hn hn'
  have hv := hp.positive hn
  rw [axisFluctuation_div_response μ f σ hu] at hv
  have hA := pos_of_mul_pos_right hv (inv_pos.mpr hu).le
  refine ⟨hA,fun s hs => ?_⟩
  have hm := realFluctuationField_measurable hf (hσ.continuous.div_const u)
    (div_pos ha hu) (response_bounds_div hb hu) n (μ := μ)
  have hl := hh s (show s ∈ Icc (τ/2) (1-τ/2) from
    ⟨by linarith only [hs.1,ht],by linarith only [hs.2,ht]⟩)
  have ho := (cylinderGap_open hη s r).measurableSet
  change ENNReal.ofReal r ≤ (μ.map (realFluctuationField μ hf
    (hσ.continuous.div_const u) (response_bounds_div hb hu) n)) (CylinderGap hη s r) at hl
  rw [Measure.map_apply hm ho] at hl
  exact ⟨_,hm ho,(ENNReal.ofReal_le_ofReal
    ((min_le_right _ _).trans (min_le_left _ _))).trans hl,
    fun _ hω => physical_cylinder hf hσ.continuous hb hu hn' hA hs hη hω⟩

end FPP3
