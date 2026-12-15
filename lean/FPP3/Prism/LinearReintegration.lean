module

public import FPP3.Prism.IncrementLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Returning from a finite-coordinate Gaussian estimate to the observed law
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {X : Ω → (ι → ℝ) → Ω}
    {r : Ω → ℝ} {K α τ : ℝ} [IsProbabilityMeasure P]


theorem gaussian_reintegration (hX : MeasurePreserving (Function.uncurry X) (P.prod (normalVector ι)) P)
    (hf : Measurable f) (hi : Integrable f P) :
    Integrable (fun w => ∫ z, f (X w z) ∂normalVector ι) P ∧
    (∫ w, ∫ z, f (X w z) ∂normalVector ι ∂P) = ∫ w, f w ∂P := by
  have hh := (hX.integrable_comp hi.aestronglyMeasurable).mpr hi
  refine ⟨hh.integral_prod_left,?_⟩
  exact (integral_prod (f ∘ Function.uncurry X) hh).symm.trans (preserving_integral_real hX hf)

theorem linear_reintegration (hX : MeasurePreserving (Function.uncurry X) (P.prod (normalVector ι)) P)
    (hf : BoundedTest f) (hg : BoundedTest g) (hr : Measurable r) (hi : Integrable r P)
    (hh : BoundedTest h)
    (he : ∀ w, Integrable (fun z => r (X w z)) (normalVector ι) →
      |(∫ z, f (X w z) ∂normalVector ι)| ≤
      2/τ^2 * linearCharge K (α^2 * (∫ z, g (X w z) ∂normalVector ι))
        (∫ z, r (X w z) ∂normalVector ι) (∫ z, h (X w z) ∂normalVector ι)) :
    |(∫ w, f w ∂P)| ≤
      2/τ^2 * linearCharge K (α^2 * (∫ w, g w ∂P))
        (∫ w, r w ∂P) (∫ w, h w ∂P) := by
  obtain ⟨ha,ha'⟩ := gaussian_reintegration hX hf.1 (hf.moments _).integrable
  obtain ⟨hb,hb'⟩ := gaussian_reintegration hX hg.1 (hg.moments _).integrable
  obtain ⟨hc,hc'⟩ := gaussian_reintegration hX hr hi
  obtain ⟨hd,hd'⟩ := gaussian_reintegration hX hh.1 (hh.moments _).integrable
  have hs := (hX.integrable_comp hi.aestronglyMeasurable).mpr hi
  let A := fun w => 4*(steinCost*K^2)*K*(α^2*(∫ z, g (X w z) ∂normalVector ι))
  let B := fun w => 6*(steinCost*K^2)*K*(∫ z, r (X w z) ∂normalVector ι)
  let C := fun w => (14*(steinCost*K^2)+2)*(∫ z, h (X w z) ∂normalVector ι)
  have hA : Integrable A P := (hb.const_mul _).const_mul _
  have hB : Integrable B P := hc.const_mul _
  have hC : Integrable C P := hd.const_mul _
  have hAB : Integrable (fun w => A w + B w) P := hA.add hB
  have hABC : Integrable (fun w => A w + B w + C w) P := hAB.add hC
  have hhh := integral_mono_ae ha.abs (hABC.const_mul (2/τ^2)) (hs.prod_right_ae.mono he)
  rw [integral_const_mul,integral_add hAB hC,integral_add hA hB] at hhh
  unfold A B C at hhh
  rw [integral_const_mul,integral_const_mul,integral_const_mul,integral_const_mul,hb',hc',hd'] at hhh
  rw [← ha']
  exact abs_integral_le_integral_abs.trans hhh

end FPP3
