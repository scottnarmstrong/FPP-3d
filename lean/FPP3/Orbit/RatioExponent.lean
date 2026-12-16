module

public import FPP3.Orbit.RawSaving
public import FPP3.Orbit.SavingTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# One limiting ratio in the original uncentered metric suffices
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

noncomputable def passageAmplitude (P : Measure Ω) (W : Ω → WhiteNoiseConfig (Pt 2))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (e : Pt 2) (n : ℝ) : ℝ :=
  √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P)

theorem physical_exponent (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (he : ‖e‖ = 1) (hu : 0 < u)
    (hT : 1 ≤ T) (hp : AxisPowers (axisFluctuation (P.map W) id f (fun z => σ z / u)) T c α β)
    (hh : Tendsto (fun n => log (axisFluctuation (P.map W) id f (fun z => σ z / u) n) / log n)
      atTop (𝓝 κ)) :
    Tendsto (fun n => log (passageAmplitude P W f σ e n) / log n) atTop (𝓝 κ) := by
  have hz := (tendsto_const_nhds (x := log u)).div_atTop tendsto_log_atTop
  have hv := hz.add hh
  rw [zero_add] at hv
  refine hv.congr' ?_
  filter_upwards [eventually_ge_atTop T] with n hn
  have ht := (zero_le_one.trans hT).trans hn
  have he : passageAmplitude P W f σ e n =
      u * axisFluctuation (P.map W) id f (fun z => σ z / u) n := by
    rw [passageAmplitude,canonical_axisFluctuation hW hrad hf hσ ha hb ht he,
      axisFluctuation_div_response _ _ _ hu,mul_inv_cancel_left₀ hu.ne']
  rw [he,log_mul hu.ne' (hp.positive hn).ne',add_div]

/-- Only the hypothesis involves a chosen direction. Every unit direction
has the asserted exponent, for real distances tending to infinity. -/
theorem midpoint_ratio_exponent (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hder : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (he : ‖e‖ = 1) (ht : 1 < t)
    (hR : let S := midpointSaving (passageMean P W f σ e)
      Tendsto (fun n => S (t*n) / S n) atTop (𝓝 R)) :
    0 < R ∧ ∀ g : Pt 2, ‖g‖ = 1 →
      Tendsto (fun n => log (passageAmplitude P W f σ g n) / log n)
        atTop (𝓝 (log R / log t)) := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  obtain ⟨ε,K,c,c₀,c₁,hε,hK,hc,hc₀,hc₁,hw⟩ := common_axis_limits
  obtain ⟨T,u,hu,hT,_,hp,h⟩ := hw hμ hpos hrad hf hI hσ ha hb hder hsign
  have hβ : (1:ℝ)/3-ε < 1 := by linarith only [hε]
  have hr := h.saving_exponent hp hT hc hK hc₀ hc₁ hβ ht (R := R)
  have he' : ∀ᶠ n in atTop,
      let m := midpointSaving (passageMean P W f σ e)
      let B := midpointSaving (axisBias (P.map W) f (fun z => σ z / u))
      m (t*n) / m n = B (t*n) / B n := by
    filter_upwards [eventually_ge_atTop 0] with n hn
    exact (canonical_saving_ratio hW hrad hf hσ.continuous ha hb he hu
      (zero_lt_one.trans ht) hn).symm
  dsimp only at hR he'
  obtain ⟨hpos',_,hlim,_⟩ := hr (hR.congr' he')
  exact ⟨hpos',fun g hg => physical_exponent hW hrad hf hσ.continuous ha hb hg hu hT hp hlim⟩

end FPP3
