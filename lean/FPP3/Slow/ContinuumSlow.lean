module

public import FPP3.Slow.NormalizedSlow
public import FPP3.Prism.ContinuumLower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A failed lower power produces a single slow law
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

theorem axisFluctuation_div_response (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (hu : 0 < u) (n : ℝ) :
    axisFluctuation μ id f (fun z => σ z / u) n = u⁻¹ * axisFluctuation μ id f σ n := by
  simp only [axisFluctuation,passageTime_div_response f σ hu]
  simp only [div_eq_mul_inv,variance_mul_const]
  rw [mul_comm _ (u⁻¹^2),Real.sqrt_mul (sq_nonneg _),Real.sqrt_sq (inv_nonneg.mpr hu.le)]

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}

theorem canonical_axisFluctuation (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hn : 0 ≤ n) {e : Pt 2} (he : ‖e‖ = 1) :
    Real.sqrt (variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) =
      axisFluctuation (P.map W) id f σ n := by
  have hμ : IsWhiteNoise id (P.map W) := Bridge.isWhiteNoise_id_map hW
  let : IsProbabilityMeasure (P.map W) := isProbabilityMeasure hμ
  rw [(passage_identDistrib hW hμ hf hσ 0 (n • e)).variance_eq,
    sqrt_variance_eq_axisFluctuation (by decide : 1 ≤ 2) hμ hrad hf hσ ⟨a,b,ha,hb⟩ hn he]

theorem continuum_slow_law_of_power {χ : ℝ} (hχ : χ ≤ 50/1099) (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ)
    (hb : ∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M)
    (hD : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
        n ^ χ ≤ Real.sqrt (variance T P)) :
    ∃ (ρ : ℝ) (ν : ProbabilityMeasure RationalField), 0 < ρ ∧ ρ ≤ 1/100 ∧ SlowLaw ν ρ := by
  obtain ⟨ε,hε,N,hN,hL⟩ := continuum_fluctuation_lower hW f hpos hrad hf hI σ hσ hb hD hsign
  obtain ⟨a,b,ha,hb⟩ := hb
  let μ := P.map W
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨u,hu,ht,hl,C,hC,_,hbase⟩ :=
    canonical_normalized_base hμ hrad hf hσ.continuous ha hb
  obtain ⟨d,hd⟩ := signed_response_order hsign
  refine normalized_slow_law hμ hrad hf (hσ.continuous.div_const u) (div_pos ha hu)
    (response_bounds_div hb hu) ⟨ht,hl⟩ hpos
    (fun x y h => div_le_div_of_nonneg_right (hd x y h) hu.le) hC hbase (inv_pos.mpr hu) hε ?_ ?_
  · filter_upwards [eventually_ge_atTop N] with n hn
    rw [axisFluctuation_div_response μ f σ hu]
    refine mul_le_mul_of_nonneg_left ?_ (inv_pos.mpr hu).le
    have hh := hL n hn e₁ norm_e₁
    dsimp only at hh
    rwa [canonical_axisFluctuation hW hrad hf hσ.continuous ha hb
      ((zero_le_one.trans hN).trans hn) norm_e₁] at hh
  intro T hT
  by_contra! h
  refine hfail ⟨T,hT,?_⟩
  intro n hn e he
  dsimp only
  rw [canonical_axisFluctuation hW hrad hf hσ.continuous ha hb
    ((zero_le_one.trans hT).trans hn) he]
  have hh := h n hn
  rw [axisFluctuation_div_response μ f σ hu] at hh
  exact (Real.rpow_le_rpow_of_exponent_le (hT.trans hn) hχ).trans
    ((mul_lt_mul_iff_right₀ (inv_pos.mpr hu)).mp hh).le

theorem continuum_slow_law (hW : IsWhiteNoise W P)
    (hpos : ∀ x, 0 ≤ f x) (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y)
    (hf : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hI : 0 < (∫ x, f x))
    (hσ : ContDiff ℝ 2 σ)
    (hb : ∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M)
    (hD : ∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B)
    (hsign : (∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0))
    (hfail : ¬ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
        n ^ ((1 : ℝ) / 22) ≤ Real.sqrt (variance T P)) :
    ∃ (ρ : ℝ) (ν : ProbabilityMeasure RationalField), 0 < ρ ∧ ρ ≤ 1/100 ∧ SlowLaw ν ρ := by
  exact continuum_slow_law_of_power (by norm_num) hW hpos hrad hf hI hσ hb hD hsign hfail

end FPP3
