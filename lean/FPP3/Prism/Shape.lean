module

public import FPP3.Prism.AlignmentScale
public import FPP3.Isotropy
public import IsotropicVariance.Paper.Proofs.Classical.Final
public import IsotropicVariance.Statements.Cited.IsOsMeasureGeLe
import IsotropicVariance.Paper.Proofs.Bridge.White
import Mathlib.Tactic.Linarith

/-!
# A high-probability direction estimate in the convolution model

The normalized metric estimate of FPPVariance is used on one deterministic
ball. A measurable exceptional set works simultaneously for every near
minimizer and every subarc above the indicated length.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs
open IsotropicVariance.Infra.TimeConstant Real
open scoped Distributions ENNReal

namespace FPP3

variable {m : ℕ} {a b α : ℝ}

theorem setting_alignment (hm : 1 ≤ m) (X : Setting m)
    (ha : 0 < a) (hb : 0 < b) (hab : ∀ ω z, a ≤ X.ρ ω z ∧ X.ρ ω z ≤ b) (hα : 0 < α) :
    ∃ C : ℝ, 0 < C ∧ ∀ {n t : ℝ}, 1 ≤ n → 0 < t →
    ∃ E : Set X.Ω, MeasurableSet E ∧ X.P.real E ≤ 2 * exp (-(t ^ 2)) ∧
      ∀ ω ∉ E, ∀ {ε : ℝ}, 0 ≤ ε → ε ≤ min 1 (timeConstant X) →
      ∀ γ : RectifiableCurve (Pt m), γ.toFun 0 = 0 → γ.toFun 1 = n • e₁ →
        NearCurve (X.ρ ω) ε γ → Aligned γ (C * (log (2 + n) * t) ^ 2) (a / (4 * b)) α := by
  obtain ⟨K, hK, hball⟩ := Straight.exists_containing_ball (normalized X)
  obtain ⟨A, B, hA, hB, hmetric⟩ := Straight.exists_metric_scale
    Classical.classicalBoundsStatement_holds hm (normalized X) (normalized_isNormalized X) hK
  obtain ⟨L, hL, hdir⟩ := aligned_of_metric X ha hb hab hα hA
  refine ⟨L * B ^ 2, by positivity, ?_⟩
  intro n t hn ht
  obtain ⟨W, hW, _, hos, hh⟩ := hmetric n hn
  let F : Set X.Ω := {ω | B * log (2 + n) * t ≤ W ω}
  have hlog : 0 < log (2 + n) := log_pos (by linarith)
  have htail := Cited.IsOs.measure_ge_le two_pos (mul_pos hB hlog) hos t ht.le
  rw [Real.rpow_two] at htail
  refine ⟨toMeasurable X.P F, measurableSet_toMeasurable _ _, ?_, ?_⟩
  · rw [measureReal_def, measure_toMeasurable]
    exact ENNReal.toReal_le_of_le_ofReal (by positivity) htail
  intro ω hω ε hε he γ h0 h1 hγ
  have hw : W ω ≤ B * log (2 + n) * t :=
    le_of_not_ge fun h => hω (subset_toMeasurable X.P F h)
  refine aligned_mono
    (hdir hn (hW ω) ω (hball n hn ω) (hh ω) hε he γ h0 h1 hγ) ?_
  calc
    _ ≤ L * (B * log (2 + n) * t) ^ 2 :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (zero_le_one.trans (hW ω)) hw _) hL.le
    _ = _ := by ring

/-- All conclusions are on the original canonical white-noise space,
for the original unscaled density. -/
theorem convolution_alignment {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hc : Continuous σ) (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hα : 0 < α) :
    ∃ C ε₀ : ℝ, 0 < C ∧ 0 < ε₀ ∧ ε₀ ≤ 1 ∧ ∀ {n t : ℝ}, 1 ≤ n → 0 < t →
    ∃ E : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet E ∧ μ.real E ≤ 2 * exp (-(t ^ 2)) ∧
      ∀ ν ∉ E, ∀ {ε : ℝ}, 0 ≤ ε → ε ≤ ε₀ →
      ∀ γ : RectifiableCurve (Pt 2), γ.toFun 0 = 0 → γ.toFun 1 = n • e₁ →
        NearCurve (convolutionDensity f σ ν) ε γ →
          Aligned γ (C * (log (2 + n) * t) ^ 2) (a / (4 * b)) α := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hρ := Infra.Example.isLocalDensity_convolutionDensity f hrad hs σ hc a b ha hb
  let X := Bridge.whiteSetting μ hμ _ hρ
  have hb' : 0 < b := ha.trans_le ((hb 0).1.trans (hb 0).2)
  obtain ⟨C, hC, h⟩ := setting_alignment (by norm_num : 1 ≤ 2) X ha hb' (fun _ _ => hb _) hα
  exact ⟨C, min 1 (timeConstant X), hC, lt_min zero_lt_one (timeConstant_pos X), min_le_left _ _, h⟩

end FPP3
