module

public import FPP3.Scaling.RealOrigin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Exponential control of the rescaled passage times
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

theorem realOrigin_exp [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ht : 0 < t) (hn : 0 < n)
    (hp : 0 < axisFluctuation μ id f σ n) (hr : 0 < r)
    (he : axisRadius μ f σ (t*n) ≤ r * axisFluctuation μ id f σ n) :
    ExpControl μ (realOrigin ht ∘ realFluctuationField μ hf hσ hb n) r := by
  have ht' := (mul_pos ht hn).le
  have hh := ((axisRadius_le_iff hf hσ ha hb ht').mp he).2
  have hu := (braidMoment_le_iff (measurable_axialError hf hσ ha hb _).aemeasurable
    (axialError_bound f ha hb ht') (mul_pos hr hp)).mp hh
  simp only [ExpControl,Function.comp_apply,realOrigin_apply,abs_div,abs_of_pos hp,div_div]
  rwa [mul_comm r] at hu

theorem AxisPowers.fixed_ratio {A : ℝ → ℝ} (h : AxisPowers A T c α β) (hT : 1 ≤ T)
    (hc : 0 < c) (ht : 0 < t) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℝ, T ≤ n → T ≤ t*n → A (t*n) ≤ C * A n := by
  rcases le_total 1 t with he | he
  · refine ⟨c⁻¹ * t^β,by positivity,?_⟩
    intro n hn _
    have hn' := zero_lt_one.trans_le (hT.trans hn)
    have hh := (h n hn (t*n) (le_mul_of_one_le_left hn'.le he)).2.2
    rw [mul_div_cancel_right₀ _ hn'.ne'] at hh
    exact (div_le_iff₀ (h.positive hn)).mp hh
  · refine ⟨(c * (1/t)^α)⁻¹,by positivity,?_⟩
    intro n hn ht'
    have hn' := zero_lt_one.trans_le (hT.trans hn)
    have hh := (h (t*n) ht' n (mul_le_of_le_one_left hn'.le he)).2.1
    rw [show n/(t*n) = 1/t by field_simp] at hh
    rw [inv_mul_eq_div,le_div_iff₀ (by positivity),mul_comm]
    exact (le_div_iff₀ (h.positive ht')).mp hh

theorem bounded_time_exp (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop) (ht : 0 < t) :
    ∃ r : ℝ, 0 < r ∧ ∀ᶠ j in atTop,
      ExpControl μ (realOrigin ht ∘ realFluctuationField μ hf hσ hb (L j)) r := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨C,hC,hb'⟩ := h.fixed_ratio hT hc ht
  refine ⟨C/c₀,div_pos hC hc₀,?_⟩
  filter_upwards [hL.eventually (eventually_ge_atTop T),
    (hL.const_mul_atTop ht).eventually (eventually_ge_atTop T)] with j hj ht'
  refine realOrigin_exp hf hσ ha hb ht (zero_lt_one.trans_le (hT.trans hj))
    (h.positive hj) (div_pos hC hc₀) ?_
  rw [div_mul_eq_mul_div,le_div_iff₀ hc₀,mul_comm]
  exact (hQ _ ht').trans (hb' _ hj ht')

end FPP3
