module

public import FPP3.Prism.TestExpectations
public import FPP3.Prism.GaussianTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Additivity for two bounded cosine tests on a selected record
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {S : Set (Pt 2)} {β : Type*} [Fintype β] {D : WhiteNoiseConfig (Pt 2) → β}
  {L t : ℝ}
variable {τ : ℝ} {F G : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}

theorem selected_cosine_integrable (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i})
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hF : ∀ i, Measurable (Function.uncurry (F i))) (τ : ℝ) :
    Integrable (fun z => exposureTest U C A p (fun w y => cosineTest τ (F (D z.1) w y)) z)
      (μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he := integrable_selected_observation (F := fun i w y => cosineTest τ (F i w y))
    hμ hU hd C A hp hp' (fun i => integrable_cosineTest (hF i).aemeasurable τ)
  exact he.1.sub he.2

theorem selected_cosine_split (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i})
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hF : ∀ i, Measurable (Function.uncurry (F i)))
    (hG : ∀ i, Measurable (Function.uncurry (G i))) (τ : ℝ) :
    (∫ z, exposureTest U C A p (fun w y =>
      cosineTest τ (F (D z.1) w y) - cosineTest τ (G (D z.1) w y)) z ∂μ.prod (normalVector ι)) =
      (∫ z, exposureTest U C A p (fun w y => cosineTest τ (F (D z.1) w y)) z ∂μ.prod (normalVector ι)) -
      (∫ z, exposureTest U C A p (fun w y => cosineTest τ (G (D z.1) w y)) z ∂μ.prod (normalVector ι)) := by
  rw [← integral_sub (selected_cosine_integrable hμ hU hd C A hp hp' hF τ)
    (selected_cosine_integrable hμ hU hd C A hp hp' hG τ)]
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  let w := bridgeNoise U C A p z.1 z.2
  have hf : Measurable (F (D z.1) w) := (hF _).comp measurable_prodMk_left
  have hg : Measurable (G (D z.1) w) := (hG _).comp measurable_prodMk_left
  dsimp only [exposureTest]
  unfold w at hf hg
  rw [integral_sub (integrable_cosineTest hf.aemeasurable τ)
    (integrable_cosineTest hg.aemeasurable τ)]
  ring

end FPP3
