module

public import FPP3.Prism.MarkEnergy
public import FPP3.Prism.WeightedSquare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Linear combinations of the drift and a bounded conditional mean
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
variable {F : WhiteNoiseConfig (Pt 2) → ℝ} {L : ℝ}

theorem bridgeScore_abs (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (A p : ℝ) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    |bridgeScore U C A p q w i| ≤ (∫ y : ι → ℝ, |y i| ∂normalVector ι) / √p := by
  have hh := terminalLikelihood_unit U C A p hq w
  have hi := normal_coordinate_integrable i
  rw [bridgeScore,normalFirst,abs_div,abs_of_nonneg (sqrt_nonneg _)]
  refine div_le_div_of_nonneg_right (abs_integral_le_integral_abs.trans ?_) (sqrt_nonneg _)
  refine integral_mono (likelihood_mul_integrable hh hi).abs hi.abs fun y => ?_
  simp only [abs_mul,abs_of_nonneg (hh.2 y).1]
  exact mul_le_of_le_one_left (abs_nonneg _) (hh.2 y).2

theorem bridgeDrift_tower (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q) (w : WhiteNoiseConfig (Pt 2)) (i : ι) :
    Integrable (fun x => bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) * bridgeDrift U C A s q (bridgeNoise U C A (bridgeStep p s) w x) i) (normalVector ι) ∧
    (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) * bridgeDrift U C A s q (bridgeNoise U C A (bridgeStep p s) w x) i ∂normalVector ι) =
      bridgeLikelihood U C A p q w * bridgeDrift U C A p q w i := by
  simp_rw [bridgeDrift_weight U C A _ hq]
  refine ⟨?_,bridgeScore_tower hU C A hp h hs hs' hq w i⟩
  have hh := (measurable_bridgeScore U C A s hq i).comp
    ((measurable_bridgeNoise U C A (bridgeStep p s)).comp (measurable_prodMk_left (x := w)))
  refine Integrable.of_bound hh.aestronglyMeasurable
    ((∫ y : ι → ℝ, |y i| ∂normalVector ι) / √s) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs]
  exact bridgeScore_abs U C A s hq _ i

theorem bridgeMark_step_integrable (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (A p s : ℝ) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (w : WhiteNoiseConfig (Pt 2)) :
    Integrable (fun x => bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) * bridgeMark U C A s q F (bridgeNoise U C A (bridgeStep p s) w x)) (normalVector ι) := by
  have hh := (measurable_bridgeNoise U C A (bridgeStep p s)).comp (measurable_prodMk_left (x := w))
  have hi := (measurable_bridgeMark U C A s hq hf).comp hh
  refine likelihood_mul_integrable (likelihood_preserving hh (bridgeLikelihood_unit U C A s hq)) ?_
  refine Integrable.of_bound hi.aestronglyMeasurable L (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs]
  exact bridgeMark_bound U C A s hq hf hL hb _

theorem bridgePair_tower (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (h : s ≤ p) (hs : 0 < s) (hs' : s < 1) (hq : UnitLikelihood q)
    (hf : Measurable F) (hL : 0 ≤ L) (hb : ∀ w, |F w| ≤ L) (w : WhiteNoiseConfig (Pt 2)) (i : ι) (a b : ℝ) :
    (∫ x, bridgeLikelihood U C A s q (bridgeNoise U C A (bridgeStep p s) w x) *
      (a * bridgeDrift U C A s q (bridgeNoise U C A (bridgeStep p s) w x) i +
        b * bridgeMark U C A s q F (bridgeNoise U C A (bridgeStep p s) w x)) ∂normalVector ι) =
      bridgeLikelihood U C A p q w * (a * bridgeDrift U C A p q w i + b * bridgeMark U C A p q F w) := by
  obtain ⟨hi,hh⟩ := bridgeDrift_tower hU C A hp h hs hs' hq w i
  exact weighted_pair_mean hi (bridgeMark_step_integrable U C A p s hq hf hL hb w)
    a b hh (bridgeMark_tower hU C A hp h hs hs' hq hf hb w)

end FPP3
