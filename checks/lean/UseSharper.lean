module

public import FPP3.Growth.CommonAxis
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Reading off the sharper single-distance bound

This client applies the two-distance estimate in CommonAxis. Use a fixed
reference length and divide the common improvement in the exponents by
two to absorb the two prefactors.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Filter Real
open scoped Distributions

namespace Example3D

theorem absorb_sharper {M R c δ : ℝ} (hM : 0 < M) (hR : 0 < R) (hc : 0 < c)
    (hδ : 0 < δ) (α β : ℝ) :
    ∀ᶠ n : ℝ in atTop, n^(α-δ) ≤ c*(n/M)^α*R ∧ c⁻¹*(n/M)^β*R ≤ n^(β+δ) := by
  have ht := tendsto_rpow_atTop hδ
  filter_upwards [eventually_gt_atTop (0:ℝ),
    ht.eventually (eventually_ge_atTop (M^α/(c*R))),
    ht.eventually (eventually_ge_atTop (c⁻¹*R/M^β))] with n hn hl hu
  rw [rpow_sub hn,div_rpow hn.le hM.le,div_rpow hn.le hM.le,rpow_add hn]
  constructor
  · refine (div_le_div_of_nonneg_left (by positivity) (by positivity) hl).trans_eq ?_
    field_simp
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left hu (rpow_pos_of_pos hn β).le)
  ring

theorem sharper_absolute_power : ∃ δ : ℝ, 0 < δ ∧
    ∀ {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {W : Ω → WhiteNoiseConfig (Pt 2)}, IsWhiteNoise W P →
    ∀ f : 𝓓((⊤ : Opens (Pt 2)), ℝ), (∀ x, 0 ≤ f x) →
    (∀ x y, ‖x‖ = ‖y‖ → f x = f y) →
    tsupport ⇑f ⊆ Metric.closedBall 0 1 → 0 < (∫ x, f x) →
    ∀ σ : ℝ → ℝ, ContDiff ℝ 2 σ →
    (∃ m M : ℝ, 0 < m ∧ ∀ z, m ≤ σ z ∧ σ z ≤ M) →
    (∃ B : ℝ, ∀ z, |deriv σ z| ≤ B ∧ |deriv (deriv σ) z| ≤ B) →
    ((∀ z, 0 < deriv σ z) ∨ (∀ z, deriv σ z < 0)) →
    ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n → ∀ e : Pt 2, ‖e‖ = 1 →
      let T := fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (n • e)
      n ^ ((25:ℝ) / 549 + δ) ≤ √(variance T P) ∧
      √(variance T P) ≤ n ^ ((1:ℝ) / 3 - δ) := by
  obtain ⟨ε,c,hε,hc,h⟩ := FPP3.sharper_growth
  refine ⟨ε/2,half_pos hε,?_⟩
  intro Ω _ P _ W hW f hpos hrad hf hI σ hσ hb hD hsign
  obtain ⟨M,hM,hw⟩ := h hW f hpos hrad hf hI σ hσ hb hD hsign
  let e₀ : Pt 2 := WithLp.toLp 2 (1,0)
  have he₀ : ‖e₀‖ = 1 := by simp only [e₀, WithLp.norm_toLp_fst,norm_one]
  let R := √(variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 (M • e₀)) P)
  have hR : 0 < R := (hw M le_rfl M le_rfl e₀ he₀ e₀ he₀).1
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    (absorb_sharper (zero_lt_one.trans_le hM) hR hc (half_pos hε) (25/549+ε) (1/3-ε))
  refine ⟨max M N,hM.trans (le_max_left _ _),?_⟩
  intro n hn e he T
  have hh := hN n ((le_max_right _ _).trans hn)
  rw [show (25:ℝ)/549+ε-ε/2 = 25/549+ε/2 by ring,
      show (1:ℝ)/3-ε+ε/2 = 1/3-ε/2 by ring] at hh
  have he' := (hw M le_rfl n ((le_max_left _ _).trans hn) e₀ he₀ e he).2
  exact ⟨hh.1.trans ((le_div_iff₀ hR).mp he'.1),
    ((div_le_iff₀ hR).mp he'.2).trans hh.2⟩

end Example3D
