module

public import FPP3.Slow.AxisPeaks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An inexpensive continuation to a comparable distance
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

noncomputable def fillingAllowance (b D α : ℝ) : ℝ :=
  max (b+1) (D^α * log 4)

theorem radius_half_mass [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (ht : 0 ≤ t) (hs : axisRadius μ f σ t * log 4 ≤ s) :
    1/2 ≤ μ.real {ω | passageTime (convolutionDensity f σ ω) 0 (t • e₁) ≤ t + s} := by
  let Q := axisRadius μ f σ t
  have hh := (axisRadius_le_iff hf hσ ha hb ht (μ := μ)).mp (le_refl _)
  have hp : 0 < Q := zero_lt_one.trans_le hh.1
  have hm := measurable_axialError hf hσ ha hb t
  have hO := (radius_moment_os hm.aemeasurable (axialError_bound f ha hb ht) hp).mp hh.2
  have he := measure_ge_le_of_isOs hO zero_lt_one hp
    (Real.log_pos (by norm_num : (1:ℝ) < 4)).le
  have hm' := measurableSet_le (configuration_passage_measurable hf hσ ha hb 0 (t • e₁))
    (measurable_const (a := t+s))
  have hk : μ.real {ω | Q * log 4 ≤ |axialError f σ t ω|} ≤ 1/2 := by
    rw [Real.rpow_one,Real.exp_neg,Real.exp_log (by norm_num : (0:ℝ) < 4)] at he
    refine (ENNReal.toReal_mono ENNReal.ofReal_ne_top he).trans ?_
    rw [ENNReal.toReal_ofReal (by norm_num : (0:ℝ) ≤ 2*4⁻¹)]
    norm_num
  have h : μ.real {ω | passageTime (convolutionDensity f σ ω) 0 (t • e₁) ≤ t + s}ᶜ ≤ 1/2 := by
    refine (measureReal_mono ?_).trans hk
    intro ω hω
    have hu : t+s < passageTime (convolutionDensity f σ ω) 0 (t • e₁) := lt_of_not_ge hω
    exact hs.trans ((le_of_lt (by linarith only [hu] :
      s < passageTime (convolutionDensity f σ ω) 0 (t • e₁) - t)).trans (le_abs_self _))
  rw [measureReal_compl hm',probReal_univ] at h
  linarith only [h]

theorem filling_radius [IsProbabilityMeasure μ] (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hα : 0 ≤ α) (hD : 1 ≤ D) (hu : 1 ≤ u) (ht : 1 ≤ t) (htu : t ≤ D*u)
    (hh : powerRatio (axisRadius μ f σ) α t ≤ powerRatio (axisRadius μ f σ) α u) :
    axisRadius μ f σ t * log 4 ≤ fillingAllowance b D α * axisRadius μ f σ u := by
  let Q := axisRadius μ f σ u
  have hu' := zero_lt_one.trans_le hu
  have hp : 0 < Q := zero_lt_one.trans_le (axisRadius_one hf hσ ha hb (zero_le_one.trans hu))
  have hs : axisRadius μ f σ t ≤ D^α * Q := by
    refine ((div_le_iff₀ (Real.rpow_pos_of_pos (zero_lt_one.trans_le ht) α)).mp hh).trans ?_
    have hw := Real.rpow_le_rpow (zero_le_one.trans ht) htu hα
    rw [Real.mul_rpow (zero_le_one.trans hD) hu'.le] at hw
    refine (mul_le_mul_of_nonneg_left hw
      (powerRatio_pos (axisRadius_one hf hσ ha hb hu'.le) hu α).le).trans_eq ?_
    rw [mul_left_comm,powerRatio_mul _ _ hu']
  have hl := Real.log_pos (by norm_num : (1:ℝ) < 4)
  refine (mul_le_mul_of_nonneg_right hs hl.le).trans ?_
  rw [mul_right_comm]
  exact mul_le_mul_of_nonneg_right (le_max_right _ _) hp.le

theorem filling_half_mass (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hα : 0 ≤ α) (hD : 1 ≤ D) (hu : 1 ≤ u) (hun : u ≤ n) (hn : n < D*u)
    (hh : ∀ t ∈ Icc 1 n, powerRatio (axisRadius μ f σ) α t ≤ powerRatio (axisRadius μ f σ) α u) :
    1/2 ≤ μ.real {ω | passageTime (convolutionDensity f σ ω) (u • e₁) (n • e₁)
       ≤ (n-u) + fillingAllowance b D α * axisRadius μ f σ u} := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hu' := zero_le_one.trans hu
  have ht := sub_nonneg.mpr hun
  have hd : dist (u • (e₁ : Pt 2)) (n • e₁) = n-u := by
    rw [dist_comm,dist_eq_norm,← sub_smul,norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_nonneg ht,mul_one]
  have hi := identDistrib_passage_axis (by decide : 1 ≤ 2) hμ hrad hf hσ ⟨a,b,ha,hb⟩
    (u • e₁) (n • e₁)
  rw [hd] at hi
  have he := hi.measure_mem_eq
    (measurableSet_Iic (a := n-u + fillingAllowance b D α * axisRadius μ f σ u))
  refine le_trans ?_ (congrArg ENNReal.toReal he).symm.le
  rcases le_total 1 (n-u) with h | h
  · have h' := sub_le_self n hu'
    exact radius_half_mass hf hσ ha hb ht
      (filling_radius hf hσ ha hb hα hD hu h (h'.trans hn.le) (hh _ ⟨h,h'⟩))
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hp := axisRadius_one (μ := μ) hf hσ ha hb hu'
  refine le_trans (by norm_num : (1:ℝ)/2 ≤ 1) ?_
  rw [← probReal_univ (μ := μ)]
  refine measureReal_mono ?_
  intro ω _
  have hx := (le_abs_self _).trans (axialError_bound f ha hb ht ω)
  have hs := mul_le_mul (show b+1 ≤ fillingAllowance b D α from le_max_left _ _)
    (h.trans hp) ht ((show 0 ≤ b+1 by positivity).trans (le_max_left _ _))
  exact sub_le_iff_le_add'.mp (hx.trans hs)

end FPP3
