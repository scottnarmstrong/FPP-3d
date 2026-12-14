module

public import FPP3.Prism.PriceCuts
public import IsotropicVariance.Paper.Proofs.Bridge.Pullback
public import IsotropicVariance.Infra.TimeConstant.Isometry
public import IsotropicVariance.Infra.WhiteNoiseProps.Motion

/-!
# Covariance of a family of path costs under one rigid motion
-/

@[expose] public section

open MeasureTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.TimeConstant
open scoped Distributions

namespace FPP3

noncomputable def movedCurve (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (γ : RectifiableCurve (Pt 2)) :
    RectifiableCurve (Pt 2) :=
  mapCurve g.toIsometryEquiv γ

theorem movedCurve_apply (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (γ : RectifiableCurve (Pt 2)) (s : ℝ) :
    (movedCurve g γ).toFun s = g (γ.toFun s) := rfl

variable {ι : Type*} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {Γ : ι → RectifiableCurve (Pt 2)}

theorem moved_cost (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (ν : WhiteNoiseConfig (Pt 2)) (γ : RectifiableCurve (Pt 2)) :
    pathCost (convolutionDensity f σ (Bridge.whiteAct g ν)) (movedCurve g γ) =
      pathCost (convolutionDensity f σ ν) γ := by
  have he : (fun z => ENNReal.ofReal (convolutionDensity f σ (Bridge.whiteAct g ν) z)) ∘
      g.toIsometryEquiv = (fun z => ENNReal.ofReal (convolutionDensity f σ ν z)) := by
    funext z
    exact congrArg ENNReal.ofReal (Infra.Example.convolutionDensity_covariant f hrad σ g ν _
      (Bridge.isMovedBy_whiteAct g ν) z)
  rw [pathCost, movedCurve, cost_mapCurve, he, pathCost]

noncomputable def pathCosts (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Γ : ι → RectifiableCurve (Pt 2)) (ν : WhiteNoiseConfig (Pt 2)) (j : ι) : ℝ :=
  pathCost (convolutionDensity f σ ν) (Γ j)

theorem pathCosts_regional (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    {S : Set (Pt 2)} (hΓ : ∀ j, WithinNoise S (Γ j)) :
    Measurable[regionInfo S] (pathCosts f σ Γ) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact Measurable.of_eval fun j => regional_pathCost hs hc (Γ j) (hΓ j)

theorem pathCosts_law (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hc : Continuous σ) (g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2) (Γ : ι → RectifiableCurve (Pt 2)) :
    μ.map (pathCosts f σ Γ) = μ.map (pathCosts f σ (movedCurve g ∘ Γ)) := by
  let X := pathCosts f σ (movedCurve g ∘ Γ)
  have hX : Measurable X :=
    (pathCosts_regional (Γ := movedCurve g ∘ Γ) (S := univ) hs hc
      (fun _ _ _ => subset_univ _)).mono (regionInfo_le _) le_rfl
  have he : pathCosts f σ Γ = X ∘ Bridge.whiteAct g := by
    funext ν j
    exact (moved_cost hrad σ g ν (Γ j)).symm
  have hh : μ.map (Bridge.whiteAct g) = μ := by
    simpa only [Measure.map_id] using
      Infra.WhiteNoiseProps.rigidMotion_law_eq hμ g (Bridge.isMovedBy_whiteAct g)
  rw [he, ← Measure.map_map hX (Bridge.measurable_whiteAct g), hh]

end FPP3
