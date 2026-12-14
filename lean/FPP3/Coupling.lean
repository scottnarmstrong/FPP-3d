module

public import Mathlib.Probability.Moments.Variance
public import Mathlib.Probability.IdentDistrib
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Variance from a coupling

The index set of observables need not be countable, and a pointwise gain
need not be measurable as a function of the whole family. A countable
sequence suffices to test a putative failure of uniform nondegeneracy.
-/

public section

open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- Difference of two identically distributed variables in the same coupling.
No independence is required. -/
theorem integral_sq_sub_le_four_variance {X Y : Ω → ℝ} (h : IdentDistrib X Y P P)
    (hx : MemLp X 2 P) :
    (∫ ω, (X ω - Y ω) ^ 2 ∂P) ≤ 4 * Var[X; P] := by
  have hy : MemLp Y 2 P := h.memLp_iff.mp hx
  let m := ∫ ω, X ω ∂P
  have hx' : Integrable (fun ω => (X ω - m) ^ 2) P :=
    (hx.sub (memLp_const m)).integrable_sq
  have hy' : Integrable (fun ω => (Y ω - m) ^ 2) P :=
    (hy.sub (memLp_const m)).integrable_sq
  have hi : Integrable (fun ω => 2 * (X ω - m) ^ 2 + 2 * (Y ω - m) ^ 2) P :=
    (hx'.const_mul 2).add (hy'.const_mul 2)
  calc
    _ ≤ ∫ ω, 2 * (X ω - m) ^ 2 + 2 * (Y ω - m) ^ 2 ∂P := by
      refine integral_mono (show Integrable (fun ω => (X ω - Y ω) ^ 2) P from
        (hx.sub hy).integrable_sq) hi ?_
      intro ω
      dsimp only
      linarith only [sq_nonneg (X ω + Y ω - 2 * m)]
    _ = 2 * Var[X; P] + 2 * Var[Y; P] := by
      rw [integral_add (hx'.const_mul 2) (hy'.const_mul 2), integral_const_mul, integral_const_mul,
        variance_eq_integral hx.aemeasurable, variance_eq_integral hy.aemeasurable,
        ← h.integral_eq]
    _ = 4 * Var[X; P] := by rw [← h.variance_eq]; ring

/-- If every member of a family changes by a common strictly positive
sample-dependent amount whenever a coordinate is nonzero, its variances
are bounded uniformly away from zero. -/
theorem uniform_variance_lower_of_coupling {ι : Type*} {X Y : ι → Ω → ℝ} {Z : Ω → ℝ}
    (hZ : ¬ Z =ᵐ[P] 0) (h : ∀ i, IdentDistrib (X i) (Y i) P P)
    (hx : ∀ i, MemLp (X i) 2 P)
    (hgap : ∀ ω, Z ω ≠ 0 → ∃ d : ℝ, 0 < d ∧ ∀ i, d ≤ |X i ω - Y i ω|) :
    ∃ c : ℝ, 0 < c ∧ ∀ i, c ≤ Var[X i; P] := by
  by_contra! hsmall
  choose i hi using fun k : ℕ => hsmall (1 / (k + 1 : ℝ)) (by positivity)
  let g : ℕ → Ω → ℝ := fun k ω => (X (i k) ω - Y (i k) ω) ^ 2
  have hint (k) : Integrable (g k) P :=
    ((hx _).sub ((h _).memLp_iff.mp (hx _))).integrable_sq
  let g₀ := fun ω => ⨅ k, g k ω
  have hnonneg : 0 ≤ g₀ := fun _ => le_ciInf fun _ => sq_nonneg _
  have hle (k) : g₀ ≤ g k := by
    intro ω
    exact ciInf_le ⟨0, forall_mem_range.mpr fun _ => sq_nonneg _⟩ k
  have hmeas : AEMeasurable g₀ P :=
    AEMeasurable.iInf (fun k => (hint k).aemeasurable)
  have hg : Integrable g₀ P := by
    refine (hint 0).mono' hmeas.aestronglyMeasurable (Eventually.of_forall fun ω => ?_)
    rw [Real.norm_eq_abs, abs_of_nonneg (hnonneg ω)]
    exact hle 0 ω
  have hp : 0 < ∫ ω, g₀ ω ∂P := by
    refine lt_of_le_of_ne (integral_nonneg hnonneg) ?_
    intro hzero
    have hz := (integral_eq_zero_iff_of_nonneg hnonneg hg).mp hzero.symm
    apply hZ
    filter_upwards [hz] with ω hω
    by_contra hn
    obtain ⟨d, hd, hgaps⟩ := hgap ω hn
    have hpos : d ^ 2 ≤ g₀ ω := by
      apply le_ciInf
      intro k
      have hh := pow_le_pow_left₀ hd.le (hgaps (i k)) 2
      rw [sq_abs] at hh
      exact hh
    exact (sq_pos_of_pos hd).not_ge (hpos.trans_eq hω)
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < (∫ ω, g₀ ω ∂P) / 4 by positivity)
  have hc := (integral_mono hg (hint k) (hle k)).trans
    (integral_sq_sub_le_four_variance (h _) (hx _))
  linarith only [hc, hk, hi k]

end FPP3
