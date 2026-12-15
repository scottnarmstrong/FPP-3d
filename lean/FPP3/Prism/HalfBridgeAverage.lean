module

public import FPP3.Prism.HalfBridgeGap
public import FPP3.Prism.CosineComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Switching from the current state to the older Gaussian observation
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}
variable {M L θ α t n : ℝ} {j k : ℕ}
variable {H : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    {g : WhiteNoiseConfig (Pt 2) → ι → ℝ} {τ : ℝ}


theorem half_bridge_average (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hm : Measurable (Function.uncurry H))
    (hb : ∀ w x, |H w x| ≤ M) :
    (∫ w, innovationGap U C A p q w (heatAverage (1/2) (H w)) ∂μ) =
      ∫ w, innovationGap U C A (p/2) q w
        (fun x => ∫ y, H (bridgeNoise U C A (bridgeStep p (p/2)) w y) x ∂normalVector ι) ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let W := WhiteNoiseConfig (Pt 2)
  let Z := ι → ℝ
  let T := stageSwitch U C A p (p/2)
  let R := μ.prod (normalVector ι)
  have he : p/2 ≤ p := by linarith only [hp]
  have hs : p/2 < 1 := by linarith only [hp']
  have hu : MeasurePreserving T R R := stageSwitch_preserving hμ hU C A hp' he hs
  have hv : Function.Involutive T := stageSwitch_involution hU C A hp' he hs
  let G := fun z : W × Z => innovationGap U C A (p/2) q z.1 (H (T z).1)
  have ht : Measurable (Function.uncurry (fun z : W × Z => H (T z).1)) :=
    hm.comp ((hu.measurable.fst.comp measurable_fst).prodMk measurable_snd)
  have hg : Measurable G := measurable_innovationGap_pair U C A (p/2) hq measurable_fst ht
  have hi : Integrable G R := bounded_innovationGap_integrable U C A (p/2) hq
    measurable_fst ht (fun _ _ => hb _ _)
  have hj : Integrable (G ∘ T) R := (hu.integrable_comp hg.aestronglyMeasurable).mpr hi
  have him (w) : Measurable (H w) := hm.comp measurable_prodMk_left
  calc
    _ = ∫ z, (G ∘ T) z ∂R := by
      rw [integral_prod _ hj]
      refine integral_congr_ae (ae_of_all _ fun w => ?_)
      refine (half_bridge_gap hU C A hp hp' hq w (him w)
        (bounded_integrable_real (him w) (hb w))).trans ?_
      refine integral_congr_ae (ae_of_all _ fun y => ?_)
      dsimp only [Function.comp_apply,G]
      rw [hv (w,y)]
      rfl
    _ = ∫ z, G z ∂R := preserving_integral_real hu hg
    _ = _ := by
      rw [integral_prod _ hi]
      refine integral_congr_ae (ae_of_all _ fun w => ?_)
      have hf : Measurable (Function.uncurry (fun y => H (T (w,y)).1)) :=
        measurable_pair_evaluation (f := fun z : W × Z => H (T z).1)
          (g := fun z : Z × Z => (w,z.1)) (h := Prod.snd) ht
          (measurable_const.prodMk measurable_fst) measurable_snd
      exact (likelihoodGap_average (Q := normalVector ι)
        (terminalLikelihood_unit U C A (p/2) hq w) hf (fun _ _ => hb _ _)).symm

end FPP3
