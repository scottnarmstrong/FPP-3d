module

public import FPP3.Growth.UpperFromRecords
public import FPP3.Growth.UpperPeak
public import FPP3.Growth.RecordJump
import Mathlib.Tactic.Linarith

/-!
# Uniform upper growth above a model-dependent threshold

The past window locates the maximum. A bound at one rational multiple of
the record controls its height. The lower comparison lets us replace the
record time with any sufficiently large starting distance.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d t u n A C D ρ χ α : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem upper_of_origin_gap {β Z c r N : ℝ} {k : ℚ} (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    (hα : 50/1099 < α) (hβ : 3/10 ≤ β) (hβ' : β < 1/3)
    (ht : Tendsto (powerRatio (axisRadius μ f σ) ρ) atTop atTop)
    (hc : 0 < c) (hd : 1 ≤ r) (hpow : √2/c < r^(α-ρ))
    (hD : 1 < D)
    (hno : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      (∀ i, 1 ≤ D * stepSize i → stepSize i ≤ 1 →
        IsOs (ν : Measure RationalField) 1 ((stepSize i)^β)
          (fun X => |rationalOrigin i X|)) → False)
    (hk : 0 < k) (hk' : D ≤ (k:ℝ)) (hZ : 1 ≤ Z)
    (hgap : ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
      originRay ν (rationalStep 0 k hk) Z⁻¹ < 2)
    (hN : 1 ≤ N)
    (hlo : ∀ n : ℝ, N ≤ n → ∀ t ∈ Icc 1 n,
      c * powerRatio (axisRadius μ f σ) α t * n^α ≤ axisFluctuation μ id f σ n) :
    ∃ M : ℝ, N ≤ M ∧ ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
      axisFluctuation μ id f σ n ≤
        (√2 * max 1 (√2 * Z / c) * r / c) * (n/m)^β * axisFluctuation μ id f σ m := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨B,_,hB⟩ := no_power_peak hμ hrad hf hσ ha hb hX hf₀ hm hρ hr hC hbase hno
  obtain ⟨A,_,hA⟩ :=
    radius_jump_at_records hμ hrad hf hσ ha hb hX hf₀ hm hρ hr hC hbase hk hZ hgap
  exact upper_from_window (axisRadius_continuous hf hσ ha hb)
    (fun _ ht => axisRadius_one hf hσ ha hb (zero_le_one.trans ht)) ht
    (fun _ ht => axisFluctuation_le_radius hf hσ ha hb (zero_le_one.trans ht))
    hρ (by linarith only [hr,hα]) (by linarith only [hr,hβ]) hβ' hc hd hpow hD hk' hZ
    hN hlo hB hA

theorem two_powers_to_ratio {F : ℝ → ℝ} {m β k l c τ : ℝ}
    (hu : 0 < u) (hm : 1 ≤ m) (hn : m ≤ n)
    (hl : 0 < l) (hk : 0 < k) (ht : τ ≤ α) (hs : β ≤ χ)
    (hp : 0 < u⁻¹ * F m)
    (hlo : l * (n/m)^α * (u⁻¹ * F m) ≤ u⁻¹ * F n)
    (hup : u⁻¹ * F n ≤ k * (n/m)^β * (u⁻¹ * F m))
    (hc : c = min l k⁻¹) :
    0 < F m ∧ c * (n/m)^τ ≤ F n / F m ∧ F n / F m ≤ c⁻¹ * (n/m)^χ := by
  subst c
  have hc : 0 < min l k⁻¹ := lt_min hl (inv_pos.mpr hk)
  have he : k ≤ (min l k⁻¹)⁻¹ := by
    simpa only [one_div,inv_inv] using one_div_le_one_div_of_le hc (min_le_right l k⁻¹)
  have hs₀ := zero_lt_one.trans_le hm
  have hr := (one_le_div hs₀).mpr hn
  have hr' := zero_lt_one.trans_le hr
  have hp' := pos_of_mul_pos_right hp (inv_pos.mpr hu).le
  rw [mul_left_comm _ u⁻¹] at hlo hup
  have hl' := (le_div_iff₀ hp').mpr ((mul_le_mul_iff_right₀ (inv_pos.mpr hu)).mp hlo)
  have hk' := (div_le_iff₀ hp').mpr ((mul_le_mul_iff_right₀ (inv_pos.mpr hu)).mp hup)
  refine ⟨hp',le_trans ?_ hl',hk'.trans ?_⟩
  · exact mul_le_mul (min_le_left _ _) (Real.rpow_le_rpow_of_exponent_le hr ht)
      (Real.rpow_pos_of_pos hr' _).le hl.le
  exact mul_le_mul he (Real.rpow_le_rpow_of_exponent_le hr hs)
    (Real.rpow_pos_of_pos hr' _).le (inv_pos.mpr hc).le

end FPP3
