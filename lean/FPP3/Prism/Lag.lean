module

public import FPP3.Prism.FirstVisit
import Mathlib.Tactic.Linarith

/-!
# Displacement between crossings a fixed number of planes apart

At lag q, each arclength increment is used at most q times. This
pathwise argument allows backtracking, long transverse excursions and
an arbitrary choice among near minimizers.
-/

public section

open MeasureTheory IsotropicVariance Set Finset

namespace FPP3

theorem finite_lag_sum {F : ℕ → ℝ} {M : ℝ} (h : ∀ i, 0 ≤ F i ∧ F i ≤ M) (n q : ℕ) :
    (∑ i ∈ Finset.range n, (F (q + i) - F i)) ≤ q * M := by
  have he := sum_range_add F q n
  rw [Nat.add_comm q n, sum_range_add F n q] at he
  have hu : (∑ i ∈ Finset.range q, F (n + i)) ≤ q * M := by
    simpa only [sum_const, card_range, nsmul_eq_mul] using
      (sum_le_sum (s := Finset.range q) fun i _ => (h (n + i)).2)
  have hl := sum_nonneg (s := Finset.range q) fun i _ => (h i).1
  rw [sum_sub_distrib]
  linarith only [he, hu, hl]

variable {E : Type*} [MetricSpace E] {d : E → ℝ} {γ : RectifiableCurve E}
  {A : ℝ} {q n : ℕ} {J : Finset ℕ}

theorem arc_length_range (γ : RectifiableCurve E) (t : ℝ) :
    0 ≤ γ.cumulativeLength t ∧ γ.cumulativeLength t ≤ γ.length.toReal := by
  constructor
  · rcases le_total t 0 with h|h
    · exact (γ.cumulativeLength_of_nonpos h).ge
    exact (γ.cumulativeLength_of_nonpos le_rfl).ge.trans (γ.monotone_cumulativeLength h)
  rcases le_total 1 t with h|h
  · exact (γ.cumulativeLength_of_one_le h).le
  exact (γ.monotone_cumulativeLength h).trans_eq (γ.cumulativeLength_of_one_le le_rfl)

theorem crossing_lag_sum (hd : Continuous d)
    (hl : d (γ.toFun 0) ≤ A) (hu : A + (n : ℝ) + q ≤ d (γ.toFun 1))
    (hJ : J ⊆ Finset.range n) :
    (∑ i ∈ J, dist (crossingPoint d γ (A + i)) (crossingPoint d γ (A + i + q))) ≤
      q * γ.length.toReal := by
  let F : ℕ → ℝ := fun i => γ.cumulativeLength (firstDepth d γ (A + i))
  refine (sum_le_sum_of_subset_of_nonneg hJ (fun _ _ _ => dist_nonneg)).trans ?_
  refine le_trans ?_ (finite_lag_sum (F := F) (fun _ => arc_length_range γ _) n q)
  refine sum_le_sum fun i hi => ?_
  have hi' : (i : ℝ) < n := by exact_mod_cast mem_range.mp hi
  have h₀ : A + i ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)) := ⟨by linarith, by linarith⟩
  have h₁ : A + i + q ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)) := ⟨by linarith, by linarith⟩
  have hh := crossing_dist_le hd h₀ h₁ (by linarith)
  unfold F
  rw [Nat.cast_add, add_comm (q : ℝ), ← add_assoc]
  exact hh

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem rare_sum_of_pointwise {B D : ℝ} (hD : 0 < D) {f : ℕ → Ω → ℝ}
    (hm : ∀ i ∈ J, Measurable (f i)) (hp : ∀ i ∈ J, ∀ ω, 0 ≤ f i ω)
    (h : ∀ ω, (∑ i ∈ J, f i ω) ≤ B) :
    (∑ i ∈ J, P.real {ω | D < f i ω}) ≤ B / D := by
  let E := fun i => {ω | D < f i ω}
  let g := fun i => (E i).indicator (1 : Ω → ℝ)
  have he i (hi : i ∈ J) : MeasurableSet (E i) := measurableSet_lt measurable_const (hm i hi)
  have hg (i) (hi : i ∈ J) : Integrable (g i) P :=
    (integrable_const 1).indicator (he i hi)
  have hl (ω) : (∑ i ∈ J, g i ω) ≤ B / D := by
    rw [le_div_iff₀' hD, mul_sum]
    refine le_trans (sum_le_sum fun i hi => ?_) (h ω)
    by_cases hω : ω ∈ E i
    · rw [show g i ω = 1 from indicator_of_mem hω _, mul_one]
      exact le_of_lt hω
    rw [show g i ω = 0 from indicator_of_notMem hω _, mul_zero]
    exact hp i hi ω
  have hhh := integral_mono (integrable_finsetSum J hg)
    (integrable_const (B / D)) hl
  rw [integral_finsetSum J hg, integral_const, probReal_univ, one_smul] at hhh
  exact le_trans (le_of_eq (sum_congr rfl fun i hi =>
    (integral_indicator_one (μ := P) (he i hi)).symm)) hhh

theorem crossing_lag_tail {Γ : ℕ → RectifiableCurve E} {s : Ω → ℕ} {B D : ℝ}
    (hs : Measurable s) (hd : Continuous d) (hD : 0 < D)
    (hl : ∀ ω, d ((Γ (s ω)).toFun 0) ≤ A)
    (hu : ∀ ω, A + (n : ℝ) + q ≤ d ((Γ (s ω)).toFun 1))
    (hlen : ∀ ω, (Γ (s ω)).length.toReal ≤ B) (hJ : J ⊆ Finset.range n) :
    (∑ i ∈ J, P.real {ω | D < dist (crossingPoint d (Γ (s ω)) (A + i))
      (crossingPoint d (Γ (s ω)) (A + i + q))}) ≤ q * B / D := by
  refine rare_sum_of_pointwise hD (fun i _ => ?_) (fun _ _ _ => dist_nonneg) (fun ω => ?_)
  · exact (measurable_of_countable (fun k => dist (crossingPoint d (Γ k) (A + i))
      (crossingPoint d (Γ k) (A + i + q)))).comp hs
  exact (crossing_lag_sum hd (hl ω) (hu ω) hJ).trans
    (mul_le_mul_of_nonneg_left (hlen ω) (Nat.cast_nonneg _))

end FPP3
