module

public import FPP3.Braids.ScaledProvider
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reduction of a failed power bound to an exponential crossing
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t L Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem canonical_upper_failure {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : Ω → WhiteNoiseConfig (Pt 2)} (hW : IsWhiteNoise W P)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ e : Pt 2, ‖e‖ = 1 →
        √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)) P) ≤
          n ^ ((1 : ℝ)/3 - ε)) :
    let μ := P.map W
    ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      axisFluctuation μ id f σ n ≤ n ^ ((1 : ℝ)/3 - ε) := by
  intro μ hh
  have hμ : IsWhiteNoise id μ := Bridge.isWhiteNoise_id_map hW
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨ε,hε,N,hN,hu⟩ := hh
  apply hfail
  refine ⟨ε,hε,N,hN,?_⟩
  intro n hn e he
  rw [(passage_identDistrib hW hμ hf hσ 0 (n • e)).variance_eq,
    sqrt_variance_eq_axisFluctuation (by decide : 1 ≤ 2) hμ hrad hf hσ ⟨a,b,ha,hb⟩
      ((zero_le_one.trans hN).trans hn) he]
  exact hu n hn

theorem subcritical_crossing (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      axisFluctuation μ id f σ n ≤ n ^ ((1 : ℝ)/3 - ε))
    (hu : 0 < u) (hχ : χ < 1/3) (hA : 0 < A) :
    ∃ t, 1 ≤ t ∧ 2 ≤ braidMoment μ (axialError f (fun z => σ z / u) t) (A * t^χ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  by_contra! h
  obtain ⟨N,hN,ht⟩ := exists_power_threshold μ (α := 1/3)
    (sub_pos.mpr hχ) (mul_pos hu hA)
  apply hfail
  refine ⟨(1/3-χ)/2,half_pos (sub_pos.mpr hχ),N,hN,?_⟩
  intro t hNt
  have h₁ := hN.trans hNt
  have ht' := zero_lt_one.trans_le h₁
  refine ht t hNt _ (configuration_passage_measurable hf hσ ha hb 0 (t • e₁)).aemeasurable
    (u*t) ?_
  have hw := (scaled_moment_iff hμ hf hσ ha hb hu ht'.le
    (by positivity : 0 < A*t^χ)).mp (h t h₁).le
  rw [mul_assoc,sub_sub_cancel]
  exact hw

end FPP3
