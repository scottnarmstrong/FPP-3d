module

public import FPP3.Windows.Coins
public import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Averaging over all assignments of the control slots
-/

@[expose] public section

open Finset MeasureTheory
open scoped Classical

namespace FPP3

variable {M B L : ℕ} {Ω : Type*} (W : WindowPlan M)

/-- States in the prescribed event with many retained windows and
a test in each of them. -/
def WindowPlan.selected (A : Fin M → Set Ω) (V : Set Ω) (N : ℕ) : Set Ω :=
  V ∩ {x | N ≤ (W.hot A x).card ∧ ∀ w ∈ W.hot A x, W.test A x w}

theorem WindowPlan.control_count (hB : (univ.image W.box).card ≤ B)
    (hL : ∀ w, (univ.filter fun i => W.box i = w).card ≤ L)
    (A : Fin M → Set Ω) (V : Set Ω) (N : ℕ) (x : Ω) :
    ((W.control.filter (fun i => x ∈ V ∩ A i)).card : ℝ) ≤
      B * (W.m : ℝ) + N * (L : ℝ) +
      M * (if ¬ ∀ w ∈ W.hot A x, W.test A x w then (1 : ℝ) else 0) +
      M * (W.selected A V N).indicator (fun _ => (1 : ℝ)) x := by
  have hi : 0 ≤ (W.selected A V N).indicator (fun _ => (1 : ℝ)) x :=
    Set.indicator_nonneg (fun _ _ => zero_le_one) x
  have he : 0 ≤ (if ¬ ∀ w ∈ W.hot A x, W.test A x w then (1 : ℝ) else 0) := by
    split <;> norm_num
  have hM : ((W.control.filter (fun i => x ∈ V ∩ A i)).card : ℝ) ≤ M :=
    Nat.cast_le.mpr (card_finset_fin_le _)
  by_cases hv : x ∈ V
  · rcases le_total N (W.hot A x).card with hn | hn
    · by_cases ht : ∀ w ∈ W.hot A x, W.test A x w
      · rw [Set.indicator_of_mem (show x ∈ W.selected A V N from ⟨hv, hn, ht⟩), mul_one]
        exact hM.trans (le_add_of_nonneg_left (by positivity))
      · rw [ite_eq_left ht, mul_one]
        exact hM.trans ((le_add_of_nonneg_left (by positivity)).trans
          (le_add_of_nonneg_right (by positivity)))
    · have hsmall := W.small_count (A := A) (x := x) hB hL hn
      simp only [Set.mem_inter_iff, hv, true_and]
      refine le_trans ?_ ((le_add_of_nonneg_right (by positivity)).trans
        (le_add_of_nonneg_right (by positivity)))
      exact_mod_cast hsmall
  · have hz : W.control.filter (fun i => x ∈ V ∩ A i) = ∅ := by simp [hv]
    rw [hz, card_empty, Nat.cast_zero]
    positivity

theorem WindowPlan.average_count (hB : (univ.image W.box).card ≤ B)
    (hL : ∀ w, (univ.filter fun i => W.box i = w).card ≤ L)
    (A : Fin M → Set Ω) (V : Set Ω) (N : ℕ) (x : Ω) :
    (2 : ℝ) ^ M / 2 * (∑ i, (V ∩ A i).indicator (fun _ => (1 : ℝ)) x) ≤
      (2 : ℝ) ^ M * (B * (W.m : ℝ) + N * (L : ℝ)) +
      M * (M * ((2 : ℝ) ^ M / 2 ^ W.m)) +
      M * (∑ c : Finset (Fin M), ((W.recolor c).selected A V N).indicator (fun _ => (1 : ℝ)) x) := by
  have hh (c : Finset (Fin M)) := (W.recolor c).control_count hB hL A V N x
  have hs := sum_le_sum (s := univ) (fun c _ => hh c)
  change (∑ c : Finset (Fin M), ((c.filter (fun i => x ∈ V ∩ A i)).card : ℝ)) ≤
    ∑ c : Finset (Fin M), (B * (W.m : ℝ) + N * (L : ℝ) +
      M * (if ¬ ∀ w ∈ (W.recolor c).hot A x, (W.recolor c).test A x w then (1 : ℝ) else 0) +
      M * ((W.recolor c).selected A V N).indicator (fun _ => (1 : ℝ)) x) at hs
  rw [window_half, sum_add_distrib, sum_add_distrib,
    sum_const, nsmul_eq_mul, card_univ, Fintype.card_finset, Fintype.card_fin,
    Nat.cast_pow, Nat.cast_ofNat, ← mul_sum, ← mul_sum] at hs
  have hb := W.failure_union A x
  rw [window_filter_sum] at hb
  refine le_trans (le_of_eq ?_) (hs.trans (add_le_add (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg M))) le_rfl))
  congr 1
  rw [window_filter_sum]
  refine sum_congr rfl fun i _ => ?_
  by_cases h : x ∈ V ∩ A i <;> simp only [Set.indicator, h, ↓reduceIte]

variable [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {A : Fin M → Set Ω} {V : Set Ω}

theorem WindowPlan.average_mass (hB : (univ.image W.box).card ≤ B)
    (hL : ∀ w, (univ.filter fun i => W.box i = w).card ≤ L)
    (hA : ∀ i, MeasurableSet (A i)) (hV : MeasurableSet V) (N : ℕ) :
    (2 : ℝ) ^ M / 2 * (∑ i, P.real (V ∩ A i)) ≤
      (2 : ℝ) ^ M * (B * (W.m : ℝ) + N * (L : ℝ)) +
      M * (M * ((2 : ℝ) ^ M / 2 ^ W.m)) +
      M * (∑ c : Finset (Fin M), P.real ((W.recolor c).selected A V N)) := by
  let C := (2 : ℝ) ^ M * (B * (W.m : ℝ) + N * (L : ℝ)) +
    M * (M * ((2 : ℝ) ^ M / 2 ^ W.m))
  have hs (c : Finset (Fin M)) : MeasurableSet ((W.recolor c).selected A V N) :=
    hV.inter ((W.recolor c).meas_event hA N)
  have hi (i : Fin M) (_ : i ∈ univ) := (integrable_const (μ := P) (1 : ℝ)).indicator (hV.inter (hA i))
  have hj (c : Finset (Fin M)) (_ : c ∈ univ) :=
    (integrable_const (μ := P) (1 : ℝ)).indicator (hs c)
  have hu := integral_mono ((integrable_finsetSum _ hi).const_mul ((2 : ℝ) ^ M / 2))
    ((integrable_const C).add ((integrable_finsetSum _ hj).const_mul (M : ℝ)))
    (W.average_count hB hL A V N)
  simp only [Pi.add_apply, integral_add (integrable_const C) ((integrable_finsetSum _ hj).const_mul _),
    integral_const, probReal_univ, one_mul, integral_const_mul, integral_finsetSum _ hi,
    integral_finsetSum _ hj, integral_indicator_const _ (hV.inter (hA _)),
    integral_indicator_const _ (hs _), smul_eq_mul, mul_one] at hu
  exact hu

end FPP3
