module

public import FPP3.Orbit.RatioExponent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Physical midpoint saving and fluctuation are comparable at every large distance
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

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)} {u : ℝ} {e : Pt 2}

theorem physical_amplitude (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (he : ‖e‖ = 1) (hu : 0 < u) (hn : 0 ≤ n) :
    axisFluctuation (P.map W) id f (fun z => σ z / u) n = passageAmplitude P W f σ e n / u := by
  rw [passageAmplitude,canonical_axisFluctuation hW hrad hf hσ ha hb hn he,
    axisFluctuation_div_response _ _ _ hu,div_eq_inv_mul]

theorem physical_powers (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (he : ‖e‖ = 1) (hu : 0 < u) (hT : 1 ≤ T)
    (hp : AxisPowers (axisFluctuation (P.map W) id f (fun z => σ z / u)) T c α β) :
    AxisPowers (passageAmplitude P W f σ e) T c α β := by
  intro m hm n hn
  have hh := hp m hm n hn
  have hm' := zero_le_one.trans (hT.trans hm)
  rw [physical_amplitude hW hrad hf hσ ha hb he hu hm',
    physical_amplitude hW hrad hf hσ ha hb he hu (hm'.trans hn),
    div_div_div_cancel_right₀ hu.ne'] at hh
  exact ⟨(div_pos_iff_of_pos_right hu).mp hh.1,hh.2⟩

/-- Distances are real. The same constants compare the midpoint saving
in one direction to the fluctuation in any other direction. -/
theorem midpoint_comparison (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) :
    ∃ T c α β r : ℝ, 1 ≤ T ∧ 0 < c ∧ 50/1099 < α ∧ β < 1/3 ∧ 0 < r ∧
      (∀ g : Pt 2, ‖g‖ = 1 → AxisPowers (passageAmplitude P W f σ g) T c α β) ∧
      ∀ᶠ n in atTop, ∀ e g : Pt 2, ‖e‖ = 1 → ‖g‖ = 1 →
        midpointSaving (passageMean P W f σ e) n / passageAmplitude P W f σ g n ∈ Ioo r r⁻¹ := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  obtain ⟨ε,K,c,c₀,c₁,hε,hK,hc,hc₀,hc₁,hw⟩ := common_axis_limits
  obtain ⟨T,u,hu,hT,_,hp,h⟩ := hw hμ hpos hrad hf hI hσ ha hb hder hsign
  have hβ : (1:ℝ)/3-ε < 1 := by linarith only [hε]
  obtain ⟨r,hr,hw'⟩ := h.saving_window hK hc₀ hc₁ hβ
  refine ⟨T,c,50/1099+ε,1/3-ε,r,hT,hc,by linarith only [hε],by linarith only [hε],
    hr,fun g hg => physical_powers hW hrad hf hσ.continuous ha hb hg hu hT hp,?_⟩
  filter_upwards [hw',eventually_ge_atTop (0:ℝ)] with n hn hn'
  intro e g he hg
  rw [canonical_saving hW hrad hf hσ.continuous ha hb he hu hn',
    physical_amplitude hW hrad hf hσ.continuous ha hb hg hu hn',
    div_div_div_cancel_right₀ hu.ne'] at hn
  exact hn

end FPP3
