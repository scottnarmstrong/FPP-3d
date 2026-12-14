module

public import Mathlib.Probability.Moments.Variance
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut
public import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Variance budget for local covariance tests

Tests a fixed distance apart are orthogonal. Splitting the planes by
residue class then costs at most the length of the exposure window.
The argument uses the tests directly and requires no choice of versions
of the conditional mean of the passage time.
-/

public section

open MeasureTheory ProbabilityTheory Filter Finset

namespace FPP3

variable {Ω ι : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} {J : Finset ι} {V : ι → Ω → ℝ} {T : Ω → ℝ}

theorem integral_mul_sum (hT : MemLp T 2 P) (hV : ∀ i ∈ J, MemLp (V i) 2 P) :
    (∫ ω, T ω * (∑ i ∈ J, V i ω) ∂P) = ∑ i ∈ J, ∫ ω, T ω * V i ω ∂P := by
  simp_rw [mul_sum]
  exact integral_finsetSum _ fun i hi => hT.integrable_mul (hV i hi)

theorem integral_sq_sum_orthogonal (hV : ∀ i ∈ J, MemLp (V i) 2 P)
    (horth : ∀ i ∈ J, ∀ j ∈ J, j ≠ i → (∫ ω, V i ω * V j ω ∂P) = 0) :
    (∫ ω, (∑ i ∈ J, V i ω) ^ 2 ∂P) = ∑ i ∈ J, ∫ ω, V i ω ^ 2 ∂P := by
  have hs := memLp_finsetSum _ hV
  simp_rw [sq]
  rw [integral_mul_sum hs hV]
  refine sum_congr rfl fun i hi => ?_
  simp_rw [mul_comm _ (V i _)]
  rw [integral_mul_sum (hV i hi) hV, sum_eq_single_of_mem i hi (horth i hi)]

variable [IsProbabilityMeasure P]

