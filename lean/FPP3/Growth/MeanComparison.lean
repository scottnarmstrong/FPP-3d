module

public import FPP3.Growth.AxisBias
public import FPP3.Slow.PowerRecords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A mean estimate from comparison of fluctuations at two scales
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

theorem radius_multiple {Q F : ℝ → ℝ} {M t K c L α β : ℝ} {k : ℕ}
    (hM : 1 ≤ M) (ht : M ≤ t) (hk : 0 < k) (hc : 0 < c) (hK : 0 < K) (hβ : β ≤ 1/3)
    (hscale : K*(k:ℝ)^((1:ℝ)/3)*√2 ≤ L*c)
    (hF : 0 ≤ F t) (hQ : 1 ≤ Q t) (hf : F t ≤ √2 * Q t)
    (hlo : ∀ n : ℝ, M ≤ n → ∀ u ∈ Icc 1 n, c * powerRatio Q α u * n^α ≤ F n)
    (hup : ∀ n : ℝ, t ≤ n → F n ≤ K * (n/t)^β * F t) :
    c * Q t ≤ F t ∧ Q ((k:ℝ)*t) ≤ L * Q t := by
  have ht₀ := zero_lt_one.trans_le (hM.trans ht)
  have hk₁ : 1 ≤ (k:ℝ) := by exact_mod_cast hk
  have htk := le_mul_of_one_le_left ht₀.le hk₁
  have lower (n : ℝ) (hn : t ≤ n) : c * Q n ≤ F n := by
    have hh := hlo n (ht.trans hn) n ⟨(hM.trans ht).trans hn,le_rfl⟩
    rwa [mul_assoc, powerRatio_mul _ _ (ht₀.trans_le hn)] at hh
  refine ⟨lower _ le_rfl,(mul_le_mul_iff_right₀ hc).mp ?_⟩
  have hu := hup _ htk
  rw [mul_div_cancel_right₀ _ ht₀.ne'] at hu
  refine (lower _ htk).trans (hu.trans ?_)
  have hp := Real.rpow_le_rpow_of_exponent_le hk₁ hβ
  refine le_trans (mul_le_mul (mul_le_mul_of_nonneg_left hp hK.le) hf hF (by positivity)) ?_
  rw [← mul_assoc]
  exact (mul_le_mul_of_nonneg_right hscale (zero_le_one.trans hQ)).trans_eq (by ring)

theorem normalized_mean_comparison (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v) {M c K L α β : ℝ} {k : ℕ}
    (hM : 1 ≤ M) (hc : 0 < c) (hK : 0 < K) (hβ : β ≤ 1/3)
    (hk : 0 < k) (hL : 0 < L) (hl : 192 ≤ L*c^2) (hk' : 16*L^2 ≤ (k:ℝ)*c^2)
    (hscale : K*(k:ℝ)^((1:ℝ)/3)*√2 ≤ L*c)
    (hlo : ∀ n : ℝ, M ≤ n → ∀ u ∈ Icc 1 n,
      c * powerRatio (axisRadius μ f σ) α u * n^α ≤ axisFluctuation μ id f σ n)
    (hup : ∀ t : ℝ, M ≤ t → ∀ n : ℝ, t ≤ n →
      axisFluctuation μ id f σ n ≤ K * (n/t)^β * axisFluctuation μ id f σ t) :
    ∀ t : ℝ, M ≤ t →
      let Q := axisRadius μ f σ t
      let m := ∫ ω, axialError f σ t ω ∂μ
      c * Q ≤ axisFluctuation μ id f σ t ∧ axisFluctuation μ id f σ t ≤ √2 * Q ∧
        c^2/(8*L) * Q ≤ m ∧ m ≤ 2 * Q := by
  intro t ht
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have ht₀ := (zero_le_one.trans hM).trans ht
  have hq := axisRadius_one (μ := μ) hf hσ ha hb ht₀
  have hu := axisFluctuation_le_radius (μ := μ) hf hσ ha hb ht₀
  obtain ⟨h₁,h₂⟩ := radius_multiple hM ht hk hc hK hβ hscale
    (axisFluctuation_nonneg _ (P := μ) (W := id) (f := f) (σ := σ)) hq hu hlo (hup t ht)
  exact ⟨h₁,hu,axial_error_lower hμ hrad hf hσ ha hb hf₀ hm ht₀ hc hk hL hl hk' h₁ h₂,
    axial_error_upper hμ hf hσ ha hb ht₀⟩

end FPP3
