module

public import FPP3.Prism.Plane
public import FPP3.Prism.RowAverage
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed mean after shifting the averaging interval

The endpoint loss pays only the range of the second price. No
sign assumption is imposed on the differences at a fixed plane.
-/

public section

open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem integral_range {X : Ω → ℝ} {a b : ℝ} (hi : Integrable X P)
    (h : ∀ z, a ≤ X z ∧ X z ≤ b) :
    a ≤ (∫ z, X z ∂P) ∧ (∫ z, X z ∂P) ≤ b := by
  have hl := integral_mono (integrable_const a) hi (fun z => (h z).1)
  have hu := integral_mono hi (integrable_const b) (fun z => (h z).2)
  simpa only [integral_const,probReal_univ,one_smul] using And.intro hl hu

theorem finite_horizontal_sum {X Y : ℕ → ℝ} {N r : ℕ} {a b d : ℝ}
    (hy : ∀ i, a ≤ Y i ∧ Y i ≤ b) (h : ∀ i ∈ range N, Y (r+i) - X i ≤ d) :
    (∑ i ∈ range N, (Y i - X i)) ≤ N * d + r * (b-a) := by
  have hh : (∑ i ∈ range N, (Y (r+i) - X i)) ≤ N * d := by
    simpa only [sum_const,card_range,nsmul_eq_mul] using sum_le_sum h
  have hk : (∑ i ∈ range r, (Y (N+i) - Y i)) ≥ r * (a-b) := by
    have hu (i : ℕ) (_ : i ∈ range r) := sub_le_sub (hy (N+i)).1 (hy i).2
    simpa only [sum_const,card_range,nsmul_eq_mul] using sum_le_sum hu
  rw [← sum_shift_boundary] at hk
  rw [sum_sub_distrib] at hh ⊢
  linarith only [hh,hk]

theorem finite_horizontal_bound {X Y : ℕ → Ω → ℝ} {N r : ℕ} {a b d S : ℝ}
    (hN : 0 < N) (hS : 0 < S) (hx : ∀ i, Integrable (X i) P) (hy : ∀ i, Integrable (Y i) P)
    (hb : ∀ i z, a ≤ Y i z ∧ Y i z ≤ b)
    (h : ∀ i ∈ range N, (∫ z, max (Y (r+i) z - X i z) 0 ∂P) ≤ d) :
    (𝔼 i ∈ range N, ∫ z, (Y i z - X i z) / S ∂P) ≤ (d + r * (b-a) / N) / S := by
  have he (i : ℕ) (hi : i ∈ range N) :
      (∫ z, Y (r+i) z ∂P) - (∫ z, X i z ∂P) ≤ d := by
    have hh : Integrable (fun z => Y (r+i) z - X i z) P := (hy _).sub (hx _)
    rw [← integral_sub (hy _) (hx _)]
    exact (integral_mono hh hh.pos_part fun z => le_max_left _ _).trans (h i hi)
  have hu := finite_horizontal_sum (fun i => integral_range (hy i) (hb i)) he
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  rw [expect_eq_sum_div_card,card_range]
  simp_rw [integral_div,integral_sub (hy _) (hx _)]
  rw [← sum_div,div_right_comm]
  apply div_le_div_of_nonneg_right _ hS.le
  rw [div_le_iff₀ hn,add_mul,div_mul_cancel₀ _ hn.ne',mul_comm d]
  exact hu

end FPP3
