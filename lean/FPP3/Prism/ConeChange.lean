module

public import FPP3.Prism.ArcIntegral
public import FPP3.Prism.ConeVisit
import Mathlib.Tactic.Linarith

/-!
# Resampling errors at a cut

On the earlier competitor, only a controlled length can lie above
a given level. On the actual continuation, only a controlled length
can lie below it.
-/

public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper Set Metric
open IsotropicVariance.Infra.Curves

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {d W L c α u δ l r b : ℝ} {y : Pt 2}
  {ρ ρ' : Pt 2 → ℝ}

theorem localized_conePrice (hm : Measurable ρ) (hb : ∀ z, 0 ≤ ρ z ∧ ρ z ≤ b)
    (hm' : Measurable ρ') (hb' : ∀ z, 0 ≤ ρ' z ∧ ρ' z ≤ b)
    (hex : ∃ γ, ConePath W L y γ) (hL : 0 ≤ L) (hW : 0 ≤ W) (hu : 0 ≤ u) (hδ : 0 ≤ δ)
    (h : ∀ x, Pt.lon y - u ≤ Pt.lon x → ρ' x ≤ ρ x + δ)
    (h' : ∀ x, Pt.lon x < Pt.lon y - u → ρ' x ≤ ρ x) :
    conePrice W L ρ' y ≤ conePrice W L ρ y + δ * (L * (u + 2 * W)) := by
  rw [← sub_le_iff_le_add]
  refine le_conePrice hex fun γ hγ => sub_le_iff_le_add.mpr ?_
  have hS : MeasurableSet {x : Pt 2 | Pt.lon y - u ≤ Pt.lon x} :=
    (isClosed_le continuous_const Pt.continuous_lon).measurableSet
  have hh := localized_pathCost γ hm hb hm' hb' hS
    (fun t _ => h _) (fun t _ ht => h' _ (lt_of_not_ge ht))
  exact (conePrice_le ρ' hγ).trans (hh.trans (add_le_add le_rfl
    (mul_le_mul_of_nonneg_left (cone_occupied_slab hγ.2.2 hL hW hu) hδ)))

theorem aligned_occupied_before (hal : Aligned γ W c α) (hc : 0 < c) (hW : 0 ≤ W)
    (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) (hd : Pt.lon (γ.toFun l) = d) :
    occupiedLength (γ.subcurve l r hl hlr hr) {x | Pt.lon x ≤ d + u} ≤ max W (u / c) := by
  refine occupiedLength_bound (isClosed_le Pt.continuous_lon continuous_const)
    (hW.trans (le_max_left _ _)) ?_
  intro s t hs hst ht _ ht'
  have h₁ := subParam_mapsTo hlr (show s ∈ Icc (0 : ℝ) 1 from ⟨hs, hst.trans ht⟩)
  have h₂ := subParam_mapsTo hlr (show t ∈ Icc (0 : ℝ) 1 from ⟨hs.trans hst, ht⟩)
  rw [γ.cumulativeLength_subcurve hl hlr hr ⟨hs.trans hst, ht⟩,
    γ.cumulativeLength_subcurve hl hlr hr ⟨hs, hst.trans ht⟩]
  have hnon := sub_nonneg.mpr (γ.monotone_cumulativeLength h₁.1)
  refine (sub_le_self _ hnon).trans ?_
  rcases le_total (γ.cumulativeLength (subParam l r t) - γ.cumulativeLength l) W with h|h
  · exact h.trans (le_max_left _ _)
  have hh := (hal l _ hl h₂.1 (h₂.2.trans hr) h).1
  change Pt.lon (γ.toFun (subParam l r t)) ≤ d + u at ht'
  exact ((le_div_iff₀' hc).mpr (by linarith only [hh, hd, ht'])).trans (le_max_right _ _)

theorem localized_continuation (hal : Aligned γ W c α) (hc : 0 < c) (hW : 0 ≤ W)
    (hl : 0 ≤ l) (hlr : l ≤ r) (hr : r ≤ 1) (hd : Pt.lon (γ.toFun l) = d)
    (hm : Measurable ρ) (hb : ∀ z, 0 ≤ ρ z ∧ ρ z ≤ b)
    (hm' : Measurable ρ') (hb' : ∀ z, 0 ≤ ρ' z ∧ ρ' z ≤ b) (hδ : 0 ≤ δ)
    (h : ∀ x, Pt.lon x ≤ d + u → ρ' x ≤ ρ x + δ)
    (h' : ∀ x, d + u < Pt.lon x → ρ' x ≤ ρ x) :
    pathCost ρ' (γ.subcurve l r hl hlr hr) ≤
      pathCost ρ (γ.subcurve l r hl hlr hr) + δ * max W (u / c) := by
  have hS : MeasurableSet {x : Pt 2 | Pt.lon x ≤ d + u} :=
    (isClosed_le Pt.continuous_lon continuous_const).measurableSet
  refine (localized_pathCost _ hm hb hm' hb' hS
    (fun _ _ => h _) (fun _ _ ht => h' _ (lt_of_not_ge ht))).trans ?_
  exact add_le_add le_rfl (mul_le_mul_of_nonneg_left
    (aligned_occupied_before hal hc hW hl hlr hr hd) hδ)

end FPP3