theorem conditional_orthogonality {X Y : Ω → ℝ} (hm : m ≤ mΩ)
    (hx : MemLp X 2 P) (hy : MemLp Y 2 P) (ha : AEStronglyMeasurable[m] X P)
    (hz : P[Y | m] =ᵐ[P] 0) : (∫ ω, X ω * Y ω ∂P) = 0 := by
  have h := condExp_mul_of_aestronglyMeasurable_left ha (hx.integrable_mul hy)
    (hy.integrable (by norm_num))
  have h₀ : P[X * Y | m] =ᵐ[P] 0 := by
    filter_upwards [h, hz] with ω hw hw'
    simpa only [Pi.mul_apply, hw', Pi.zero_apply, mul_zero] using hw
  change (∫ ω, (X * Y) ω ∂P) = 0
  rw [← integral_condExp hm, integral_congr_ae h₀]
  simp

/-- Complete the square after centering only the passage time. -/
theorem centered_pairing_bound {Z : Ω → ℝ} (hT : MemLp T 2 P) (hz : MemLp Z 2 P)
    (hzero : (∫ ω, Z ω ∂P) = 0) (a B : ℝ) :
    -2 * B * a * (∫ ω, T ω * Z ω ∂P) ≤
      B ^ 2 * variance T P + a ^ 2 * (∫ ω, Z ω ^ 2 ∂P) := by
  let U := fun ω => T ω - ∫ x, T x ∂P
  have hu : MemLp U 2 P := hT.sub (memLp_const _)
  have he : (∫ ω, U ω * Z ω ∂P) = ∫ ω, T ω * Z ω ∂P := by
    unfold U
    simp_rw [sub_mul]
    have hi : Integrable (fun ω => T ω * Z ω) P := hT.integrable_mul hz
    rw [integral_sub hi ((hz.integrable (by norm_num)).const_mul _),
      integral_const_mul, hzero, mul_zero, sub_zero]
  have hi : Integrable (fun ω => U ω * Z ω) P := hu.integrable_mul hz
  have h : (∫ ω, -2 * B * a * (U ω * Z ω) ∂P) ≤
      ∫ ω, B ^ 2 * U ω ^ 2 + a ^ 2 * Z ω ^ 2 ∂P :=
    integral_mono (hi.const_mul _) ((hu.integrable_sq.const_mul _).add (hz.integrable_sq.const_mul _))
      (fun ω => by linarith only [sq_nonneg (B * U ω + a * Z ω)])
  rw [integral_const_mul, he,
    integral_add (hu.integrable_sq.const_mul _) (hz.integrable_sq.const_mul _),
    integral_const_mul, integral_const_mul] at h
  rw [variance_eq_integral hT.aemeasurable]
  exact h

theorem orthogonal_signal_bound {a B : ℝ} {A e : ι → ℝ} (ha : 0 < a) (hB : 0 < B)
    (hT : MemLp T 2 P) (hV : ∀ i ∈ J, MemLp (V i) 2 P)
    (hz : ∀ i ∈ J, (∫ ω, V i ω ∂P) = 0)
    (horth : ∀ i ∈ J, ∀ j ∈ J, j ≠ i → (∫ ω, V i ω * V j ω ∂P) = 0)
    (hcost : ∀ i ∈ J, (∫ ω, V i ω ^ 2 ∂P) ≤ B * A i)
    (hsaving : ∀ i ∈ J, a * A i - e i ≤ -(∫ ω, T ω * V i ω ∂P)) :
    a ^ 2 * (∑ i ∈ J, A i) ≤ B * variance T P + 2 * a * (∑ i ∈ J, e i) := by
  have hzero : (∫ ω, ∑ i ∈ J, V i ω ∂P) = 0 := by
    rw [integral_finsetSum _ (fun i hi => (hV i hi).integrable (by norm_num))]
    exact sum_eq_zero hz
  have h := centered_pairing_bound hT (memLp_finsetSum _ hV) hzero a B
  rw [integral_mul_sum hT hV, integral_sq_sum_orthogonal hV horth] at h
  have hc := sum_le_sum hcost
  rw [← mul_sum] at hc
  have hs := sum_le_sum hsaving
  rw [sum_sub_distrib, ← mul_sum, sum_neg_distrib] at hs
  apply le_of_mul_le_mul_left _ hB
  linarith only [h, mul_le_mul_of_nonneg_left hc (sq_nonneg a),
    mul_le_mul_of_nonneg_left hs (by positivity : 0 ≤ 2 * B * a)]

/-- A residue class is an orthogonal family when a test is known by the
start of any later observation at least w planes away. -/
theorem window_signal_bound {a B : ℝ} {A e : ℕ → ℝ} {w : ℕ} {S : Finset ℕ}
    {X : ℕ → Ω → ℝ} {past : ℕ → MeasurableSpace Ω} (ha : 0 < a) (hB : 0 < B)
    (hw : 0 < w) (hT : MemLp T 2 P) (hx : ∀ i ∈ S, MemLp (X i) 2 P)
    (hm : ∀ i ∈ S, past i ≤ mΩ)
    (hz : ∀ i ∈ S, P[X i | past i] =ᵐ[P] 0)
    (hadapt : ∀ i ∈ S, ∀ j ∈ S, i + w ≤ j → AEStronglyMeasurable[past j] (X i) P)
    (hcost : ∀ i ∈ S, (∫ ω, X i ω ^ 2 ∂P) ≤ B * A i)
    (hsaving : ∀ i ∈ S, a * A i - e i ≤ -(∫ ω, T ω * X i ω ∂P)) :
    a ^ 2 * (∑ i ∈ S, A i) ≤ w * B * variance T P + 2 * a * (∑ i ∈ S, e i) := by
  have hz' (i) (hi : i ∈ S) : (∫ ω, X i ω ∂P) = 0 := by
    rw [← integral_condExp (hm i hi), integral_congr_ae (hz i hi)]
    simp
  have ho (i) (hi : i ∈ S) (j) (hj : j ∈ S) (h : i + w ≤ j) :
      (∫ ω, X i ω * X j ω ∂P) = 0 :=
    conditional_orthogonality (hm j hj) (hx i hi) (hx j hj)
      (hadapt i hi j hj h) (hz j hj)
  have hb (r : ℕ) :
      a ^ 2 * (∑ i ∈ S with i % w = r, A i) ≤
        B * variance T P + 2 * a * (∑ i ∈ S with i % w = r, e i) := by
    refine orthogonal_signal_bound ha hB hT
      (fun i hi => hx i (mem_filter.mp hi).1) (fun i hi => hz' i (mem_filter.mp hi).1) ?_
      (fun i hi => hcost i (mem_filter.mp hi).1) (fun i hi => hsaving i (mem_filter.mp hi).1)
    intro i hi j hj hji
    obtain ⟨hi, hri⟩ := mem_filter.mp hi
    obtain ⟨hj, hrj⟩ := mem_filter.mp hj
    have hmod : i ≡ j [MOD w] := hri.trans hrj.symm
    rcases lt_or_gt_of_ne hji with h | h
    · simp_rw [mul_comm (X i _)]
      exact ho j hj i hi (hmod.symm.add_le_of_lt h)
    · exact ho i hi j hj (hmod.add_le_of_lt h)
  have hs := sum_le_sum (s := range w) fun r _ => hb r
  have hg (i) (_ : i ∈ S) : i % w ∈ range w := mem_range.mpr (Nat.mod_lt i hw)
  rw [← mul_sum, sum_fiberwise_of_maps_to hg, sum_add_distrib, sum_const, card_range,
    nsmul_eq_mul, ← mul_sum, sum_fiberwise_of_maps_to hg, ← mul_assoc] at hs
  exact hs

end FPP3
