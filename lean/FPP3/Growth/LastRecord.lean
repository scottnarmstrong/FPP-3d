module

public import FPP3.Slow.LongAlternative

/-!
# Locating the last high record before a small observation
-/

public section

open Set Filter

namespace FPP3

variable {Q F : ℝ → ℝ} {ρ α B D c : ℝ}

theorem last_record_of_failure (hc : ContinuousOn Q (Ici 1))
    (hQ : ∀ t, 1 ≤ t → 1 ≤ Q t) (hρα : ρ ≤ α)
    (ht : Tendsto (powerRatio Q ρ) atTop atTop)
    (hB : 1 ≤ B)
    (hgain : ∀ u, PowerRecord Q ρ u → B ≤ powerRatio Q ρ u →
      ¬ ∀ t ∈ Icc u (D*u), powerRatio Q α t ≤ 2 * powerRatio Q α u)
    (hc' : 0 < c)
    (hbad : ¬ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n →
      ∀ t ∈ Icc 1 n, c * powerRatio Q α t * n^α ≤ F n) :
    ∀ A : ℝ, ∃ u n,
      PowerRecord Q α u ∧ A ≤ powerRatio Q α u ∧ u ≤ n ∧ n < D*u ∧
      F n ≤ c * powerRatio Q α u * n^α ∧
      ∀ t ∈ Icc 1 n, powerRatio Q α t ≤ powerRatio Q α u := by
  have hn : ¬ BddAbove (powerRatio Q α '' Ici 1) := by
    intro hb
    obtain ⟨u,hu,hA,hf⟩ :=
      longRecords_of_bounded hc hQ hρα ht hb (max B D) (hB.trans (le_max_left _ _))
    apply hgain u hu ((le_max_left B D).trans hA)
    intro v hv
    exact hf _ ⟨hv.1,hv.2.trans (mul_le_mul_of_nonneg_right (le_max_right _ _)
      (zero_le_one.trans hu.1))⟩
  intro A
  obtain ⟨_,⟨t,ht',rfl⟩,ht''⟩ := not_bddAbove_iff.mp hn (max B A)
  push Not at hbad
  obtain ⟨n,hn',s,hs,hb⟩ := hbad t ht'
  have hn₁ := le_trans (show 1 ≤ t from ht') hn'
  obtain ⟨u,hu,hh⟩ := powerRatio_peak hc α le_rfl hn₁
  have hrec : PowerRecord Q α u :=
    ⟨hu.1,fun r h => hh r ⟨h.1,h.2.trans hu.2⟩⟩
  have hp := hQ u hu.1
  obtain ⟨he,hg⟩ := max_le_iff.mp (ht''.le.trans (hh t ⟨ht',hn'⟩))
  refine ⟨u,n,hrec,hg,hu.2,lt_of_not_ge ?_,hb.le.trans ?_,hh⟩
  · intro h
    apply hgain u (hrec.weaken hp hρα) (he.trans (powerRatio_lower hp hu.1 hρα))
    intro v hv
    exact (hh v ⟨hu.1.trans hv.1,hv.2.trans h⟩).trans
      (by linarith only [powerRatio_pos hp hu.1 α])
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (hh s hs) hc'.le)
    (Real.rpow_pos_of_pos (zero_lt_one.trans_le hn₁) _).le

end FPP3
