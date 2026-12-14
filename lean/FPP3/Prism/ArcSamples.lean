module

public import FPP3.Prism.Chord
import Mathlib.Tactic.Linarith

/-!
# Sampling unit intervals in a long arc

Use evenly spaced arclengths on the given parametrized curve. Ellipticity
makes the samples spatially separated, even if the curve has backtracking.
-/

public section

open MeasureTheory IsotropicVariance Set Metric
open scoped ENNReal

namespace FPP3

variable {E : Type*} [MetricSpace E] {n : ℕ} {a b ε L s t : ℝ}

theorem arc_samples (γ : RectifiableCurve E) (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1)
    (hL : 1 ≤ L) (hlen : n * L ≤ γ.cumulativeLength t - γ.cumulativeLength s) :
    ∃ (u : Fin n → ℝ) (J : Fin n → Set ℝ), ∀ i, u i ∈ Icc s t ∧
      γ.cumulativeLength (u i) = γ.cumulativeLength s + i.val * L ∧
      MeasurableSet (J i) ∧ γ.arcLengthMeasure (J i) = 1 ∧ J i ⊆ Icc s t ∧
      ∀ p ∈ J i, γ.toFun p ∈ closedBall (γ.toFun (u i)) 1 := by
  have hex (i : Fin n) : ∃ w ∈ Icc s t,
      γ.cumulativeLength w = γ.cumulativeLength s + i.val * L := by
    refine intermediate_value_Icc hst γ.continuous_cumulativeLength.continuousOn ⟨?_, ?_⟩
    · exact le_add_of_nonneg_right (by positivity)
    have h := mul_le_mul_of_nonneg_right (Nat.cast_le (α := ℝ) |>.mpr i.isLt.le)
      (zero_le_one.trans hL)
    linarith
  choose u hu he using hex
  have hv (i : Fin n) : ∃ w ∈ Icc (u i) t,
      γ.cumulativeLength w = γ.cumulativeLength (u i) + 1 := by
    refine intermediate_value_Icc (hu i).2 γ.continuous_cumulativeLength.continuousOn
      ⟨le_add_of_nonneg_right zero_le_one, ?_⟩
    have hh : (i.val : ℝ) + 1 ≤ n := by exact_mod_cast i.isLt
    have h := mul_le_mul_of_nonneg_right hh (zero_le_one.trans hL)
    rw [he i]
    linarith
  choose v hv' hev using hv
  refine ⟨u, fun i => Icc (u i) (v i), fun i =>
    ⟨hu i, he i, measurableSet_Icc, ?_, Icc_subset_Icc (hu i).1 (hv' i).2, ?_⟩⟩
  · rw [γ.arcLengthMeasure_Icc, hev i, add_sub_cancel_left, ENNReal.ofReal_one]
  intro p hp
  have hh := dist_le_arc γ (hs.trans (hu i).1) hp.1 (hp.2.trans ((hv' i).2.trans ht))
  rw [mem_closedBall, dist_comm]
  linarith only [hh, γ.monotone_cumulativeLength hp.2, hev i]

theorem nearCurve_samples {m : ℕ} {ρ : Pt m → ℝ} {γ : RectifiableCurve (Pt m)}
    (hρ : Measurable ρ) (ha : 0 ≤ a) (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) (hL : 1 ≤ L)
    (hgap : b * 8 + ε < a * L)
    (hlen : n * L ≤ γ.cumulativeLength t - γ.cumulativeLength s) :
    ∃ (u : Fin n → ℝ) (J : Fin n → Set ℝ),
      (∀ i, u i ∈ Icc s t) ∧
      (∀ i j, i.val + 1 = j.val → dist (γ.toFun (u i)) (γ.toFun (u j)) ≤ L) ∧
      (Pairwise fun i j => 8 < dist (γ.toFun (u i)) (γ.toFun (u j))) ∧
      ∀ i, MeasurableSet (J i) ∧ γ.arcLengthMeasure (J i) = 1 ∧ J i ⊆ Icc s t ∧
        ∀ p ∈ J i, γ.toFun p ∈ closedBall (γ.toFun (u i)) 1 := by
  obtain ⟨u, J, hu⟩ := arc_samples γ hs hst ht hL hlen
  have pos : 0 < L := zero_lt_one.trans_le hL
  have len (i j : Fin n) (hij : i < j) : L ≤ γ.cumulativeLength (u j) - γ.cumulativeLength (u i) := by
    have h : (i.val : ℝ) + 1 ≤ j.val := by exact_mod_cast hij
    rw [(hu i).2.1, (hu j).2.1]
    linarith only [mul_le_mul_of_nonneg_right h pos.le]
  have ord (i j : Fin n) (hij : i < j) : u i ≤ u j := by
    by_contra! h
    linarith only [len i j hij, pos, γ.monotone_cumulativeLength h.le]
  have far (i j : Fin n) (hij : i < j) : 8 < dist (γ.toFun (u i)) (γ.toFun (u j)) := by
    have hh := nearCurve_chord hρ ha hab hε hγ (hs.trans (hu i).1.1) (ord i j hij)
      ((hu j).1.2.trans ht)
    by_contra! h
    have hb := ha.trans ((hab 0).1.trans (hab 0).2)
    linarith only [hgap, hh, mul_le_mul_of_nonneg_left h hb,
      mul_le_mul_of_nonneg_left (len i j hij) ha]
  refine ⟨u, J, fun i => (hu i).1, ?_, ?_, fun i => (hu i).2.2⟩
  · intro i j h
    have hij : i < j := by omega
    have he : (i.val : ℝ) + 1 = j.val := by exact_mod_cast h
    have hh := dist_le_arc γ (hs.trans (hu i).1.1) (ord i j hij) ((hu j).1.2.trans ht)
    rw [(hu i).2.1, (hu j).2.1, ← he] at hh
    linarith only [hh]
  intro i j h
  rcases lt_or_gt_of_ne h with h'|h'
  · exact far i j h'
  rw [dist_comm]
  exact far j i h'

end FPP3
