module

public import FPP3.Prism.DisplacementGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing geometric exposure weights through sums and expectations
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {D : ℕ → ℝ} {M : ℝ}

theorem weightedExposure_nonneg (hD : ∀ l, 0 ≤ D l) :
    0 ≤ weightedExposure D :=
  add_nonneg (hD 0) (tsum_nonneg (fun _ => mul_nonneg (by positivity) (hD _)))

theorem weightedExposure_tail (hD : ∀ l, 0 ≤ D l ∧ D l ≤ M) :
    (∑' l, ((15/16:ℝ)^l)*D (l+1)) ≤ 16*M := by
  refine Real.tsum_le_of_sum_range_le
    (fun l => mul_nonneg (by positivity) (hD _).1) (fun N => ?_)
  refine (Finset.sum_le_sum (s := Finset.range N) fun l _ =>
    mul_le_mul_of_nonneg_left (hD (l+1)).2 (show 0 ≤ ((15/16:ℝ)^l) by positivity)).trans ?_
  rw [← Finset.sum_mul]
  exact mul_le_mul_of_nonneg_right (sum_fifteen_sixteenths N) ((hD 0).1.trans (hD 0).2)

theorem weightedExposure_le (hD : ∀ l, 0 ≤ D l ∧ D l ≤ M) :
    weightedExposure D ≤ 17*M := by
  unfold weightedExposure
  linarith only [(hD 0).2,weightedExposure_tail hD]

theorem weightedExposure_summable (hD : ∀ l, 0 ≤ D l ∧ D l ≤ M) :
    Summable (fun l => ((15/16:ℝ)^l)*D (l+1)) := by
  refine Summable.of_nonneg_of_le
    (fun l => mul_nonneg (by positivity) (hD _).1)
    (fun l => mul_le_mul_of_nonneg_left (hD _).2 (by positivity))
    ((summable_geometric_of_lt_one (show (0:ℝ) ≤ 15/16 by norm_num) (by norm_num)).mul_right M)

theorem weightedExposure_sum {χ : Type*} {D : χ → ℕ → ℝ}
    (V : Finset χ) (hD : ∀ v ∈ V, ∃ M, ∀ l, 0 ≤ D v l ∧ D v l ≤ M) :
    (∑ v ∈ V, weightedExposure (D v)) = weightedExposure (fun l => ∑ v ∈ V, D v l) := by
  have hh (v : χ) (hv : v ∈ V) :
      Summable (fun l => ((15/16:ℝ)^l)*D v (l+1)) := by
    obtain ⟨M,hm⟩ := hD v hv
    exact weightedExposure_summable hm
  simp only [weightedExposure,Finset.sum_add_distrib,Finset.mul_sum]
  rw [Summable.tsum_finsetSum hh]

variable {D : Ω → ℕ → ℝ}

theorem measurable_weightedExposure (hm : ∀ l, Measurable (fun x => D x l))
    (hD : ∀ x l, 0 ≤ D x l ∧ D x l ≤ M) :
    Measurable (fun x => weightedExposure (D x)) := by
  refine (hm 0).add ?_
  apply measurable_of_tendsto_metrizable (f := fun N x =>
    ∑ l ∈ Finset.range N, ((15/16:ℝ)^l)*D x (l+1))
  · exact fun _ => Finset.measurable_sum _ fun l _ => measurable_const.mul (hm (l+1))
  exact tendsto_pi_nhds.mpr fun x => (weightedExposure_summable (hD x)).hasSum.tendsto_sum_nat

theorem integrable_weightedExposure (hm : ∀ l, Measurable (fun x => D x l))
    (hD : ∀ x l, 0 ≤ D x l ∧ D x l ≤ M) :
    Integrable (fun x => weightedExposure (D x)) P := by
  refine Integrable.of_bound (measurable_weightedExposure hm hD).aestronglyMeasurable
    (17*M) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (weightedExposure_nonneg fun l => (hD x l).1)]
  exact weightedExposure_le (hD x)

end FPP3
