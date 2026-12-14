module

public import FPP3.Prism.PathCost
public import IsotropicVariance.Paper.Proofs.Profiles.Basic
import Mathlib.Tactic.Linarith

/-!
# Cutting a near-optimal curve and joining two candidate pieces
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper.Proofs Set
open scoped ENNReal

namespace FPP3

variable {m : ℕ} {a b s t ε : ℝ} {γ : RectifiableCurve (Pt m)}
  {x y : Pt m} {ρ : Pt m → ℝ}

theorem pathCost_split (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (γ : RectifiableCurve (Pt m)) (ht : t ∈ Icc (0 : ℝ) 1) :
    pathCost ρ (γ.subcurve 0 t le_rfl ht.1 ht.2) +
      pathCost ρ (γ.subcurve t 1 ht.1 ht.2 le_rfl) = pathCost ρ γ := by
  unfold pathCost
  rw [← ENNReal.toReal_add (pathCost_finite hb _) (pathCost_finite hb _),
    γ.cost_subcurve_add hm.ennreal_ofReal le_rfl ht.1 ht.2 le_rfl,
    Classical.cost_full_subcurve]

theorem pathCost_lower (ha : 0 ≤ a) (hab : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (γ : RectifiableCurve (Pt m)) :
    a * γ.length.toReal ≤ pathCost ρ γ := by
  have hh := ENNReal.toReal_mono (pathCost_finite (fun z => (hab z).2) γ)
    (γ.mul_length_le_cost (fun z => ENNReal.ofReal_le_ofReal (hab z).1))
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal ha] at hh
  exact hh

theorem nearCurve_split (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hε : 0 ≤ ε)
    (h0 : γ.toFun 0 = x) (h1 : γ.toFun 1 = y) (hγ : NearCurve ρ ε γ)
    (ht : t ∈ Icc (0 : ℝ) 1) :
    passageTime ρ x (γ.toFun t) + passageTime ρ (γ.toFun t) y ≤ passageTime ρ x y + ε := by
  have hL := passage_le_pathCost hb (γ.subcurve 0 t le_rfl ht.1 ht.2)
    ((γ.subcurve_start le_rfl ht.1 ht.2).trans h0) (γ.subcurve_end le_rfl ht.1 ht.2)
  have hR := passage_le_pathCost hb (γ.subcurve t 1 ht.1 ht.2 le_rfl)
    (γ.subcurve_start ht.1 ht.2 le_rfl) ((γ.subcurve_end ht.1 ht.2 le_rfl).trans h1)
  exact ((add_le_add hL hR).trans_eq (pathCost_split hm hb γ ht)).trans
    ((pathCost_near_iff hb hε γ h0 h1).mp hγ)

theorem subarc_cost_bound (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hε : 0 ≤ ε)
    (hγ : NearCurve ρ ε γ) (hs : 0 ≤ s) (hst : s ≤ t) (ht : t ≤ 1) :
    pathCost ρ (γ.subcurve s t hs hst ht) ≤ passageTime ρ (γ.toFun s) (γ.toFun t) + ε :=
  (pathCost_near_iff hb hε _ (γ.subcurve_start hs hst ht) (γ.subcurve_end hs hst ht)).mp
    (nearCurve_subarc hm hb hγ hs hst ht)

theorem prefix_cost_bound (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b)
    (hε : 0 ≤ ε) (h0 : γ.toFun 0 = x) (hγ : NearCurve ρ ε γ)
    (hs : s ∈ Icc (0 : ℝ) 1) (w : Pt m) :
    pathCost ρ (γ.subcurve 0 s le_rfl hs.1 hs.2) ≤
      passageTime ρ x w + b * dist w (γ.toFun s) + ε := by
  have hh := subarc_cost_bound hm hb hε hγ le_rfl hs.1 hs.2
  rw [h0] at hh
  exact hh.trans (add_le_add ((Profiles.passageTime_triangle hm hb x w _).trans
    (add_le_add le_rfl (Profiles.passageTime_le_mul_dist hb hb' _ _))) le_rfl)

theorem suffix_cost_bound (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b)
    (hε : 0 ≤ ε) (h0 : γ.toFun 0 = x) (h1 : γ.toFun 1 = y) (hγ : NearCurve ρ ε γ)
    (hs : s ∈ Icc (0 : ℝ) 1) (ht : t ∈ Icc (0 : ℝ) 1) :
    pathCost ρ (γ.subcurve s 1 hs.1 hs.2 le_rfl) ≤ passageTime ρ x y -
      passageTime ρ x (γ.toFun t) + b * dist (γ.toFun s) (γ.toFun t) + 2 * ε := by
  have hh := subarc_cost_bound hm hb hε hγ hs.1 hs.2 le_rfl
  rw [h1] at hh
  have hl := nearCurve_split hm hb hε h0 h1 hγ ht
  have hu := (Profiles.passageTime_triangle hm hb (γ.toFun s) (γ.toFun t) y).trans
    (add_le_add (Profiles.passageTime_le_mul_dist hb hb' _ _) le_rfl)
  linarith only [hh, hl, hu]

theorem passageTime_join (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b)
    (γ η : RectifiableCurve (Pt m)) (h0 : γ.toFun 0 = x) (h1 : η.toFun 1 = y) :
    passageTime ρ x y ≤ pathCost ρ γ + b * dist (γ.toFun 1) (η.toFun 0) + pathCost ρ η := by
  refine (Profiles.passageTime_triangle hm hb x (η.toFun 0) y).trans
    (add_le_add ?_ (passage_le_pathCost hb η rfl h1))
  exact (Profiles.passageTime_triangle hm hb x (γ.toFun 1) _).trans
    (add_le_add (passage_le_pathCost hb γ h0 rfl) (Profiles.passageTime_le_mul_dist hb hb' _ _))

end FPP3
