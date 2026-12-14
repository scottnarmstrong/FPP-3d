module

public import FPP3.Prism.ConeSegment
import Mathlib.Tactic.Linarith

/-!
# Arrival price restricted by the cone

We work with the infimum and arbitrarily accurate competitors. No
choice of a minimizing path in a random environment is needed.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

noncomputable def conePrice (W L : ℝ) (ρ : Pt 2 → ℝ) (y : Pt 2) : ℝ :=
  ⨅ γ : {γ // ConePath W L y γ}, pathCost ρ γ.val

variable {γ δ : RectifiableCurve (Pt 2)} {W L b ε : ℝ} {x y : Pt 2} {ρ : Pt 2 → ℝ}

theorem conePrice_le (ρ : Pt 2 → ℝ) (hγ : ConePath W L y γ) :
    conePrice W L ρ y ≤ pathCost ρ γ := by
  refine ciInf_le (f := fun η : {η // ConePath W L y η} => pathCost ρ η.val)
    ?_ (⟨γ, hγ⟩ : {η // ConePath W L y η})
  exact ⟨0, by rintro _ ⟨η, rfl⟩; exact ENNReal.toReal_nonneg⟩

theorem le_conePrice (hex : ∃ γ, ConePath W L y γ) {r : ℝ}
    (h : ∀ γ, ConePath W L y γ → r ≤ pathCost ρ γ) : r ≤ conePrice W L ρ y := by
  let : Nonempty {γ // ConePath W L y γ} := ⟨⟨hex.choose, hex.choose_spec⟩⟩
  exact le_ciInf fun γ => h _ γ.property

theorem passageTime_le_conePrice (hb : ∀ z, ρ z ≤ b) (hex : ∃ γ, ConePath W L y γ) :
    passageTime ρ 0 y ≤ conePrice W L ρ y :=
  le_conePrice hex (fun γ hγ => passage_le_pathCost hb γ hγ.1 hγ.2.1)

theorem conePrice_exists_near (ρ : Pt 2 → ℝ) (hex : ∃ γ, ConePath W L y γ)
    (hε : 0 < ε) :
    ∃ γ, ConePath W L y γ ∧ pathCost ρ γ < conePrice W L ρ y + ε := by
  by_contra! h
  exact (not_le_of_gt (lt_add_of_pos_right (conePrice W L ρ y) hε)) (le_conePrice hex h)

theorem conePrice_extend (hm : Measurable ρ) (hb : ∀ z, ρ z ≤ b)
    (hex : ∃ γ, ConePath W L x γ) (h0 : δ.toFun 0 = x) (h1 : δ.toFun 1 = y)
    (hd : Pt.lon x ≤ Pt.lon y) (hl : δ.length.toReal ≤ L * (Pt.lon y - Pt.lon x))
    (hδ : ConeArc (Pt.lon y) W L δ 0) :
    conePrice W L ρ y ≤ conePrice W L ρ x + pathCost ρ δ := by
  rw [← sub_le_iff_le_add]
  refine le_conePrice hex fun γ hγ => ?_
  have hh := conePrice_le ρ (conePath_extend hγ h0 h1 hd hl hδ)
  rwa [concat_cost hm hb, ← sub_le_iff_le_add] at hh

end FPP3
