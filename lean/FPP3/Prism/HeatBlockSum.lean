module

public import FPP3.Prism.HeatSum
public import FPP3.Prism.MeanPartition
public import FPP3.Prism.ScalarBlockDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the heat energy profile over physical age levels
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t b r n R L u : ℝ} {m j k v : ℕ}
    {J : Finset ι} {Λ : Finset ℕ} {S : Set ι} {F : (ι → ℝ) → ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}
variable [IsFiniteMeasure P] {M : ℝ} {α : Type*} {I : Finset α}
    {Y : α → Ω → (ι → ℝ) → ℝ} {τ ρ β : α → ℝ}
    {B : α → Set ι} {A : α → Finset ι}

omit [IsFiniteMeasure P] in
theorem heatMoment_band (hM : 0 ≤ M)
    (hu : ∀ h, 0 < h → ∀ m ≤ youngLevel n,
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ M * (((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h))) (h : ℕ) (hh : 0 < h) (l : ℕ) :
    (∑ m ∈ Finset.Ico l (youngLevel n+1), ∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤
      (1073741824 * M) * (8/11:ℝ)^l * (16/11:ℝ)^h := by
  let D := M * 268435456 * (16/11:ℝ)^h
  have hd : 0 ≤ D := by unfold D; positivity
  have he (m : ℕ) (hm : m ∈ Finset.Ico l (youngLevel n+1)) :
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ D * (8/11:ℝ)^m := by
    refine (hu h hh m (Nat.lt_succ_iff.mp (Finset.mem_Ico.mp hm).2)).trans ?_
    exact (mul_le_mul_of_nonneg_left (heat_profile_coeff m h) hM).trans_eq (by unfold D; ring)
  refine (Finset.sum_le_sum he).trans ?_
  rw [← Finset.mul_sum]
  exact (mul_le_mul_of_nonneg_left (heat_geometry_Ico _ _) hd).trans_eq (by unfold D; ring)

theorem heatMoment_total (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hd : ∀ i ∈ I, ∀ w, DependsOn (Y i w) (↑(ageStrip C (τ i) (-10) (β i)) : Set ι))
    (hr : ∀ i ∈ I, 0 ≤ ρ i) (hb : ∀ i ∈ I, ρ i ≤ β i)
    (hM : 0 ≤ M)
    (hu : ∀ h, 0 < h → ∀ m ≤ youngLevel n,
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ M * (((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h)))
    (h : ℕ) (hh : 0 < h) :
    (∑ i ∈ I, meanHeatMoment P (Y i) Finset.univ h) ≤ (1073741824 * M) * (16/11:ℝ)^h := by
  refine (Finset.sum_le_sum fun i hi => meanHeatMoment_total (P := P) (n := n)
    (hm i hi) hL (hf i hi) (hd i hi) (hr i hi) (hb i hi) h).trans ?_
  rw [Finset.sum_comm]
  have hh' := heatMoment_band hM hu h hh 0
  rwa [Nat.Ico_zero_eq_range,pow_zero,mul_one] at hh'

theorem heatMoment_young (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hd : ∀ i ∈ I, ∀ w, DependsOn (Y i w) (↑(ageStrip C (τ i) (-10) (β i)) : Set ι))
    (hr : ∀ i ∈ I, 0 ≤ ρ i) (hb : ∀ i ∈ I, ρ i ≤ β i)
    (hM : 0 ≤ M)
    (hu : ∀ h, 0 < h → ∀ m ≤ youngLevel n,
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ M * (((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h)))
    (hb' : ∀ i ∈ I, β i ≤ 4*ρ i) (l : ℕ)
    (hS : ∀ i ∈ I, ∀ k ∈ ageStrip C (τ i) (ageBottom n l (ρ i)) (4*ρ i), k ∈ B i)
    (hJ : ∀ i ∈ I, ∀ k ∈ A i, k ∉ B i) :
    (∑ i ∈ I, meanHeatMoment P (Y i) (A i) (l/2+1)) ≤ (1073741824 * M) * (8/11:ℝ)^l * (16/11:ℝ)^(l/2+1) := by
  refine (Finset.sum_le_sum fun i hi => meanHeatMoment_omitted (P := P) (n := n)
    (hm i hi) hL (hf i hi) (hd i hi) (hr i hi) (hb i hi) (hb' i hi) l
    (hS i hi) (l/2+1) (hJ i hi)).trans ?_
  rw [Finset.sum_comm]
  refine (heatMoment_band hM hu _ (Nat.succ_pos (l/2)) (l+1)).trans ?_
  have he : (8/11:ℝ)^(l+1) ≤ (8/11:ℝ)^l :=
    pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_succ l)
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left he (by positivity)) (by positivity)

end FPP3
