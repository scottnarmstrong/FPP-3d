module

public import FPP3.Scaling.RealProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Passing to the exponential norm without a cutoff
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

theorem real_axis_radius (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 ν)) (ht : 0 < t) :
    c₀ * fieldRadius ν ht ≤ fieldFluctuation ν ht ∧
    fieldFluctuation ν ht ≤ √2 * fieldRadius ν ht := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let S := {r : ℝ | 0 < r ∧ ExpControl (ν : Measure RealField) (realOrigin ht) r}
  let A := axisFluctuation μ id f σ
  have hp : 0 ≤ fieldFluctuation ν ht := Real.sqrt_nonneg _
  have hx (r) (hr : fieldFluctuation ν ht / c₀ < r) : r ∈ S := by
    have hr' := (div_nonneg hp hc₀.le).trans_lt hr
    refine ⟨hr',expControl_limit
      (fun j => realFluctuationField_measurable hf hσ ha hb (L j))
      hν (realOrigin_continuous ht) ?_⟩
    have he := (real_axis_profile hμ hf hσ ha hb hT hc hc₀ h hQ hL hν ht).1
    filter_upwards [hL.eventually (eventually_ge_atTop T),
      (hL.const_mul_atTop ht).eventually (eventually_ge_atTop T),
      he.eventually (ge_mem_nhds ((div_lt_iff₀ hc₀).mp hr))] with j hj ht' hratio
    have ha' := h.positive hj
    refine realOrigin_exp hf hσ ha hb ht (zero_lt_one.trans_le (hT.trans hj)) ha' hr' ?_
    apply (mul_le_mul_iff_right₀ hc₀).mp
    refine (hQ _ ht').trans ?_
    refine ((div_le_iff₀ ha').mp hratio).trans_eq ?_
    ring
  have hne : S.Nonempty := ⟨_,hx _ (lt_add_one _)⟩
  have hbd : BddBelow S := ⟨0,fun _ h => h.1.le⟩
  constructor
  · rw [mul_comm,← le_div_iff₀ hc₀]
    by_contra! hbad
    obtain ⟨r,hr,hr'⟩ := exists_between hbad
    exact hr'.not_ge (csInf_le hbd (hx r hr))
  · have h₂ : (0:ℝ) < √2 := by positivity
    rw [mul_comm,← div_le_iff₀ h₂]
    refine le_csInf hne ?_
    intro r hr
    rw [div_le_iff₀ h₂,mul_comm]
    refine sqrt_variance_le_of_exp_moment (realOrigin_continuous ht).measurable.aemeasurable
      (c := 0) hr.1 ?_
    simp only [sub_zero]
    exact hr.2

theorem real_axis_bias (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀)
    (h : AxisPowers (axisFluctuation μ id f σ) T c α β)
    (hQ : ∀ t, T ≤ t → c₀ * axisRadius μ f σ t ≤ axisFluctuation μ id f σ t)
    (hL : Tendsto L atTop atTop)
    (hν : Tendsto (fun j => realFluctuationLaw hμ hf hσ ha hb (L j)) atTop (𝓝 ν))
    (hc₁ : 0 < c₁)
    (hcomp : ∀ t, T ≤ t →
      let Q := axisRadius μ f σ t
      let F := axisFluctuation μ id f σ t
      let m := axisBias μ f σ t
      F ≤ √2 * Q ∧ c₁ * Q ≤ m ∧ m ≤ 2 * Q)
    (ht : 0 < t) :
    c₁ * fieldFluctuation ν ht ≤ √2 * fieldBias ν ht ∧
      c₀ * fieldBias ν ht ≤ 2 * fieldFluctuation ν ht := by
  let A := axisFluctuation μ id f σ
  let m := axisBias μ f σ
  have he : ∀ᶠ j in atTop,
      c₁ * (A (t*L j) / A (L j)) ≤ √2 * (m (t*L j) / A (L j)) ∧
      c₀ * (m (t*L j) / A (L j)) ≤ 2 * (A (t*L j) / A (L j)) := by
    filter_upwards [hL.eventually (eventually_ge_atTop T),
      (hL.const_mul_atTop ht).eventually (eventually_ge_atTop T)] with j hj hm
    obtain ⟨h₂,h₃,h₄⟩ := hcomp _ hm
    rw [← mul_div_assoc,← mul_div_assoc,← mul_div_assoc,← mul_div_assoc]
    constructor
    · refine div_le_div_of_nonneg_right ?_ (h.positive hj).le
      refine (mul_le_mul_of_nonneg_left h₂ hc₁.le).trans ?_
      rw [mul_left_comm]
      exact mul_le_mul_of_nonneg_left h₃ (Real.sqrt_nonneg _)
    · refine div_le_div_of_nonneg_right ?_ (h.positive hj).le
      refine (mul_le_mul_of_nonneg_left h₄ hc₀.le).trans ?_
      rw [mul_left_comm]
      exact mul_le_mul_of_nonneg_left (hQ _ hm) (by norm_num)
  obtain ⟨hA,hm⟩ := real_axis_profile hμ hf hσ ha hb hT hc hc₀ h hQ hL hν ht
  exact ⟨le_of_tendsto_of_tendsto (hA.const_mul _) (hm.const_mul _)
    (he.mono fun _ h => h.1),le_of_tendsto_of_tendsto
    (hm.const_mul _) (hA.const_mul _) (he.mono fun _ h => h.2)⟩

end FPP3
