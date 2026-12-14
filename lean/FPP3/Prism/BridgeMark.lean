module

public import FPP3.Prism.WeightedMean
public import FPP3.Prism.BridgeScore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Learning a bounded terminal quantity under a record tilt

The value at a state is its expected terminal value under the
likelihood of the record. Both this value and the score satisfy
the same two-step tower property after multiplying by the mass.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

noncomputable def bridgeMark (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (F : WhiteNoiseConfig (Pt 2) → ℝ) (w : WhiteNoiseConfig (Pt 2)) : ℝ :=
  weightedMean (normalVector ι) (terminalLikelihood U C A p q w)
    (fun y => F (bridgeNoise U C A p w y))

theorem measurable_bridgeMark (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (hf : Measurable F) :
    Measurable (bridgeMark U C A p q F) := by
  have hm : Measurable (Function.uncurry (fun w y =>
      q (bridgeNoise U C A p w y) * F (bridgeNoise U C A p w y))) :=
    (hq.1.mul hf).comp (measurable_bridgeNoise U C A p)
  exact hm.stronglyMeasurable.integral_prod_right.measurable.div
    (bridgeLikelihood_unit U C A p hq).1

theorem bridgeMark_bound (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (w : WhiteNoiseConfig (Pt 2)) :
    |bridgeMark U C A p q F w| ≤ L :=
  weightedMean_bound _ (terminalLikelihood_unit U C A p hq w)
    (hf.comp ((measurable_bridgeNoise U C A p).comp (measurable_prodMk_left (x := w)))) hL
    (fun _ => hb _)

theorem bridgeMark_weight (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (F : WhiteNoiseConfig (Pt 2) → ℝ) (w : WhiteNoiseConfig (Pt 2)) :
    bridgeLikelihood U C A p q w * bridgeMark U C A p q F w =
      ∫ y, q (bridgeNoise U C A p w y) * F (bridgeNoise U C A p w y) ∂normalVector ι :=
  weightedMean_mul _ (terminalLikelihood_unit U C A p hq w) _

theorem bridgeMark_tower (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hb : ∀ w, |F w| ≤ L) (w : WhiteNoiseConfig (Pt 2)) :
    (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) *
      bridgeMark U C A s q F (bridgeNoise U C A (bridgeStep p s) w x) ∂normalVector ι) =
      bridgeLikelihood U C A p q w * bridgeMark U C A p q F w := by
  let a := √(p-s) / √p
  let b := √s / √p
  have ha : √p * a = √(p-s) := mul_div_cancel₀ _ (by positivity)
  have hc : √p * b = √s := mul_div_cancel₀ _ (by positivity)
  have he := mixNormals_preserving ι (innovation_factors hp h hs.le ha hc)
  let G := fun y => F (bridgeNoise U C A p w y)
  have hm : Measurable G :=
    hf.comp ((measurable_bridgeNoise U C A p).comp (measurable_prodMk_left (x := w)))
  have hi : Integrable G (normalVector ι) := Integrable.of_bound hm.aestronglyMeasurable L
    (ae_of_all _ fun y => by rw [Real.norm_eq_abs]; exact hb _)
  have ht := terminalLikelihood_unit U C A p hq w
  have hj := likelihood_mul_integrable ht hi
  have hk := (he.integrable_comp hj.aestronglyMeasurable).mpr hj
  have hh := preserving_integral_real he (ht.1.mul hm)
  simp only [Function.comp_def,Function.uncurry] at hk hh
  simp only [Pi.mul_apply] at hh
  rw [normalPairLaw,integral_prod _ hk] at hh
  simp_rw [bridgeMark_weight U C A _ hq,bridgeNoise_comp hU C A hs' ha hc]
  exact hh

end FPP3
