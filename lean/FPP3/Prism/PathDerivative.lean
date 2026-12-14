module

public import FPP3.Prism.PathTaylor
import Mathlib.Tactic.Ring

/-!
# Fréchet derivative in all selected coordinates

Differentiating at arbitrary coordinate values recovers the vector
of arc integrals. This lemma uses the ambient product norm only for
the equivalence of finite-dimensional notions of differentiability.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {γ : RectifiableCurve (Pt 2)} {K : ℝ}
  {σ : ℝ → ℝ} {D : ℝ}

open Filter Asymptotics
open scoped Topology

noncomputable def gradientForm (u : ι → ℝ) : (ι → ℝ) →L[ℝ] ℝ :=
  ∑ i, u i • ContinuousLinearMap.proj i

theorem gradientForm_apply (u v : ι → ℝ) : gradientForm u v = ∑ i, v i * u i := by
  rw [gradientForm, sum_apply]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem hasFDerivAt_of_sq_bound {g : (ι → ℝ) → ℝ} {x u : ι → ℝ}
    (h : ∀ v, |g (x+v) - g x - ∑ i, v i * u i| ≤ K * ∑ i, v i ^ 2) :
    HasFDerivAt g (gradientForm u) x := by
  rw [hasFDerivAt_iff_isLittleO_nhds_zero, isLittleO_iff]
  intro c hc
  have he : ∀ᶠ v : ι → ℝ in 𝓝 0, |K| * (Fintype.card ι : ℝ) * ‖v‖ < c :=
    (continuous_const.mul continuous_norm).continuousAt.eventually_lt continuousAt_const
      (by simpa using hc)
  filter_upwards [he] with v hv
  rw [Real.norm_eq_abs, gradientForm_apply]
  refine (h v).trans ?_
  have hsq : ∑ i, v i ^ 2 ≤ (Fintype.card ι : ℝ) * ‖v‖ ^ 2 := by
    have hh (i : ι) : v i ^ 2 ≤ ‖v‖ ^ 2 := by
      rw [← sq_abs, ← Real.norm_eq_abs]
      exact pow_le_pow_left₀ (norm_nonneg _) (norm_le_pi_norm v i) _
    simpa only [Finset.sum_const, nsmul_eq_mul, Finset.card_univ] using
      Finset.sum_le_sum (s := Finset.univ) (fun i _ => hh i)
  refine (mul_le_mul (le_abs_self K) hsq (Finset.sum_nonneg fun i _ => sq_nonneg _)
    (abs_nonneg _)).trans ?_
  rw [sq, ← mul_assoc, ← mul_assoc]
  exact mul_le_mul_of_nonneg_right hv.le (norm_nonneg _)

theorem pathCost_hasFDerivAt (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hp : ∀ t, 0 ≤ σ t) (hd : ∀ t, |deriv (deriv σ) t| ≤ D)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K)
    (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    HasFDerivAt (fun y => pathCost (convolutionDensity f σ (noiseShift U ν y)) γ)
      (gradientForm (pathGradient f σ U γ (noiseShift U ν x))) x := by
  apply hasFDerivAt_of_sq_bound (K := D * (K * (∫ y, f y ^ 2)))
  intro v
  rw [← noiseShift_add]
  exact pathCost_taylor hf hσ hp hd hU hu hK _ _

end FPP3
