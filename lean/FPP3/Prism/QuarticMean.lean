module

public import FPP3.Prism.CorrelationMeanDerivative
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common time parameter for all signed terms of a finite array
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {P : Measure Ω} [IsProbabilityMeasure P] {q F : Ω → (ι → ℝ) → ℝ}
    {L M R t h : ℝ}
variable {ι' : Type*} {f D : ι' → ℝ → ℝ}

theorem quartic_mean_value {f D : ℝ → ℝ} (hf : Continuous f)
    (hd : ∀ t ∈ Ioo (0:ℝ) 1, HasDerivAt f (D t) t) :
    ∃ r ∈ Ioo (0:ℝ) 1, f 1 - f 0 = 4*r^3*D (1-r^4) := by
  let g := fun r : ℝ => 1-r^4
  have he (r : ℝ) (hr : r ∈ Ioo (0:ℝ) 1) : g r ∈ Ioo (0:ℝ) 1 := by
    exact ⟨sub_pos.mpr (pow_lt_one₀ hr.1.le hr.2 (by decide)),
      sub_lt_self _ (pow_pos hr.1 _)⟩
  have hg (r : ℝ) : HasDerivAt g (-(4*r^3)) r := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub,mul_one,Pi.pow_apply,g] using
      (((hasDerivAt_id' r).pow 4).const_sub 1)
  have hh (r : ℝ) (hr : r ∈ Ioo (0:ℝ) 1) :=
    (hd _ (he r hr)).comp r (hg r)
  obtain ⟨r,hr,h⟩ := exists_hasDerivAt_eq_slope (f ∘ g) _ zero_lt_one
    (hf.comp (by unfold g; fun_prop)).continuousOn hh
  refine ⟨r,hr,?_⟩
  simp only [Function.comp_apply,g,one_pow,zero_pow (show 4 ≠ 0 by decide),
    sub_zero,sub_self,div_one] at h
  linarith only [h]

theorem quartic_sum_value (V : Finset ι')
    (hf : ∀ i ∈ V, Continuous (f i))
    (hd : ∀ i ∈ V, ∀ t ∈ Ioo (0:ℝ) 1, HasDerivAt (f i) (D i t) t) :
    ∃ r ∈ Ioo (0:ℝ) 1, (∑ i ∈ V, (f i 1 - f i 0)) =
      ∑ i ∈ V, 4*r^3*D i (1-r^4) := by
  obtain ⟨r,hr,he⟩ := quartic_mean_value (f := fun t => ∑ i ∈ V, f i t)
    (D := fun t => ∑ i ∈ V, D i t) (continuous_finsetSum V hf)
    (fun t ht => by
      rw [show (fun t => ∑ i ∈ V, f i t) = (∑ i ∈ V, f i) by ext; simp]
      exact HasDerivAt.sum (fun i hi => hd i hi t ht))
  refine ⟨r,hr,?_⟩
  rw [Finset.sum_sub_distrib,← Finset.mul_sum]
  exact he

theorem correlationMean_quartic (hq : Measurable (Function.uncurry q)) (hb : ∀ w x, |q w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hr : ∀ w x, |F w x| ≤ R)
    (hL : 0 ≤ L) (hl : ∀ w, EuclideanLipSq L (F w)) (P : Measure Ω) [IsProbabilityMeasure P] :
    ∃ r ∈ Ioo (0:ℝ) 1,
      (∫ w, likelihoodGap (normalVector ι) (q w) (F w) ∂P) =
      4*r^3*correlationRate P q F (1-r^4) := by
  rw [← correlationMean_gap hq hb hf hr]
  exact quartic_mean_value (continuous_correlationMean hq hb hf hr hL hl)
    (fun _ ht => correlationMean_hasDerivAt hq hb hf hr hL hl ht.1.le ht.2)

end FPP3
