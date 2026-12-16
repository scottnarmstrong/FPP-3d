module

public import FPP3.Slow.FillingCost
public import FPP3.Slow.LongLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A vanishing upper bound for a fast initial segment at an oversized peak
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem small_peak_probability {p Q : ℝ} (hp : 0 ≤ p) (hα : 0 ≤ α)
    (hK : 0 < K) (hD : 1 ≤ D) (hA : 0 < A) (hu : 1 ≤ u) (hun : u ≤ n) (hn : n < D*u)
    (hq : A*u^α ≤ Q) (ha : 0 ≤ a) (ha' : a ≤ K*n^α) (hv : p*Q^2 ≤ 2*a^2) :
    p ≤ 2*(K*D^α)^2/A^2 := by
  have hu' := zero_lt_one.trans_le hu
  have hz := Real.rpow_pos_of_pos hu' α
  have hh : a ≤ K*D^α*u^α := by
    refine ha'.trans ?_
    rw [mul_assoc,← Real.mul_rpow (zero_le_one.trans hD) hu'.le]
    exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow
      ((zero_le_one.trans hu).trans hun) hn.le hα) hK.le
  have he := (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (mul_pos hA hz).le hq 2) hp).trans
    (hv.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ha hh 2) (by norm_num)))
  rw [mul_pow,mul_pow,← mul_assoc p,← mul_assoc (2:ℝ)] at he
  exact (le_div_iff₀ (sq_pos_of_pos hA)).mpr ((mul_le_mul_iff_left₀ (sq_pos_of_pos hz)).mp he)

theorem failing_peak_upper (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (hf₀ : ∀ x, 0 ≤ f x)
    (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hα : 0 ≤ α) (hK : 0 < K) (hD : 1 ≤ D) (hA : 0 < A)
    (hu : 1 ≤ u) (hun : u ≤ n) (hn : n < D*u)
    (hq : A ≤ powerRatio (axisRadius μ f σ) α u)
    (hh : ∀ t ∈ Icc 1 n, powerRatio (axisRadius μ f σ) α t ≤ powerRatio (axisRadius μ f σ) α u)
    (hbad : axisFluctuation μ id f σ n ≤ K*n^α) :
    let Q := axisRadius μ f σ u
    let H := fillingAllowance b D α + 1
    μ.real (quickTrip f σ 0 (u • e₁) (u-H*Q)) ≤ 2*(K*D^α)^2/A^2 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  refine small_peak_probability measureReal_nonneg hα hK hD hA hu hun hn
    ((le_div_iff₀ (Real.rpow_pos_of_pos (zero_lt_one.trans_le hu) α)).mp hq)
    (axisFluctuation_nonneg _) hbad
    (peak_variance hμ hrad hf hσ ha hb hX hf₀ hm ?_ hα hD hu hun hn hh)
  have hc : 0 < b := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hB : b+1 ≤ fillingAllowance b D α := le_max_left _ _
  exact hB.trans (le_mul_of_one_le_right
    ((show 0 ≤ b+1 by positivity).trans hB)
    (axisRadius_one hf hσ ha hb (zero_le_one.trans hu)))

theorem slowRational_fast_start (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    {L : ℕ → ℝ} {M : SlowParameters} (h : SlowEnvelope μ (axialError f σ) M L)
    (j : ℕ) (H : ℝ) :
    {ω | rationalOrigin unitStep (slowRational hf hσ hb L M j ω) < -H} ⊆
      quickTrip f σ 0 (L j • e₁) (L j - H * slowScale M j (L j)) := by
  intro ω hω
  have hp := slowScale_pos h.1 j (slow_length_pos h j)
  change rationalOrigin unitStep (slowRational hf hσ hb L M j ω) < -H at hω
  rw [rationalOrigin_slow,show stepStart unitStep = 0 by simp [stepStart,unitStep,rationalStep],
    show stepEnd unitStep = 1 by simp [stepEnd,unitStep,rationalStep],slowRecord_origin_zero,
    one_mul,div_lt_iff₀ hp] at hω
  unfold axialError at hω
  change passageTime (convolutionDensity f σ ω) 0 (L j • e₁) ≤ _
  linarith only [hω]

end FPP3
