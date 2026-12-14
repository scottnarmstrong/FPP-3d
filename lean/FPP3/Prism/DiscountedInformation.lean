module

public import FPP3.Prism.BridgeInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite recursion for the entropy cost of Lipschitz tests

After observing half the remaining variance, the next test has
half the squared Lipschitz bound. Increasing the tilt by 4/3
discounts the tail entropy cost by 3/4. The last stage reveals all
remaining data at once.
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

noncomputable def discountedInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2)
    (A : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ) : ℕ → ℝ → WhiteNoiseConfig (Pt 2) → ℝ
  | 0, p => innovationInformation U C A p q
  | j+1, p => fun w => dyadicInformation U C A p q w + 3/4 *
      bridgeLikelihood U C A (halfBridge p) (discountedInformation U C A q j (p/2)) w

theorem measurable_bridgeLikelihood (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hm : Measurable q) :
    Measurable (bridgeLikelihood U C A p q) :=
  (hm.comp (measurable_bridgeNoise U C A p)).stronglyMeasurable.integral_prod_right'.measurable

theorem integrable_bridgeLikelihood (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hi : Integrable q μ) :
    Integrable (bridgeLikelihood U C A p q) μ :=
  (((bridgeNoise_preserving hμ hU C A hp hp').integrable_comp hi.aestronglyMeasurable).mpr
    hi).integral_prod_left

theorem bridgeLikelihood_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hm : Measurable q) (hi : Integrable q μ) :
    (∫ w, bridgeLikelihood U C A p q w ∂μ) = ∫ w, q w ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have he := bridgeNoise_preserving hμ hU C A hp hp'
  have hj := (he.integrable_comp hi.aestronglyMeasurable).mpr hi
  have hh := preserving_integral_real he hm
  simp only [Function.comp_def] at hj
  rw [integral_prod _ hj] at hh
  exact hh

theorem measurable_innovationInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) :
    Measurable (innovationInformation U C A p q) := by
  have hm := measurable_bridgeLikelihood U C A p hq.1
  have hh := measurable_bridgeLikelihood U C A p
    (show Measurable (fun x => q x * log (q x)) from hq.1.mul hq.1.log)
  exact hh.sub (hm.mul hm.log)

theorem measurable_discountedInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (j : ℕ) : Measurable (discountedInformation U C A q j p) := by
  induction j generalizing p with
  | zero => exact measurable_innovationInformation U C A p hq
  | succ j ih =>
    have hh := measurable_innovationInformation U C A (halfBridge p)
      (bridgeLikelihood_unit U C A (p/2) hq)
    exact hh.add (measurable_const.mul (measurable_bridgeLikelihood U C A (halfBridge p)
      (ih (p := p/2))))

theorem integrable_discountedInformation (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (j : ℕ) : Integrable (discountedInformation U C A q j p) μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  induction j generalizing p with
  | zero => exact integrable_innovationInformation U C A p hq
  | succ j ih =>
    have hh := halfBridge_bounds hp hp'
    have hj := integrable_innovationInformation (μ := μ) U C A (halfBridge p)
      (bridgeLikelihood_unit U C A (p/2) hq)
    have hi := ih (p := p/2) (by positivity : 0 ≤ p/2) (by linarith)
    exact hj.add ((integrable_bridgeLikelihood hμ hU C A hh.1 hh.2 hi).const_mul (3/4))

theorem discountedInformation_step (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : UnitLikelihood q) (j : ℕ) :
    (∫ w, discountedInformation U C A q (j+1) p w ∂μ) =
      bridgeInformation μ U C A (p/2) q - bridgeInformation μ U C A p q +
      3/4 * ∫ w, discountedInformation U C A q j (p/2) w ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hh := halfBridge_bounds hp hp'
  have hj : Integrable (dyadicInformation U C A p q) μ :=
    integrable_innovationInformation U C A (halfBridge p)
      (bridgeLikelihood_unit U C A (p/2) hq)
  have hi := integrable_discountedInformation hμ hU C A
    (by positivity : 0 ≤ p/2) (by linarith) hq j
  have hm := measurable_discountedInformation U C A (p/2) hq j
  simp only [discountedInformation]
  rw [integral_add hj
    ((integrable_bridgeLikelihood hμ hU C A hh.1 hh.2 hi).const_mul _),
    integral_const_mul,bridgeLikelihood_integral hμ hU C A hh.1 hh.2 hm hi,
    dyadicInformation_integral hμ hU C A hp hp' hq]

end FPP3
