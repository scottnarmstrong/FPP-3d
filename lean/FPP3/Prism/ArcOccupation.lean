module

public import FPP3.Prism.ConeRepair
public import IsotropicVariance.Paper.Proofs.Classical.Approximation
import Mathlib.Tactic.Linarith

/-!
# Local length estimates for nearly optimal restricted paths
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Paper.Proofs.Classical

namespace FPP3

noncomputable def occupiedLength (γ : RectifiableCurve (Pt 2)) (S : Set (Pt 2)) : ℝ :=
  γ.arcLengthMeasure.real {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S}

variable {γ : RectifiableCurve (Pt 2)} {d W L R a b ε u : ℝ} {y : Pt 2} {ρ : Pt 2 → ℝ}

theorem occupiedLength_bound {S : Set (Pt 2)} (hS : IsClosed S) (hR : 0 ≤ R)
    (h : ∀ l r, 0 ≤ l → l ≤ r → r ≤ 1 → γ.toFun l ∈ S → γ.toFun r ∈ S →
      γ.cumulativeLength r - γ.cumulativeLength l ≤ R) : occupiedLength γ S ≤ R := by
  by_cases hv : ∃ t ∈ Icc (0 : ℝ) 1, γ.toFun t ∈ S
  · obtain ⟨l, r, hl, hlr, hr, h₁, h₂, hh⟩ := exists_first_last_visit γ hS hv
    have hu : {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S} ⊆ Icc l r :=
      fun t ht => hh t ht.1 ht.2
    have hf : γ.arcLengthMeasure (Icc l r) ≠ ⊤ := by
      rw [γ.arcLengthMeasure_Icc]
      exact ENNReal.ofReal_ne_top
    unfold occupiedLength
    refine (measureReal_mono hu hf).trans ?_
    rw [measureReal_def, γ.arcLengthMeasure_Icc,
      ENNReal.toReal_ofReal (sub_nonneg.mpr (γ.monotone_cumulativeLength hlr))]
    exact h l r hl hlr hr h₁ h₂
  have he : {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S} = ∅ := by
    exact eq_empty_iff_forall_notMem.mpr fun t ht => hv ⟨t, ht.1, ht.2⟩
  rwa [occupiedLength, he, measureReal_empty]

theorem cone_occupied_slab (hγ : ConeArc d W L γ 0) (hL : 0 ≤ L)
    (hW : 0 ≤ W) (hu : 0 ≤ u) :
    occupiedLength γ {x | d - u ≤ Pt.lon x} ≤ L * (u + 2 * W) := by
  refine occupiedLength_bound (isClosed_le continuous_const Pt.continuous_lon)
    (by positivity) ?_
  intro l r hl hlr hr h₁ _
  have hh := (hγ l ⟨hl, hlr.trans hr⟩).2
  have he : d - Pt.lon (γ.toFun l) ≤ u := sub_le_comm.mp h₁
  have hlen := (γ.monotone_cumulativeLength hr).trans_eq (γ.cumulativeLength_of_one_le le_rfl)
  unfold remainingLength at hh
  linarith only [hh, hlen, mul_le_mul_of_nonneg_left he hL]

theorem cone_occupied_ball (hm : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hγ : ConePath W L y γ) (hnear : pathCost ρ γ ≤ conePrice W L ρ y + ε)
    (hε : 0 ≤ ε) (x : Pt 2) (hR : 0 ≤ R) :
    occupiedLength γ (closedBall x R) ≤ (2 * b * R + ε) / a := by
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  refine occupiedLength_bound isClosed_closedBall (by positivity) ?_
  intro l r hl hlr hr h₁ h₂
  have hd : dist (γ.toFun l) (γ.toFun r) ≤ R + R :=
    (dist_triangle_right _ _ x).trans (add_le_add (mem_closedBall.mp h₁) (mem_closedBall.mp h₂))
  rw [le_div_iff₀' ha]
  linarith only [cone_near_chord hm ha hb hγ hnear hl hlr hr,
    mul_le_mul_of_nonneg_left hd hb'.le]

end FPP3
