module

public import FPP3.Prism.ArcOccupation
public import FPP3.Prism.CountablePaths
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A countable family of paths for the restricted price

The same family works for all continuous densities between the two
bounds. Each curve almost minimizes in at least one such density.
The resulting local length estimate is independent of the density at
which the family is later evaluated.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric

namespace FPP3

variable {W L a b ε : ℝ} {y : Pt 2}

theorem countable_cone_paths {Ω : Type*} [Nonempty Ω] (q : Ω → Pt 2 → ℝ)
    (hq : ∀ ω, Continuous (q ω)) (ha : 0 < a) (hb : ∀ ω z, a ≤ q ω z ∧ q ω z ≤ b)
    (hex : ∃ γ, ConePath W L y γ) (hε : 0 < ε) (he : ε ≤ 1) :
    ∃ γ : ℕ → RectifiableCurve (Pt 2),
      (∀ j, ConePath W L y (γ j)) ∧
      (∀ j x R, 0 ≤ R → occupiedLength (γ j) (closedBall x R) ≤ (2 * b * R + 1) / a) ∧
      ∀ ω, ∃ j, pathCost (q ω) (γ j) ≤ conePrice W L (q ω) y + ε := by
  let K := L * (Pt.lon y + 2 * W)
  have hK : 0 ≤ K := ENNReal.toReal_nonneg.trans (conePath_length hex.choose_spec)
  let B := closedBall (0 : Pt 2) K
  let : CompactSpace B := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  let qB (ω : Ω) : C(B, ℝ) := ⟨fun z => q ω z.val, (hq ω).comp continuous_subtype_val⟩
  let g := fun ω => (qB ω, conePrice W L (q ω) y)
  obtain ⟨v, hv⟩ := countable_range_net g
  choose γ hγ hc using fun j => conePrice_exists_near (q (v j)) hex (half_pos hε)
  refine ⟨γ, hγ, ?_, ?_⟩
  · intro j x R hR
    refine cone_occupied_ball (hq (v j)).measurable ha (hb _) (hγ j) ?_ zero_le_one x hR
    exact (hc j).le.trans (add_le_add le_rfl (by linarith))
  intro ω
  let δ := ε / 2 / (K + 1)
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨j, hj⟩ := hv ω δ hδ
  rw [Prod.dist_eq, max_lt_iff] at hj
  have hh (t) (ht : t ∈ Icc (0 : ℝ) 1) :
      q ω ((γ j).toFun t) ≤ q (v j) ((γ j).toFun t) + δ := by
    have ht' : (γ j).toFun t ∈ B := by
      have hh := path_point_le_length (γ j) ht
      rw [(hγ j).1] at hh
      exact hh.trans (conePath_length (hγ j))
    have hu := (ContinuousMap.dist_apply_le_dist (f := qB ω) (g := qB (v j))
      ⟨_, ht'⟩).trans hj.1.le
    rw [Real.dist_eq] at hu
    exact sub_le_iff_le_add'.mp (abs_le.mp hu).2
  have hprice : conePrice W L (q (v j)) y ≤ conePrice W L (q ω) y + δ := by
    have hu := hj.2.le
    rw [dist_comm, Real.dist_eq] at hu
    exact sub_le_iff_le_add'.mp (abs_le.mp hu).2
  have hcomp := pathCost_comparison (fun z => (hb (v j) z).2) hδ.le _ hh
  have hd : δ * (L * (Pt.lon y + 2 * W) + 1) = ε / 2 := div_mul_cancel₀ _ (by
    change K + 1 ≠ 0
    positivity)
  exact ⟨j, by linarith only [hcomp, hd, hc j, hprice,
    mul_le_mul_of_nonneg_left (conePath_length (hγ j)) hδ.le]⟩

theorem conePrice_countable_inf (ha : 0 < a) (hb : a ≤ b) (hex : ∃ γ, ConePath W L y γ) :
    ∃ γ : ℕ × ℕ → RectifiableCurve (Pt 2),
      (∀ j, ConePath W L y (γ j)) ∧
      (∀ j x R, 0 ≤ R → occupiedLength (γ j) (closedBall x R) ≤ (2 * b * R + 1) / a) ∧
      ∀ ρ : Pt 2 → ℝ, Continuous ρ → (∀ z, a ≤ ρ z ∧ ρ z ≤ b) →
        conePrice W L ρ y = ⨅ j, pathCost ρ (γ j) := by
  let Ω := {ρ : Pt 2 → ℝ // Continuous ρ ∧ ∀ z, a ≤ ρ z ∧ ρ z ≤ b}
  let : Nonempty Ω := ⟨⟨fun _ => a, continuous_const, fun _ => ⟨le_rfl, hb⟩⟩⟩
  choose Γ hγ hball hcost using fun k : ℕ =>
    countable_cone_paths (fun ω : Ω => ω.val) (fun ω => ω.property.1) ha
      (fun ω => ω.property.2) hex (show 0 < 1 / ((k : ℝ) + 1) by positivity)
      (by rw [div_le_one (by positivity)]; exact le_add_of_nonneg_left (Nat.cast_nonneg _))
  let γ := fun j : ℕ × ℕ => Γ j.1 j.2
  refine ⟨γ, fun j => hγ _ _, fun j => hball _ _, fun ρ hc hρ => le_antisymm ?_ ?_⟩
  · exact le_ciInf fun j => conePrice_le ρ (hγ j.1 j.2)
  have hbounded : BddBelow (Set.range fun j => pathCost ρ (γ j)) :=
    ⟨0, by rintro _ ⟨j, rfl⟩; exact ENNReal.toReal_nonneg⟩
  refine le_of_forall_pos_le_add fun δ hδ => ?_
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hδ
  obtain ⟨j, hj⟩ := hcost k ⟨ρ, hc, hρ⟩
  exact (ciInf_le hbounded (k, j)).trans (hj.trans (add_le_add le_rfl hk.le))

end FPP3
