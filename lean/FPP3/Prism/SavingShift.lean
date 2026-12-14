module

public import FPP3.Prism.Saving
public import FPP3.Prism.HorizontalSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging a saving at a shifted plane

Only the probability of the saving is shifted back. Truncating
the charge at the maximal gain removes any need to bound the
normalized price changes outside the averaging interval.
-/

public section

open MeasureTheory ProbabilityTheory Finset
open scoped BigOperators

namespace FPP3

theorem shifted_average_lower {X Y : ℕ → ℝ} {N m : ℕ} {a b d : ℝ} (hN : 0 < N)
    (hy : ∀ i, 0 ≤ Y i) (hx : ∀ i ∈ range N, X i ≤ Y (m+i))
    (hu : ∀ i ∈ range N, X i ≤ b) (hb : 0 ≤ b)
    (hl : N * a ≤ ∑ i ∈ range N, X i) (hd : (m : ℝ)/N ≤ d) :
    a - d*b ≤ 𝔼 i ∈ range N, Y i := by
  let Z := fun i => min (Y i) b
  have hh (i : ℕ) (hi : i ∈ range N) : X i ≤ Z (m+i) := le_min (hx i hi) (hu i hi)
  have he := (abs_le.mp (sum_shift_bound (f := Z) (N := N) (s := m) (B := b)
    (fun i _ => ⟨le_min (hy i) hb,min_le_right _ _⟩))).2
  have ht : (∑ i ∈ range N, Z i) ≤ ∑ i ∈ range N, Y i :=
    sum_le_sum fun _ _ => min_le_left _ _
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hk := mul_le_mul_of_nonneg_right ((div_le_iff₀ hn).mp hd) hb
  rw [expect_eq_sum_div_card,card_range,le_div_iff₀ hn]
  linarith only [hl.trans (sum_le_sum hh),he,ht,hk]

theorem saving_product_bound {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    {P : Measure Ω} {Q : Measure Ξ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {M R : Ω → ℝ} {Y : Ω × Ξ → ℝ} {c : ℝ} {E : Set (Ω × Ξ)}
    (hm : Integrable M P) (hy : Integrable Y (P.prod Q)) (hr : Integrable R P)
    (hE : MeasurableSet E) (hs : ∀ z ∈ E, Y z ≤ M z.1 + R z.1 - c) :
    (P.prod Q).real E * c ≤
      (∫ z, |M z| ∂P) + (∫ z, (∫ y, |Y (z,y)| ∂Q) ∂P) + (∫ z, |R z| ∂P) := by
  have h := saving_event_bound (hm.comp_fst Q) hy (hr.comp_fst Q) hE (ae_of_all _ hs)
  rw [integral_prod _ hy.abs] at h
  simpa only [Function.comp_def,integral_fun_fst (μ := P) (ν := Q) (fun z => |M z|),
    integral_fun_fst (μ := P) (ν := Q) (fun z => |R z|),probReal_univ,one_smul] using h

end FPP3
