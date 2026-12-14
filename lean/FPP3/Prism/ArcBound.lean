module

public import FPP3.Prism.ResponseBound
public import FPP3.Prism.GradientUpper
import Mathlib.Tactic.Linarith

/-!
# An arclength bound for a simultaneous redraw

A uniform bound on the displacement of each coordinate suffices.
Only the occupied length of the region on which the integrand can
change enters the estimate.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {S : Set (Pt 2)} {C W L t u : ℝ}

theorem arcMean_abs_le_occupied {g : Pt 2 → ℝ} (hg : Continuous g) (hS : MeasurableSet S)
    (h : ∀ x, |g x| ≤ C) (hz : ∀ x ∉ S, g x = 0) :
    |arcMean γ g| ≤ C * occupiedLength γ S := by
  let A := {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S}
  have hA := arc_region_measurable γ hS
  have he : C * occupiedLength γ S =
      ∫ t, A.indicator (fun _ => C) t ∂γ.arcLengthMeasure := by
    rw [integral_indicator hA, setIntegral_const, smul_eq_mul, mul_comm]
    rfl
  rw [he]
  refine abs_integral_le_integral_abs.trans
    (integral_mono_ae (arc_continuous_integrable γ hg).abs ((integrable_const _).indicator hA) ?_)
  filter_upwards [γ.ae_mem_Icc] with t ht
  by_cases hx : γ.toFun t ∈ S
  · rw [indicator_of_mem (show t ∈ A from ⟨ht,hx⟩)]
    exact h _
  rw [indicator_of_notMem (show t ∉ A from fun ha => hx ha.2),hz _ hx,abs_zero]

theorem cone_recent_length (hγ : ConeArc t W L γ 0) (hW : 1 ≤ W)
    (hL : 0 < L) (hr : W ≤ u) :
    occupiedLength γ {y | t - (u+2) ≤ Pt.lon y} ≤ 5 * L * u := by
  have hp := zero_lt_one.trans_le hW
  have hp' := hp.trans_le hr
  refine (cone_occupied_slab hγ hL.le hp.le (show 0 ≤ u + 2 by positivity)).trans ?_
  nlinarith only [mul_le_mul_of_nonneg_left (show u + 2 + 2*W ≤ 5*u by linarith) hL.le]

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {v : BoxGrid M → ℝ}

theorem cellFamily_shift_off (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hv : ∀ i, v i ≠ 0 → closedBall (boxPoint s i) 2 ⊆ S) {x : Pt 2} (hx : x ∉ S) :
    fieldShift f U v x = 0 :=
  cellFamily_shift_zero hU hs hf fun i hi =>
    lt_of_not_ge fun h => hx (hv i hi (mem_closedBall.mpr h))

end FPP3
