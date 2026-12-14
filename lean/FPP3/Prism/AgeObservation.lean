module

public import FPP3.Prism.RefreshShift
public import FPP3.Prism.ResponseBound
public import FPP3.Prism.AgeStrip
import Mathlib.Tactic.Linarith

/-!
# An observation with a depth cutoff

Coordinates through the cutoff have remaining variance p, the others
are known. The inequality includes equality at the cutoff, matching
the convention that the upper age of an observed strip is excluded.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*}

noncomputable def cutLeft (C : ι → Pt 2) (p d : ℝ) (i : ι) : ℝ :=
  if Pt.lon (C i) ≤ d then √(1-p) else 1

noncomputable def cutRight (C : ι → Pt 2) (p d : ℝ) (i : ι) : ℝ :=
  if Pt.lon (C i) ≤ d then √p else 0

noncomputable def cutVector (C : ι → Pt 2) (p d : ℝ) (X Z Y : ι → ℝ) : ι → ℝ :=
  refreshVector (cutLeft C p d) (cutRight C p d) X Z Y

variable {C : ι → Pt 2} {d e t p : ℝ} {i : ι}

theorem cut_unit (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1) (d : ℝ) (i : ι) :
    cutLeft C p d i ^ 2 + cutRight C p d i ^ 2 = 1 := by
  by_cases h : Pt.lon (C i) ≤ d
  · simp only [cutLeft, cutRight, h, ↓reduceIte, sq_sqrt hp, sq_sqrt (sub_nonneg.mpr hp')]
    exact sub_add_cancel _ _
  simp [cutLeft,cutRight,h]

theorem cut_observed {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1) (hd : d ≤ t + 10) (p : ℝ) :
    ObservedIn U (cutLeft C p d) (cutRight C p d) (planePast 1 (1 * t + 12)) := by
  intro i
  by_cases h : Pt.lon (C i) ≤ d
  · left
    intro x hx
    have hh := (abs_le.mp ((lon_abs_le_dist x (C i)).trans (mem_closedBall.mp (hu i hx)))).2
    change 1 * Pt.lon x ≤ 1 * t + 12
    linarith
  right
  simp [cutLeft,cutRight,h]

theorem cutVector_known (h : d < Pt.lon (C i)) (p : ℝ) (X Z Y : ι → ℝ) :
    cutVector C p d X Z Y i = 0 := by
  simp [cutVector,refreshVector,cutLeft,cutRight,not_le.mpr h]

theorem cutVector_common (h : Pt.lon (C i) ≤ d) (h' : Pt.lon (C i) ≤ e)
    (p : ℝ) (X Z Y : ι → ℝ) : cutVector C p d X Z Y i = cutVector C p e X Z Y i := by
  simp [cutVector,refreshVector,cutLeft,cutRight,h,h']

theorem cutVector_bound (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1) (d : ℝ)
    {X Z Y : ι → ℝ} {D : ℝ} (hD : 0 ≤ D)
    (hX : ∀ i, |X i| ≤ D) (hZ : ∀ i, |Z i| ≤ D) (hY : ∀ i, |Y i| ≤ D) (i : ι) :
    |cutVector C p d X Z Y i| ≤ 3 * √p * D := by
  refine (refreshVector_bound (cut_unit C hp hp' d) hX hZ hY i).trans ?_
  by_cases h : Pt.lon (C i) ≤ d
  · simp [cutRight,h,abs_of_nonneg (sqrt_nonneg p)]
  simp [cutRight,h]
  positivity

end FPP3
