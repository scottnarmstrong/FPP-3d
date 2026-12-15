module

public import FPP3.Braids.SubrecordUnits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A short fast crossing in each near-record law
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
variable {η : ℝ} {i₀ : RationalStep}

theorem subrecord_crossing (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ B c p D γ : ℝ, 0 < B ∧ 0 < c ∧ 0 < p ∧ 0 < D ∧ 0 < γ ∧
      ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
      ∀ i, NearRecord ν ρ i → ∀ v : ℝ, 0 < v → v ≤ 1 → v*B^2 ≤ 1 →
      ∃ a : ℚ, 0 < a ∧ v^γ/D ≤ (a:ℝ) ∧ (a:ℝ) ≤ v ∧
        p ≤ (scaleLaw ν ρ i : Measure RationalField).real
          (ballCrossing 0 a 1 (-c*(a:ℝ)^β)) := by
  let η := ρ/2
  have hη : 0 < η := half_pos hρ
  have he : η < ρ := half_lt_self hρ
  have hη' := he.le.trans hr
  have hβ' : 0 < β-η := by linarith
  have hr' : 0 < ρ-η := sub_pos.mpr he
  obtain ⟨K,p,B,hK,hp,hB,hh⟩ := record_crossing hη (by linarith)
  obtain ⟨C,hC,hc⟩ := gauge_ratio_power hη hη' hβ
  have hC' := zero_lt_one.trans_le hC
  refine ⟨B,K/(2*C),p,(4*C)^(ρ-η)⁻¹,(β-η)*(ρ-η)⁻¹,
    hB,by positivity,hp,by positivity,by positivity,?_⟩
  intro ν hν i hi v hv hv' hvB
  have ht := stepSize_pos i
  obtain ⟨j,hj,hj',hu⟩ := subrecord_duration hν hr he (hc ν hν) hC hi hv hv'
  have ht' := hj'.trans (mul_le_of_le_one_left ht.le hv')
  have hd : (stepRatio i j : ℝ) ≤ v := by
    rw [stepRatio_real]
    exact (div_le_iff₀ ht).mpr hj'
  refine ⟨stepRatio i j,stepRatio_pos i j,?_,hd,?_⟩
  · rw [stepRatio_real]
    rw [Real.div_rpow (by positivity) (by positivity),← Real.rpow_mul hv.le] at hu
    exact hu
  have hk := hh _ (near_record_model hν hη' hj)
  rw [← scaleLaw_comp hν hr hη' hi.1 hj.1] at hk
  have hf : 0 < (stepRatio i j : ℝ) := by exact_mod_cast stepRatio_pos i j
  have hg := gaugeChange_pos hν hr hη' hi.1 hj.1
  exact hk.trans (stretch_crossing_prob (scale_model_step hν hr hi.1) (stepRatio_pos i j)
    (Real.sqrt_pos.mpr (mul_pos hf hg)) hg (Real.sq_sqrt (mul_pos hf hg).le)
    (subrecord_width hν hρ hr he.le hi.1 ht' hd hB hvB)
    (subrecord_cost hν hr he.le hC (hc ν hν) hi ht' hK))

end FPP3
