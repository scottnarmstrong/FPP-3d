module

public import FPP3.Braids.DoubledMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Propagation from short steps to arbitrary compact duration ranges
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}

theorem doubleStep_surjective (i : RationalStep) :
    ∃ j : RationalStep, doubleStep j = i := by
  let j := rationalStep i.val.1 ((i.val.1+i.val.2)/2) (by linarith only [i.property])
  refine ⟨j,Subtype.ext (Prod.ext rfl ?_)⟩
  change (i.val.1+i.val.2)/2 + ((i.val.1+i.val.2)/2 - i.val.1) = i.val.2
  ring

def UniformCellBound (ρ s t r R K : ℝ) : Prop :=
  ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
    ∀ i, stepSize i ∈ Icc s t → CellBound ν i r R K

theorem UniformCellBound.double (h : UniformCellBound ρ s t r R K)
    (hs : 0 < s) (hr : 0 < r) (hR : 0 < R) :
    UniformCellBound ρ (2*s) (2*t) r R (doubleMoment r s t R K) := by
  intro ν hν i hi
  obtain ⟨j,rfl⟩ := doubleStep_surjective i
  rw [doubleStep_size,nextStep_size] at hi
  have hh : stepSize j ∈ Icc s t := by
    exact ⟨by linarith only [hi.1],by linarith only [hi.2]⟩
  exact double_cell_bound hν hs hr hR hh.1 hh.2 (h _ hν _ hh)
    (h _ hν _ (by rw [nextStep_size]; exact hh))

theorem UniformCellBound.expand (hs : 0 < s) (hr : 0 < r) (hR : 0 < R)
    (h : UniformCellBound ρ (s*dyadicSize n) (t*dyadicSize n) r R K) :
    ∃ K', UniformCellBound ρ s t r R K' := by
  induction n generalizing K with
  | zero =>
    refine ⟨K,?_⟩
    simpa [dyadicSize] using h
  | succ n ih =>
    have hh := h.double (mul_pos hs (dyadicSize_pos _)) hr hR
    rw [dyadicSize_half,show 2*(s*(dyadicSize n/2)) = s*dyadicSize n by ring,
      show 2*(t*(dyadicSize n/2)) = t*dyadicSize n by ring] at hh
    exact ih hh

theorem radius_uniform_moment (hρ : 0 < ρ) (hr : ρ ≤ 1) (hs : 0 < s) (_ht : 0 < t)
    (hR : 0 < R) : ∃ r : ℝ, 0 < r ∧ ∃ K : ℝ, UniformCellBound ρ s t r R K := by
  have he : Tendsto (fun n => t*dyadicSize n) atTop (𝓝 0) := by
    simpa only [mul_zero] using dyadicSize_tendsto.const_mul t
  have hf : Tendsto (fun n => R * (2*(600*dyadicSeries ρ*(t*dyadicSize n)^ρ)))
      atTop (𝓝 0) := by
    have hh := he.rpow_const (Or.inr hρ.le)
    simpa only [Real.zero_rpow hρ.ne',mul_zero] using
      ((hh.const_mul (600*dyadicSeries ρ)).const_mul 2).const_mul R
  obtain ⟨n,h₁,h₂⟩ := ((he.eventually (gt_mem_nhds (by norm_num : (0:ℝ) < 1/2))).and
    (hf.eventually (gt_mem_nhds zero_lt_one))).exists
  have h₀ := scaleRadius_pos (mul_pos hs (dyadicSize_pos n)) ρ
  refine ⟨_,h₀,UniformCellBound.expand (n := n) (K := tailMoment 20004) hs h₀ hR ?_⟩
  intro ν hν i hi
  refine short_cell_bound hν hρ hr hR (hi.2.trans (le_of_lt h₁)) h₀
    (Real.rpow_le_rpow (mul_pos hs (dyadicSize_pos n)).le hi.1 (by positivity)) ?_
  have h₃ := zero_lt_one.trans_le (dyadicSeries_one hρ)
  have he' := Real.rpow_le_rpow (stepSize_pos i).le hi.2 hρ.le
  exact (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left he' (by positivity : 0 ≤ 600*dyadicSeries ρ))
    (by norm_num : (0:ℝ) ≤ 2)) hR.le).trans (le_of_lt h₂)

end FPP3
