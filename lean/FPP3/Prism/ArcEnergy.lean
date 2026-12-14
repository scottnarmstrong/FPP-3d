module

public import FPP3.Prism.ArcQuadratic
public import FPP3.Prism.FieldResponse

/-!
# Dimension-free square integral of a field displacement

At each point only unit cells within distance two matter. Apply
Cauchy–Schwarz and Bessel there, then integrate the finite sum
over those balls. Each term costs only its own local length.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {γ : RectifiableCurve (Pt 2)} {K : ℝ}

theorem fieldShift_square (hf : tsupport ⇑f ⊆ closedBall 0 1) (hU : OrthoTests U)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (v : ι → ℝ) (x : Pt 2) :
    fieldShift f U v x ^ 2 ≤
      (∑ i, (closedBall (C i) 2).indicator (fun _ => v i ^ 2) x) * ∫ y, f y ^ 2 := by
  let w := fun i => (closedBall (C i) 2).indicator (fun _ => v i) x
  have he : fieldShift f U v x = ∑ i, w i * fieldResponse f (U i) x := by
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases h : x ∈ closedBall (C i) 2
    · simp [w,h]
    have hz := fieldResponse_zero hf (hu i) (lt_of_not_ge (mt mem_closedBall.mpr h))
    rw [hz,mul_zero,mul_zero]
  have hw (i) : w i ^ 2 = (closedBall (C i) 2).indicator (fun _ => v i ^ 2) x := by
    by_cases h : x ∈ closedBall (C i) 2 <;> simp [w,h]
  rw [he]
  refine (Finset.sum_mul_sq_le_sq_mul_sq _ _ _).trans ?_
  have h := mul_le_mul_of_nonneg_left (fieldResponse_bessel hU f x)
    (Finset.sum_nonneg (s := Finset.univ) (fun i _ => sq_nonneg (w i)))
  simpa only [hw] using h

theorem arc_fieldShift_square (hf : tsupport ⇑f ⊆ closedBall 0 1) (hU : OrthoTests U)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K) (v : ι → ℝ) :
    arcMean γ (fun x => fieldShift f U v x ^ 2) ≤
      (∑ i, v i ^ 2) * K * ∫ y, f y ^ 2 := by
  let A := fun i => {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ closedBall (C i) 2}
  let g := fun i => (A i).indicator (fun _ => v i ^ 2)
  have ha (i) : MeasurableSet (A i) := arc_region_measurable γ measurableSet_closedBall
  have hi (i) : Integrable (g i) γ.arcLengthMeasure :=
    (integrable_const _).indicator (ha i)
  have hj := integrable_finsetSum Finset.univ (fun i _ => hi i)
  have hh (i) : (∫ t, g i t ∂γ.arcLengthMeasure) ≤ v i ^ 2 * K := by
    unfold g
    rw [integral_indicator (ha i), setIntegral_const, smul_eq_mul, mul_comm]
    exact mul_le_mul_of_nonneg_left (hK i) (sq_nonneg _)
  let p := ∫ y, f y ^ 2
  calc
    _ ≤ ∫ t, (∑ i, g i t) * p ∂γ.arcLengthMeasure := by
      refine integral_mono_ae (arc_continuous_integrable γ ((fieldShift_continuous hf U v).pow 2))
        (hj.mul_const p) ?_
      filter_upwards [γ.ae_mem_Icc] with t ht
      have he (i) : g i t = (closedBall (C i) 2).indicator (fun _ => v i ^ 2) (γ.toFun t) := by
        unfold g
        by_cases h : γ.toFun t ∈ closedBall (C i) 2
        · rw [indicator_of_mem (show t ∈ A i from ⟨ht,h⟩), indicator_of_mem h]
        rw [indicator_of_notMem (show t ∉ A i from fun hu => h hu.2), indicator_of_notMem h]
      simp_rw [he]
      exact fieldShift_square hf hU hu v _
    _ ≤ _ := by
      rw [integral_mul_const, integral_finsetSum _ (fun i _ => hi i), Finset.sum_mul _ _ K]
      exact mul_le_mul_of_nonneg_right (Finset.sum_le_sum fun i _ => hh i)
        (integral_nonneg fun _ => sq_nonneg _)

end FPP3
