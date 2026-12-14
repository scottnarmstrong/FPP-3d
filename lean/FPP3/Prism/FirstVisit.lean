module

public import FPP3.Prism.Selection
public import IsotropicVariance.Paper.Proofs.Classical.Approximation

/-!
# First and last visits of a continuous path to a depth

No selection argument is required for the visit times once a countably
valued path has been chosen. We use equality with the specified depth.
-/

@[expose] public section

open MeasureTheory IsotropicVariance Set
open IsotropicVariance.Paper.Proofs.Classical

namespace FPP3

variable {E : Type*} [MetricSpace E] {d : E → ℝ} {γ : RectifiableCurve E} {s t : ℝ}

noncomputable def firstDepth (d : E → ℝ) (γ : RectifiableCurve E) (s : ℝ) : ℝ :=
  sInf {t ∈ Icc (0 : ℝ) 1 | d (γ.toFun t) = s}

noncomputable def lastDepth (d : E → ℝ) (γ : RectifiableCurve E) (s : ℝ) : ℝ :=
  sSup {t ∈ Icc (0 : ℝ) 1 | d (γ.toFun t) = s}

noncomputable def crossingPoint (d : E → ℝ) (γ : RectifiableCurve E) (s : ℝ) : E :=
  γ.toFun (firstDepth d γ s)

theorem depth_visits (hd : Continuous d)
    (hs : s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1))) :
    firstDepth d γ s ∈ Icc (0 : ℝ) 1 ∧ lastDepth d γ s ∈ Icc (0 : ℝ) 1 ∧
    d (crossingPoint d γ s) = s ∧ d (γ.toFun (lastDepth d γ s)) = s ∧
    ∀ t ∈ Icc (0 : ℝ) 1, d (γ.toFun t) = s → firstDepth d γ s ≤ t ∧ t ≤ lastDepth d γ s := by
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc zero_le_one
    (hd.comp_continuousOn γ.continuousOn) hs
  obtain ⟨a, b, ha, hab, hb, hae, hbe, hbound⟩ :=
    exists_first_last_visit γ (isClosed_eq hd (continuous_const (y := s))) ⟨t, ht, he⟩
  let S := {t ∈ Icc (0 : ℝ) 1 | d (γ.toFun t) = s}
  have hmin : IsLeast S a := ⟨⟨⟨ha, hab.trans hb⟩, hae⟩, fun _ h => (hbound _ h.1 h.2).1⟩
  have hmax : IsGreatest S b := ⟨⟨⟨ha.trans hab, hb⟩, hbe⟩, fun _ h => (hbound _ h.1 h.2).2⟩
  unfold crossingPoint firstDepth lastDepth
  rw [hmin.csInf_eq, hmax.csSup_eq]
  exact ⟨hmin.1.1, hmax.1.1, hae, hbe, hbound⟩

theorem firstDepth_le_of_reached (hd : Continuous d)
    (hs : s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)))
    (ht : t ∈ Icc (0 : ℝ) 1) (h : s ≤ d (γ.toFun t)) : firstDepth d γ s ≤ t := by
  obtain ⟨u, hu, he⟩ := intermediate_value_Icc ht.1
    (hd.comp_continuousOn (γ.continuousOn.mono (Icc_subset_Icc le_rfl ht.2)))
    (show s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun t)) from ⟨hs.1, h⟩)
  exact ((depth_visits hd hs).2.2.2.2 u ⟨hu.1, hu.2.trans ht.2⟩ he).1.trans hu.2

theorem depth_le_before_first (hd : Continuous d)
    (hs : s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)))
    (ht : t ∈ Icc 0 (firstDepth d γ s)) : d (γ.toFun t) ≤ s := by
  have h := depth_visits hd hs
  rcases ht.2.eq_or_lt with he|hl
  · rw [he]
    exact h.2.2.1.le
  exact le_of_not_gt fun hh =>
    hl.not_ge (firstDepth_le_of_reached hd hs ⟨ht.1, ht.2.trans h.1.2⟩ hh.le)

theorem depth_ge_after_last (hd : Continuous d)
    (hs : s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)))
    (ht : t ∈ Icc (lastDepth d γ s) 1) : s ≤ d (γ.toFun t) := by
  have h := depth_visits hd hs
  rcases ht.1.eq_or_lt with he|hl
  · rw [← he]
    exact h.2.2.2.1.ge
  by_contra! hh
  obtain ⟨u, hu, he⟩ := intermediate_value_Icc ht.2
    (hd.comp_continuousOn (γ.continuousOn.mono (Icc_subset_Icc (h.2.1.1.trans ht.1) le_rfl)))
    (show s ∈ Icc (d (γ.toFun t)) (d (γ.toFun 1)) from ⟨hh.le, hs.2⟩)
  exact hl.not_ge (hu.1.trans
    ((h.2.2.2.2 u ⟨(h.2.1.1.trans ht.1).trans hu.1, hu.2⟩ he).2))

theorem firstDepth_mono (hd : Continuous d) :
    MonotoneOn (firstDepth d γ) (Icc (d (γ.toFun 0)) (d (γ.toFun 1))) := by
  intro s hs t ht hst
  have h := depth_visits hd ht
  exact firstDepth_le_of_reached hd hs h.1 (hst.trans_eq h.2.2.1.symm)

theorem crossing_dist_le (hd : Continuous d)
    (hs : s ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1)))
    (ht : t ∈ Icc (d (γ.toFun 0)) (d (γ.toFun 1))) (hst : s ≤ t) :
    dist (crossingPoint d γ s) (crossingPoint d γ t) ≤
      γ.cumulativeLength (firstDepth d γ t) - γ.cumulativeLength (firstDepth d γ s) :=
  dist_le_arc γ (depth_visits hd hs).1.1 (firstDepth_mono hd hs ht hst) (depth_visits hd ht).1.2

end FPP3
