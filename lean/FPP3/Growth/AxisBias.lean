module

public import FPP3.Growth.RepeatedTrip
public import FPP3.Growth.LaplaceRemainder
public import FPP3.Growth.BiasScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The mean error and the exponential moment radius are comparable
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

theorem axial_error_upper (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ht : 0 ≤ t) :
    (∫ ω, axialError f σ t ω ∂μ) ≤ 2 * axisRadius μ f σ t := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let Q := axisRadius μ f σ t
  have hh := (axisRadius_le_iff hf hσ ha hb ht (μ := μ)).mp (le_refl _)
  have hQ : 0 < Q := zero_lt_one.trans_le hh.1
  have hm := (measurable_axialError hf hσ ha hb t).aemeasurable (μ := μ)
  have he := axialError_bound f ha hb ht
  have hi : Integrable (axialError f σ t) μ :=
    Integrable.of_bound hm.aestronglyMeasurable _ (ae_of_all _ fun ω => by
      rw [Real.norm_eq_abs]
      exact he ω)
  refine le_trans (b := braidMoment μ (axialError f σ t) Q * Q)
    ?_ (mul_le_mul_of_nonneg_right hh.2 hQ.le)
  unfold braidMoment
  rw [← integral_mul_const]
  apply integral_mono hi ((integrable_braidMoment hm he hQ).mul_const _)
  intro ω
  rw [← div_le_iff₀ hQ]
  exact (div_le_div_of_nonneg_right (le_abs_self _) hQ.le).trans
    ((le_add_of_nonneg_right zero_le_one).trans (add_one_le_exp _))

theorem axial_error_lower (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) (ht : 0 ≤ t)
    {k : ℕ} {c L : ℝ} (hc : 0 < c) (hk : 0 < k) (hL : 0 < L)
    (hl : 192 ≤ L*c^2) (hk' : 16*L^2 ≤ (k:ℝ)*c^2)
    (hA : c * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hB : axisRadius μ f σ ((k:ℝ)*t) ≤ L * axisRadius μ f σ t) :
    c^2/(8*L) * axisRadius μ f σ t ≤ ∫ ω, axialError f σ t ω ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let Q := axisRadius μ f σ t
  let R := L * Q
  have hh := (axisRadius_le_iff hf hσ ha hb ht (μ := μ)).mp (le_refl _)
  have hQ : 0 < Q := zero_lt_one.trans_le hh.1
  have hR : 0 < R := mul_pos hL hQ
  have he : (fun ω => exp (-axialError f σ t ω / R)) = tripWeight f σ 0 (t • e₁) t R := by
    funext ω
    rw [axialError,neg_sub,tripWeight]
  have hi := tripWeight_integrable hf hσ ha hb 0 (t • e₁) t hR (μ := μ)
  have hp := single_trip_laplace hμ hrad hf hσ ha hb hf₀ hm ht hR hk hB
  rw [← he] at hi hp
  have ht' := laplace_mean_lower (measurable_axialError hf hσ ha hb t)
    (axialError_bound f ha hb ht) hQ hR hh.2 hi hp
  refine bias_from_quadratic hc hQ hA hk hL hl hk' ?_
  unfold axisFluctuation
  rw [Real.sq_sqrt (variance_nonneg _ _)]
  let X := fun ω => passageTime (convolutionDensity f σ ω) 0 (t • e₁)
  have hx : variance (axialError f σ t) μ = variance X μ :=
    variance_sub_const (configuration_passage_measurable hf hσ ha hb _ _).aestronglyMeasurable t
  rw [hx] at ht'
  exact ht'

end FPP3
