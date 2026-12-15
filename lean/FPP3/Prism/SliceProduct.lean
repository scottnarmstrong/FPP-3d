module

public import FPP3.Prism.IntegralApproximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The conditional correlation and its finite-dimensional first-order coefficient
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

noncomputable def sliceResponse (t h : ℝ) (F : (ι → ℝ) → ℝ) (z x : ι → ℝ) : ℝ :=
  (∫ v, F (√t • z + (h/√(1-t)) • x + √(1-t-(h/√(1-t))^2) • v) ∂normalVector ι)

noncomputable def sliceProduct (q F : (ι → ℝ) → ℝ) (t h : ℝ) (z : ι → ℝ) : ℝ :=
  ∫ x, normalSlice t q z x * sliceResponse t h F z x ∂normalVector ι

noncomputable def sliceFirstPair (q F : (ι → ℝ) → ℝ) (t : ℝ) (z : ι → ℝ) : ℝ :=
  ∑ i, normalFirst (normalSlice t q z) i * normalFirst (normalSlice t F z) i

theorem measurable_sliceResponse (hf : Measurable F) (t h : ℝ) :
    Measurable (Function.uncurry (sliceResponse t h F)) := by
  have hm : Measurable (fun z : (((ι → ℝ) × (ι → ℝ)) × (ι → ℝ)) =>
      F (√t • z.1.1 + (h/√(1-t)) • z.1.2 + √(1-t-(h/√(1-t))^2) • z.2)) :=
    hf.comp (by fun_prop)
  exact hm.stronglyMeasurable.integral_prod_right'.measurable

theorem sliceResponse_bound (hf : Measurable F) (hr : ∀ x, |F x| ≤ R)
    (t h : ℝ) (z x : ι → ℝ) :
    |sliceResponse t h F z x| ≤ R :=
  integral_abs_bounded (hf.comp (by fun_prop)) (fun _ => hr _)

theorem sliceProduct_integrable (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (t h : ℝ) (z : ι → ℝ) :
    Integrable (fun x => normalSlice t q z x * sliceResponse t h F z x) (normalVector ι) :=
  bounded_product_integrable
    ((measurable_normalSlice hq t).comp (measurable_prodMk_left (x := z))) (fun _ => hb _)
    ((measurable_sliceResponse hf t h).comp (measurable_prodMk_left (x := z)))
    (sliceResponse_bound hf hr t h z)

theorem sliceProduct_pair_integrable (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (t h : ℝ) :
    Integrable (fun z => normalSlice t q z.1 z.2 * sliceResponse t h F z.1 z.2)
      (normalPairLaw ι) :=
  bounded_product_integrable (measurable_normalSlice hq t) (fun _ => hb _)
    (measurable_sliceResponse hf t h) (fun z => sliceResponse_bound hf hr t h z.1 z.2)

theorem sliceProduct_average (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (ht : 0 ≤ t) (ht' : t < 1) (hh : |h| < 1-t) :
    normalCorrelation q F (t+h) = ∫ z, sliceProduct q F t h z ∂normalVector ι := by
  rw [normalCorrelation_perturb hq hb hf hr ht ht' hh]
  exact integral_prod _ (sliceProduct_pair_integrable hq hb hf hr t h)

theorem sliceProduct_zero (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (ht : 0 ≤ t) (ht' : t < 1) :
    normalCorrelation q F t = ∫ z, sliceProduct q F t 0 z ∂normalVector ι := by
  simpa only [add_zero] using sliceProduct_average hq hb hf hr ht ht'
    (show |(0:ℝ)| < 1-t by rw [abs_zero]; exact sub_pos.mpr ht')

end FPP3
