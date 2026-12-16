module

public import FPP3.Slow.PowerRecords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A long future window or a peak comparable to the failing distance
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Q : ℝ → ℝ} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

theorem longRecords_of_bounded (hc : ContinuousOn Q (Ici 1))
    (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t) (hρα : ρ ≤ α)
    (ht : Tendsto (powerRatio Q ρ) atTop atTop)
    (hb : BddAbove (powerRatio Q α '' Ici 1)) :
    LongRecords Q ρ α := by
  intro A hA
  obtain ⟨n,hn,hh⟩ := ((eventually_ge_atTop (1:ℝ)).and
    (ht.eventually (eventually_ge_atTop A))).exists
  obtain ⟨m,hm,hmax⟩ := powerRatio_peak hc ρ le_rfl hn
  have hm' : PowerRecord Q ρ m :=
    ⟨hm.1,fun t h => hmax t ⟨h.1,h.2.trans hm.2⟩⟩
  have hM : A ≤ powerRatio Q ρ m := hh.trans (hmax _ (right_mem_Icc.mpr hn))
  let S := powerRatio Q α '' Ici m
  have hs : BddAbove S := hb.mono (Set.image_mono (Ici_subset_Ici.mpr hm.1))
  have hv : powerRatio Q α m ∈ S := mem_image_of_mem _ (mem_Ici.mpr le_rfl)
  have hp := (powerRatio_pos (hQ m hm.1) hm.1 α).trans_le (le_csSup hs hv)
  obtain ⟨_,⟨t,ht',rfl⟩,ht''⟩ := exists_lt_of_lt_csSup ⟨_,hv⟩ (half_lt_self hp)
  obtain ⟨u,hu,hu'⟩ := powerRatio_peak hc α hm.1 ht'
  have hu₁ := hm.1.trans hu.1
  have hr := hm'.extend (hQ u hu₁) hu.1 hρα
    (fun s h => hu' s ⟨h.1,h.2.trans hu.2⟩)
  refine ⟨u,hr,hM.trans (hr.2 m ⟨hm.1,hu.1⟩),?_⟩
  intro v hv'
  have hp' := ht''.trans_le (hu' t (right_mem_Icc.mpr ht'))
  exact (le_csSup hs (mem_image_of_mem _ (mem_Ici.mpr (hu.1.trans hv'.1)))).trans
    (by linarith only [hp'])

theorem power_peak_near_subsequence {B : ℝ → Prop}
    (hc : ContinuousOn Q (Ici 1)) (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t) (hρα : ρ ≤ α)
    (ht : Tendsto (powerRatio Q ρ) atTop atTop)
    (hbad : ∀ N : ℝ, 1 ≤ N → ∃ n, N ≤ n ∧ B n)
    (hfail : ¬ LongRecords Q ρ α) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ A : ℝ, D ≤ A → ∃ u n,
      PowerRecord Q α u ∧ A ≤ powerRatio Q α u ∧ u ≤ n ∧ n < D*u ∧ B n ∧
      ∀ t ∈ Icc 1 n, powerRatio Q α t ≤ powerRatio Q α u := by
  have hn : ¬ BddAbove (powerRatio Q α '' Ici 1) :=
    fun hb => hfail (longRecords_of_bounded hc hQ hρα ht hb)
  unfold LongRecords at hfail
  obtain ⟨D,hD⟩ := not_forall.mp hfail
  obtain ⟨hD,h₀⟩ := not_imp.mp hD
  refine ⟨D,hD,?_⟩
  intro A hA
  obtain ⟨_,⟨t,ht',rfl⟩,ht''⟩ := not_bddAbove_iff.mp hn A
  obtain ⟨n,hn',hb⟩ := hbad t ht'
  have hn₁ := le_trans (show 1 ≤ t from ht') hn'
  obtain ⟨u,hu,hh⟩ := powerRatio_peak hc α le_rfl hn₁
  have hr : PowerRecord Q α u :=
    ⟨hu.1,fun r h => hh r ⟨h.1,h.2.trans hu.2⟩⟩
  have hp := hQ u hu.1
  have he := ht''.le.trans (hh t ⟨ht',hn'⟩)
  refine ⟨u,n,hr,he,hu.2,lt_of_not_ge ?_,hb,hh⟩
  intro h
  refine h₀ ⟨u,hr.weaken hp hρα,hA.trans (he.trans (powerRatio_lower hp hu.1 hρα)),?_⟩
  intro v hv
  exact (hh v ⟨hu.1.trans hv.1,hv.2.trans h⟩).trans
    (by linarith only [powerRatio_pos hp hu.1 α])

end FPP3
