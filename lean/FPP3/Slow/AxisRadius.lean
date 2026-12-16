module

public import FPP3.Slow.MomentRadius
public import FPP3.Braids.ContinuumRecords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The axial radius and its variation with distance
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

noncomputable def axisRadius (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (t : ℝ) : ℝ :=
  momentRadius μ (axialError f σ t)

theorem axial_error_difference (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (s t : ℝ) (ω : WhiteNoiseConfig (Pt 2)) :
    axialError f σ t ω - axialError f σ s ω ≤ (b+1)*|t-s| := by
  let D := convolutionDensity f σ ω
  have hm : Measurable D := (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hd : ∀ x, D x ≤ b := fun _ => (hb _).2
  have hp := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he := passageTime_triangle hm hd 0 (s • e₁) (t • e₁)
  have hh := passageTime_le_mul_dist hd hp (s • e₁) (t • e₁)
  rw [dist_comm,dist_eq_norm,← sub_smul,norm_smul,norm_e₁,Real.norm_eq_abs,mul_one] at hh
  change passageTime D 0 (t • e₁) - t - (passageTime D 0 (s • e₁) - s) ≤ _
  linarith only [he,hh,neg_le_abs (t-s)]

variable [IsProbabilityMeasure μ]

theorem axisRadius_one (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : 0 ≤ t) : 1 ≤ axisRadius μ f σ t :=
  (momentRadius_min (P := μ) (measurable_axialError hf hσ ha hb t).aemeasurable
    (axialError_bound f ha hb ht)).1.1

theorem axisRadius_le_iff (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : 0 ≤ t) : axisRadius μ f σ t ≤ s ↔ 1 ≤ s ∧ braidMoment μ (axialError f σ t) s ≤ 2 :=
  momentRadius_le_iff (measurable_axialError hf hσ ha hb t).aemeasurable (axialError_bound f ha hb ht)

theorem axisRadius_active (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : 0 ≤ t) (h : 1 < axisRadius μ f σ t) :
    braidMoment μ (axialError f σ t) (axisRadius μ f σ t) = 2 :=
  momentRadius_active (measurable_axialError hf hσ ha hb t).aemeasurable
    (axialError_bound f ha hb ht) h

theorem axisRadius_move (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hs : 0 ≤ s) (ht : 0 ≤ t) :
    axisRadius μ f σ t - axisRadius μ f σ s ≤ ((b+1)/log 2)*|t-s| := by
  have hp := ha.trans_le ((hb 0).1.trans (hb 0).2)
  rw [div_mul_eq_mul_div,sub_le_iff_le_add',axisRadius,axisRadius]
  refine momentRadius_compare (measurable_axialError hf hσ ha hb s).aemeasurable
    (measurable_axialError hf hσ ha hb t).aemeasurable (axialError_bound f ha hb hs)
    (axialError_bound f ha hb ht) (by positivity) ?_
  intro ω
  have h₁ := axial_error_difference hf hσ ha hb s t ω
  have h₂ := axial_error_difference hf hσ ha hb t s ω
  rw [abs_sub_comm s t] at h₂
  exact sub_le_iff_le_add'.mp ((abs_sub_abs_le_abs_sub _ _).trans (abs_sub_le_iff.mpr ⟨h₁,h₂⟩))

theorem axisRadius_continuous (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) :
    ContinuousOn (axisRadius μ f σ) (Ici 1) := by
  have hp := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hl := Real.log_pos (by norm_num : (1:ℝ) < 2)
  let K : NNReal := ⟨(b+1)/log 2,by positivity⟩
  suffices LipschitzOnWith K (axisRadius μ f σ) (Ici 1) from this.continuousOn
  rw [lipschitzOnWith_iff_dist_le_mul]
  intro s hs t ht
  rw [Real.dist_eq,Real.dist_eq,abs_sub_le_iff]
  have hs' := zero_le_one.trans hs
  have ht' := zero_le_one.trans ht
  refine ⟨axisRadius_move hf hσ ha hb ht' hs',?_⟩
  rw [abs_sub_comm s t]
  exact axisRadius_move hf hσ ha hb hs' ht'

theorem axisFluctuation_le_radius (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (ht : 0 ≤ t) :
    axisFluctuation μ id f σ t ≤ √2 * axisRadius μ f σ t := by
  have hh := (axisRadius_le_iff hf hσ ha hb ht (μ := μ)).mp (le_refl _)
  have hp := zero_lt_one.trans_le hh.1
  exact sqrt_variance_le_of_exp_moment
    (configuration_passage_measurable hf hσ ha hb 0 (t • e₁)).aemeasurable hp
    (c := t) ((braidMoment_le_iff (measurable_axialError hf hσ ha hb t).aemeasurable
      (axialError_bound f ha hb ht) hp).mp hh.2)

end FPP3
