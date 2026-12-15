module

public import FPP3.Braids.ScaledMoment
public import IsotropicVariance.Infra.TimeConstant.Limit
public import IsotropicVariance.Providers.WhiteNoiseOnProbabilitySpace
public import IsotropicVariance.Paper.Proofs.Bridge.White
public import IsotropicVariance.Infra.Example.LocalDensity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A normalized medium and the initial square-root bound
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b C A χ u n s t L Q : ℝ}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps

theorem canonical_mean_rate (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hu : Tendsto (fun t : ℝ => t⁻¹ * (∫ ν, passageTime (convolutionDensity f σ ν) 0 (t • e₁) ∂μ)) atTop (𝓝 u)) :
    0 < u ∧ ∀ t : ℝ, 0 ≤ t → u*t ≤ (∫ ν, passageTime (convolutionDensity f σ ν) 0 (t • e₁) ∂μ) := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt 2)) := Infra.Instances.standardBorel_whiteNoiseConfig
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hρ := Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb
  let X := Bridge.whiteSetting μ hμ _ hρ
  have h : Tendsto (fun t : ℝ => X.mean t / t) atTop (𝓝 u) := by
    refine hu.congr fun t => ?_
    rw [div_eq_inv_mul]
    rfl
  rw [← Infra.TimeConstant.timeConstant_eq_of_tendsto X h]
  exact ⟨Infra.TimeConstant.timeConstant_pos X,fun t ht =>
    Infra.TimeConstant.timeConstant_mul_le_mean X ht⟩

theorem canonical_normalized_base (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) :
    ∃ u : ℝ, 0 < u ∧
      Tendsto (fun t : ℝ => t⁻¹ *
        (∫ ν, passageTime (convolutionDensity f (fun z => σ z / u) ν) 0 (t • e₁) ∂μ)) atTop (𝓝 1) ∧
      (∀ t : ℝ, 0 ≤ t → t ≤
        (∫ ν, passageTime (convolutionDensity f (fun z => σ z / u) ν) 0 (t • e₁) ∂μ)) ∧
      ∃ M : ℝ, 0 < M ∧ (∀ t, 1 ≤ t → ∀ ν,
        |axialError f (fun z => σ z / u) t ν| ≤ M*t) ∧
        ∀ t, 1 ≤ t → braidMoment μ (axialError f (fun z => σ z / u) t) (M * √t) ≤ 2 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  obtain ⟨u,ht,ε,hε,C,hC,hbase⟩ :=
    Providers.lintegral_exp_passageTime_le_on_measureSpace
      (m := 2) (by decide) hμ f hrad hf σ hσ a b ha hb
  obtain ⟨hu,hl⟩ := canonical_mean_rate hμ hrad hf hσ ha hb ht
  refine ⟨u,hu,?_,?_,max (b/u+1) (C/u),
    lt_of_lt_of_le (div_pos hC hu) (le_max_right _ _),?_,?_⟩
  · have hh := ht.div_const u
    rw [div_self hu.ne'] at hh
    refine hh.congr fun t => ?_
    simp_rw [passageTime_div_response f σ hu,integral_div]
    exact mul_div_assoc _ _ _
  · intro t h
    simp_rw [passageTime_div_response f σ hu,integral_div]
    rw [le_div_iff₀ hu,mul_comm]
    exact hl _ h
  · intro t h ν
    have hh := (zero_le_one.trans h)
    exact (axialError_bound f (div_pos ha hu) (response_bounds_div hb hu) hh ν).trans
      (mul_le_mul_of_nonneg_right (le_max_left _ _) hh)
  · intro t h
    have hp := zero_lt_one.trans_le h
    have hm := measurable_axialError hf (hσ.div_const u) (div_pos ha hu)
      (response_bounds_div hb hu) t
    refine (braidMoment_mono hm.aemeasurable
      (axialError_bound f (div_pos ha hu) (response_bounds_div hb hu) hp.le)
      (by positivity : 0 < C/u * √t)
      (mul_le_mul_of_nonneg_right (le_max_right _ _) (sqrt_nonneg _))).trans ?_
    exact scaled_base_moment hμ hf hσ ha hb hu hε hC (fun x hx => (hbase x hx).2) _ h

end FPP3
