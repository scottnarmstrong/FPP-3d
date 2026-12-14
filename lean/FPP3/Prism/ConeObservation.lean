module

public import FPP3.Prism.ConeFamily
public import FPP3.Prism.PriceCuts
import Mathlib.Tactic.Linarith

/-!
# Where the restricted price is observed

A fixed ball cut at depth five past the target contains every unit
noise neighborhood for a path satisfying the cone restriction.
-/

@[expose] public section

open MeasureTheory TopologicalSpace IsotropicVariance IsotropicVariance.Paper Set Metric
open scoped Distributions

namespace FPP3

def coneRegion (W L : ℝ) (y : Pt 2) : Set (Pt 2) :=
  {z | Pt.lon z ≤ Pt.lon y + 5 ∧ ‖z‖ ≤ L * (Pt.lon y + 2 * W) + 1}

variable {γ : RectifiableCurve (Pt 2)} {W L a b : ℝ} {y : Pt 2}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}

theorem conePath_region (hγ : ConePath W L y γ) : WithinNoise (coneRegion W L y) γ := by
  intro t ht z hz
  have hh := (abs_le.mp ((lon_abs_le_dist z (γ.toFun t)).trans (mem_closedBall.mp hz))).2
  have hlen := (path_point_le_length γ ht).trans (conePath_length hγ)
  rw [hγ.1, dist_zero_right] at hlen
  have ht' := (hγ.2.2 _ ht).1
  refine ⟨by linarith, ?_⟩
  have hu := dist_triangle z (γ.toFun t) 0
  rw [dist_zero_right, dist_zero_right] at hu
  linarith only [hu, hlen, mem_closedBall.mp hz]

theorem conePrice_empty (h : ¬∃ γ, ConePath W L y γ) (ρ ρ' : Pt 2 → ℝ) :
    conePrice W L ρ y = conePrice W L ρ' y := by
  unfold conePrice
  exact iInf_congr fun γ => False.elim (h ⟨γ.val, γ.property⟩)

theorem conePrice_regional (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (W L : ℝ) (y : Pt 2) :
    Measurable[regionInfo (coneRegion W L y)]
      fun ν => conePrice W L (convolutionDensity f σ ν) y := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo (coneRegion W L y)
  by_cases hex : ∃ γ, ConePath W L y γ
  · obtain ⟨Γ, hΓ, _, hprice⟩ := conePrice_countable_inf ha ((hb 0).1.trans (hb 0).2) hex
    have hh ν := hprice (convolutionDensity f σ ν)
      (hc.comp (Infra.Example.continuous_convolution f hs ν)) (fun _ => hb _)
    simp_rw [hh]
    exact Measurable.iInf fun j => regional_pathCost hs hc (Γ j) (conePath_region (hΓ j))
  simp_rw [fun ν => conePrice_empty hex (convolutionDensity f σ ν) (fun _ => 0)]
  exact measurable_const

theorem conePrice_observed (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (W L : ℝ) (y : Pt 2) :
    Measurable[crossingInfo 1 (Pt.lon y) 12]
      fun ν => conePrice W L (convolutionDensity f σ ν) y := by
  refine (conePrice_regional hs hc ha hb W L y).mono (regionInfo_mono ?_) le_rfl
  intro z hz
  change 1 * Pt.lon z ≤ 1 * Pt.lon y + 12
  linarith only [hz.1]

end FPP3
