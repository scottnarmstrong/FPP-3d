module

public import FPP3.Prism.JointProjection
public import FPP3.Prism.RefreshShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Displacement from redrawing one strip

The auxiliary vector is the one used to construct the initial
observation. The last vector supplies the missing independent part.
The record has no role in this draw.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Real Set

namespace FPP3

variable {ι : Type*} {S : Finset ι} {p L : ℝ} {X Z Y : ι → ℝ}

noncomputable def stripRedraw (S : Finset ι) (p : ℝ) (X Z Y : ι → ℝ) : ι → ℝ :=
  (S : Set ι).indicator (refreshVector (fun _ => √(1-p)) (fun _ => √p) X Z Y)

noncomputable def stripDrift (S : Finset ι) (p : ℝ) (X : ι → ℝ) : ι → ℝ :=
  (S : Set ι).indicator (fun i => -p * X i)

theorem stripRedraw_off {i : ι} (hi : i ∉ S) (p : ℝ) (X Z Y : ι → ℝ) :
    stripRedraw S p X Z Y i = 0 := indicator_of_notMem hi _

theorem stripDrift_off {i : ι} (hi : i ∉ S) (p : ℝ) (X : ι → ℝ) :
    stripDrift S p X i = 0 := indicator_of_notMem hi _

theorem stripDrift_bound (S : Finset ι) (hp : 0 ≤ p) (hX : ∀ i, |X i| ≤ L) (i : ι) :
    |stripDrift S p X i| ≤ p * L := by
  by_cases hi : i ∈ S
  · rw [stripDrift,indicator_of_mem hi,abs_mul,abs_neg,abs_of_nonneg hp]
    exact mul_le_mul_of_nonneg_left (hX i) hp
  rw [stripDrift_off hi,abs_zero]
  exact mul_nonneg hp ((abs_nonneg _).trans (hX i))

theorem stripRedraw_bound (S : Finset ι) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hX : ∀ i, |X i| ≤ L) (hZ : ∀ i, |Z i| ≤ L) (hY : ∀ i, |Y i| ≤ L) (i : ι) :
    |stripRedraw S p X Z Y i| ≤ 3 * √p * L := by
  by_cases hi : i ∈ S
  · rw [stripRedraw,indicator_of_mem hi]
    have h : ∀ _ : ι, (√(1-p)) ^ 2 + (√p) ^ 2 = 1 :=
      fun _ => by rw [sq_sqrt (sub_nonneg.mpr hp'),sq_sqrt hp,sub_add_cancel]
    simpa only [abs_of_nonneg (sqrt_nonneg p)] using
      refreshVector_bound (a := fun _ => √(1-p)) (b := fun _ => √p) h hX hZ hY i
  rw [stripRedraw_off hi,abs_zero]
  exact mul_nonneg (by positivity) ((abs_nonneg _).trans (hX i))

variable [Fintype ι]

theorem stripRedraw_pair (S : Finset ι) (hp : 0 ≤ p) (X Z Y g : ι → ℝ) :
    (∑ i, stripRedraw S p X Z Y i * g i) =
      (∑ i, stripDrift S p X i * g i) + √(1-p) * √p * (∑ i ∈ S, Z i * g i) +
        √p * (∑ i ∈ S, Y i * g i) := by
  have he : ∑ i ∈ S, stripRedraw S p X Z Y i * g i =
      ∑ i, stripRedraw S p X Z Y i * g i :=
    Finset.sum_subset (Finset.subset_univ S) fun i _ hi => by rw [stripRedraw_off hi,zero_mul]
  have hd : ∑ i ∈ S, stripDrift S p X i * g i = ∑ i, stripDrift S p X i * g i :=
    Finset.sum_subset (Finset.subset_univ S) fun i _ hi => by rw [stripDrift_off hi,zero_mul]
  rw [← he,← hd,Finset.mul_sum,Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [stripRedraw,stripDrift,indicator_of_mem hi,indicator_of_mem hi,refreshVector,sq_sqrt hp]
  ring

theorem stripRedraw_gain {g : ι → ℝ} {a : ℝ} (hp : 0 ≤ p)
    (hZ : Z ∈ projectionEvent S g a) (hY : Y ∈ projectionEvent S g a) (X : ι → ℝ) :
    (∑ i, stripRedraw S p X Z Y i * g i) ≤
      (∑ i, stripDrift S p X i * g i) - √(p * a) := by
  rw [stripRedraw_pair S hp,sqrt_mul hp]
  have hu : ∑ i ∈ S, Z i * g i ≤ 0 := le_trans hZ (neg_nonpos.mpr (sqrt_nonneg _))
  have hv : ∑ i ∈ S, Y i * g i ≤ -√a := hY
  have hh := mul_le_mul_of_nonneg_left hv (sqrt_nonneg p)
  have he := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ √(1-p) * √p by positivity) hu
  linarith only [hh,he]

end FPP3
