module

public import FPP3.Prism.MeanLinearTail
public import FPP3.Prism.ColumnPower
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the mixed tail and choosing its smoothing depth
-/

@[expose] public section

open IsotropicVariance MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : ℕ}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}
variable {n Q X : ℝ} {Y : ℕ × ℕ × ℕ → Ω → (ι → ℝ) → ℝ} {C : ι → Pt 2}
    [IsProbabilityMeasure P]
variable {V : ℕ × ℕ × ℕ → Ω → ι → ℝ} {K : ℝ} {d : ℕ}

noncomputable def mixedTailCost (R K E : ℝ) (d : ℕ) (u : ℝ) : ℝ :=
  6*((π/2)^2*(1073741824 * R))*(8/11:ℝ)^d +
    (4/u^2)*(E*(3*K + 4*((1073741824*R)*(16/11:ℝ)^d)))

theorem column_mixed_tail (hm : ∀ x ∈ arrayEntries n J, Measurable (Function.uncurry (Y x)))
    (hL : 0 ≤ L) (hf : ∀ x ∈ arrayEntries n J, ∀ w, EuclideanLipSq L (Y x w))
    (hh : ∀ x ∈ arrayEntries n J, ∀ w, (∫ y, Y x w y ∂normalVector ι)^2 ≤ M)
    (hV : ∀ x ∈ arrayEntries n J, Measurable (V x))
    (hE : 0 ≤ E) (hv : ∀ x ∈ arrayEntries n J, ∀ w, (∑ i, V x w i^2) ≤ E)
    (hc : ColumnHeat P C n J R Y)
    (hK : (∑ x ∈ arrayEntries n J, freshPower P (Y x) 2) ≤ arrayVolume n*K)
    (hd : 0 < d) (u : ℝ) :
    (∑ x ∈ arrayEntries n J, meanLinearTail P (Y x) (V x) u) ≤ arrayVolume n * mixedTailCost R K E d u := by
  have he := Finset.sum_le_sum (s := arrayEntries n J) fun x hx =>
    meanLinearTail_dyadic (P := P) (hm x hx) hL (hf x hx) (hh x hx) (hV x hx) (hv x hx) u d
  simp only [Finset.sum_add_distrib,← Finset.mul_sum] at he
  refine he.trans ((add_le_add (mul_le_mul_of_nonneg_left (hc.2.1 d) (by positivity))
    (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (add_le_add (mul_le_mul_of_nonneg_left hK (by positivity))
      (mul_le_mul_of_nonneg_left (hc.1 d hd) (by positivity))) hE) (by positivity))).trans_eq ?_)
  unfold mixedTailCost
  ring

theorem mixedTailCost_small (R K E : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : ℕ, 0 < d ∧ ∀ᶠ u in atTop, mixedTailCost R K E d u ≤ ε := by
  have ht := (tendsto_pow_atTop_nhds_zero_of_lt_one (show (0:ℝ) ≤ 8/11 by norm_num)
    (by norm_num)).const_mul (6*((π/2)^2*(1073741824 * R)))
  rw [mul_zero] at ht
  obtain ⟨d,hd,hh⟩ := ((eventually_gt_atTop 0).and
    (ht.eventually_le_const (by linarith : 0 < ε/2))).exists
  refine ⟨d,hd,?_⟩
  have hu := (tendsto_const_nhds (x := (4:ℝ))).div_atTop
    (tendsto_pow_atTop (by norm_num : (2:ℕ) ≠ 0))
  have hv := hu.mul_const (E*(3*K + 4*((1073741824*R)*(16/11:ℝ)^d)))
  rw [zero_mul] at hv
  filter_upwards [hv.eventually_le_const (by linarith : 0 < ε/2)] with u he
  unfold mixedTailCost
  linarith only [hh,he]

end FPP3
