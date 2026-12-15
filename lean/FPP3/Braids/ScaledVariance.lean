module

public import FPP3.Braids.LongVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Variance ratios on nested rational intervals
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}

theorem stretch_variance (ν : ProbabilityMeasure RationalField) (hu : 0 < u)
    (W Q : ℝ) (i : RationalStep) :
    variance (rationalOrigin (stretchStep (inv_pos.mpr hu) i))
      (stretchLaw ν hu W Q : Measure RationalField) =
        variance (rationalOrigin i) (ν : Measure RationalField) / Q^2 := by
  rw [← (stretch_preserving ν hu W Q).variance_fun_comp
    (rationalOrigin_continuous _).measurable.aemeasurable]
  simp only [stretch_origin,stretchStep_inverse,div_eq_mul_inv,variance_mul_const,inv_pow]

theorem scaled_variance_upper (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ (u : ℚ) (i : RationalStep), 0 < u → (u:ℝ) ≤ stepSize i → (u:ℝ) ≤ 1 →
        variance (rationalOrigin i) (ν : Measure RationalField) ≤
          C*((stepSize i / u)^β * gaugeEnvelope ν ρ u)^2 := by
  obtain ⟨C,hC,hh⟩ := long_variance hρ (by linarith) hβ
  refine ⟨C,hC,?_⟩
  intro ν hν u i hu hui hu'
  have hs : 0 < (u:ℝ) := by exact_mod_cast hu
  have he := scaled_model hν hr hu hu'
  have ht : stepSize (stretchStep (inv_pos.mpr hu) i) = stepSize i / u := by
    rw [stretchStep_size,Rat.cast_inv,div_eq_inv_mul]
  have hg := hh _ he _ ((one_le_div hs).mpr hui |>.trans_eq ht.symm)
  rw [stretch_variance,ht] at hg
  rw [mul_pow,← mul_assoc]
  exact (div_le_iff₀ (sq_pos_of_pos (gaugeEnvelope_pos hν hr hs hu'))).mp hg

theorem near_record_rational_ratio (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ (u : ℚ) (i : RationalStep), 0 < u → (u:ℝ) ≤ stepSize i → NearRecord ν ρ i →
        gaugeEnvelope ν ρ (stepSize i) ≤ C*((stepSize i / u)^β * gaugeEnvelope ν ρ u) := by
  obtain ⟨K,hK,hl⟩ := near_record_variance_lower hρ hr
  obtain ⟨D,hD,hu⟩ := scaled_variance_upper hρ hr hβ
  refine ⟨√(D/K),by positivity,?_⟩
  intro ν hν u i hs hsi hi
  have he := (hl _ hν i hi).trans (hu _ hν u i hs hsi (hsi.trans hi.1))
  have hg := gaugeEnvelope_pos hν hr (by exact_mod_cast hs : 0 < (u:ℝ)) (hsi.trans hi.1)
  have ht := stepSize_pos i
  have hs' : 0 < (u:ℝ) := by exact_mod_cast hs
  refine le_of_sq_le_sq ?_ (by positivity)
  rw [mul_pow,Real.sq_sqrt (by positivity : 0 ≤ D/K),div_mul_eq_mul_div,le_div_iff₀ hK]
  exact (mul_comm _ _).trans_le he

end FPP3
