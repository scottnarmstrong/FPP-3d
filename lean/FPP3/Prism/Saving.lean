module

public import FPP3.Prism.Plane
public import Mathlib.Probability.Moments.Variance
public import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

/-!
# The bottom row

At a saving, either the original change or the redrawn one is large,
unless the signed comparison error is large. The absolute first moments
under the two actual experiments can each be compared with the same
fresh first moment. This yields a quantitative lower bound on the fresh
second moment.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set

namespace FPP3

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
  {P : Measure Ω} {Q : Measure Γ} {c p : ℝ}

/-- The inner strip stays hidden at age r, so H(r) is unchanged. -/
theorem saving_strip_change {H H' : ℕ → ℕ → ℝ} {i r : ℕ} {S : ℝ} (hS : 0 < S)
    (hfix : H' i r = H i r) (hsave : H' i (r + r) ≤ H (i - (r + r)) 0 - c * S) :
    stripChange H' i r r S ≤ stripChange H i r r S + predictionRegret H i (r + r) / S - c := by
  unfold stripChange predictionRegret
  rw [hfix]
  field_simp
  linarith

theorem saving_event_bound [IsFiniteMeasure P] {M M' R : Ω → ℝ}
    (hm : Integrable M P) (hm' : Integrable M' P) (hr : Integrable R P)
    {E : Set Ω} (hE : MeasurableSet E) (hsave : ∀ᵐ ω ∂P, ω ∈ E → M' ω ≤ M ω + R ω - c) :
    P.real E * c ≤ (∫ ω, |M ω| ∂P) + (∫ ω, |M' ω| ∂P) + (∫ ω, |R ω| ∂P) := by
  have hi : Integrable (fun ω => |M ω| + |M' ω|) P := hm.abs.add hm'.abs
  have hj : Integrable (fun ω => |M ω| + |M' ω| + |R ω|) P := hi.add hr.abs
  rw [← smul_eq_mul, ← setIntegral_const, ← integral_indicator hE, ← integral_add hm.abs hm'.abs,
    ← integral_add hi hr.abs]
  refine integral_mono_ae ((integrable_const _).indicator hE) hj ?_
  filter_upwards [hsave] with ω hω
  by_cases h : ω ∈ E
  · rw [indicator_of_mem h]
    linarith [hω h, le_abs_self (M ω), neg_le_abs (M' ω), le_abs_self (R ω)]
  · rw [indicator_of_notMem h]
    exact add_nonneg (add_nonneg (abs_nonneg _) (abs_nonneg _)) (abs_nonneg _)

theorem sq_integral_abs_le [IsProbabilityMeasure Q] {X : Γ → ℝ} (hx : MemLp X 2 Q) :
    (∫ z, |X z| ∂Q) ^ 2 ≤ ∫ z, X z ^ 2 ∂Q := by
  have h := variance_nonneg |X| Q
  rw [variance_eq_sub hx.abs, sub_nonneg] at h
  simpa only [Pi.pow_apply, Pi.abs_apply, sq_abs] using h

/-- Finite first-row estimate. P includes the auxiliary redraw. It may
live on a different space from the fresh experiment Q. -/
theorem first_row_lower [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {M M' R : Ω → ℝ} {X : Γ → ℝ} {a b : ℝ}
    (hm : Integrable M P) (hm' : Integrable M' P) (hr : Integrable R P) (hx : MemLp X 2 Q)
    {E : Set Ω} (hE : MeasurableSet E) (hc : 0 < c) (hp : 0 < p) (hprob : p ≤ P.real E)
    (hsave : ∀ᵐ ω ∂P, ω ∈ E → M' ω ≤ M ω + R ω - c)
    (h₁ : (∫ ω, |M ω| ∂P) ≤ (∫ z, |X z| ∂Q) + a)
    (h₂ : (∫ ω, |M' ω| ∂P) ≤ (∫ z, |X z| ∂Q) + b)
    (herr : (∫ ω, |R ω| ∂P) + a + b ≤ p * c / 2) :
    (p * c / 4) ^ 2 ≤ ∫ z, X z ^ 2 ∂Q := by
  have h := (mul_le_mul_of_nonneg_right hprob hc.le).trans
    (saving_event_bound hm hm' hr hE hsave)
  have hb : p * c / 4 ≤ ∫ z, |X z| ∂Q := by linarith
  exact (pow_le_pow_left₀ (by positivity) hb 2).trans (sq_integral_abs_le hx)

/-- Redrawing a subset of the fresh independent input and averaging
preserves the fresh absolute moment. -/
theorem redraw_absolute_moment [IsProbabilityMeasure Q] [SFinite P]
    {M : Ω × Γ → ℝ} (hm : Integrable M (P.prod Q)) :
    (∫ z, (∫ y, |M (z.1, y)| ∂Q) ∂P.prod Q) = ∫ z, |M z| ∂P.prod Q := by
  rw [integral_prod _ hm.abs]
  simpa only [probReal_univ, one_smul] using integral_fun_fst (μ := P) (ν := Q)
    (fun x => ∫ y, |M (x, y)| ∂Q)

end FPP3
