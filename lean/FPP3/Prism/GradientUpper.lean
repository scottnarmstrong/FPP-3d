module

public import FPP3.Prism.PathLipschitz
public import FPP3.Prism.ConeArrival
import Mathlib.Tactic.Linarith

/-!
# Energy of the gradient restricted to a set of coordinates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {γ : RectifiableCurve (Pt 2)} {K : ℝ}
  {σ : ℝ → ℝ} {D : ℝ} {S : Set (Pt 2)} {R W L t u : ℝ} {J : Finset ι}

theorem pathGradient_sq (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hd : ∀ t, |deriv σ t| ≤ D) (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K) (hK' : 0 ≤ K)
    (hS : MeasurableSet S) (hR : 0 < R) (hγ : occupiedLength γ S ≤ R)
    (hJ : ∀ i ∈ J, closedBall (C i) 2 ⊆ S) (ν : WhiteNoiseConfig (Pt 2)) :
    ∑ i ∈ J, pathGradient f σ U γ ν i ^ 2 ≤ R * (D ^ 2 * K * ∫ y, f y ^ 2) := by
  classical
  let g := pathGradient f σ U γ ν
  let v := fun i => if i ∈ J then g i else 0
  have hv : ∀ i, v i ≠ 0 → closedBall (C i) 2 ⊆ S :=
    fun i hi => hJ i (by by_contra hn; exact hi (ite_eq_right hn))
  have hh := pathGradient_pair_sq hf hσ hd hU hu hK hS hR hγ hv ν
  have he (i) : v i * g i = if i ∈ J then g i ^ 2 else 0 := by
    by_cases h : i ∈ J <;> simp [v,h,sq]
  have hw (i) : v i ^ 2 = if i ∈ J then g i ^ 2 else 0 := by
    by_cases h : i ∈ J <;> simp [v,h]
  change (∑ i, v i * g i) ^ 2 ≤ _ at hh
  simp only [he, hw, Finset.sum_ite_mem, Finset.univ_inter, sq (∑ i ∈ J, g i ^ 2)] at hh
  rcases (Finset.sum_nonneg (s := J) fun i _ => sq_nonneg (g i)).eq_or_lt with hz | hz
  · have hi : 0 ≤ ∫ y, f y ^ 2 := integral_nonneg fun _ => sq_nonneg _
    exact hz.ge.trans (by positivity)
  exact le_of_mul_le_mul_right hh hz

theorem recent_cell_subset {x : Pt 2} (hx : t - u ≤ Pt.lon x) :
    closedBall x 2 ⊆ {y | t - (u + 2) ≤ Pt.lon y} := by
  intro y hy
  have hh := (abs_le.mp ((lon_abs_le_dist y x).trans (mem_closedBall.mp hy))).1
  change t - (u + 2) ≤ Pt.lon y
  linarith

theorem cone_gradient_bound (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (hd : ∀ t, |deriv σ t| ≤ D) (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hK : ∀ i, occupiedLength γ (closedBall (C i) 2) ≤ K) (hK' : 0 ≤ K)
    (hγ : ConeArc t W L γ 0) (hW : 1 ≤ W) (hL : 0 < L) (hr : W ≤ u)
    (hJ : ∀ i ∈ J, t - u ≤ Pt.lon (C i)) (ν : WhiteNoiseConfig (Pt 2)) :
    ∑ i ∈ J, pathGradient f σ U γ ν i ^ 2 ≤
      (5 * L * u) * (D ^ 2 * K * ∫ y, f y ^ 2) := by
  have hp := zero_lt_one.trans_le hW
  have hp' := hp.trans_le hr
  have hh := cone_occupied_slab hγ hL.le hp.le (show 0 ≤ u + 2 by positivity)
  refine pathGradient_sq hf hσ hd hU hu hK hK'
    (measurableSet_le measurable_const Pt.continuous_lon.measurable)
    (by positivity) (hh.trans ?_) (fun i hi => recent_cell_subset (hJ i hi)) ν
  nlinarith only [mul_le_mul_of_nonneg_left (show u + 2 + 2*W ≤ 5*u by linarith) hL.le]

end FPP3
