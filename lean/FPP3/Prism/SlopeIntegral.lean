module

public import FPP3.Prism.SlopeIntegrable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional slope comparison integrated over the observed experiment
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]
    {F : Ω → (ι → ℝ) → ℝ} {W v : Ω → ι → ℝ}
variable {B : Finset ι} {J : ℕ → Set ι} {m : ℕ} {S : Set ι}
    {E K θ ε : ℝ} {P : Measure Ω} [IsProbabilityMeasure P]
variable {q : Ω × (ι → ℝ) → ℝ} {M D : Ω → ℝ}

theorem integrated_slope_test (hq : UnitLikelihood q) (hM : UnitLikelihood M)
    (ht : ∀ z, (∫ x, q (z,x) ∂normalVector ι) = M z)
    (hi : Integrable D P)
    (hd : ∀ z, weightedExposure (projectedEntropy J (remainingSchedule m)
      (fun x => q (z,x))) = D z)
    (hJ : ∀ l, J l ⊆ J (l+1)) (hf : Measurable (Function.uncurry F)) (hw : Measurable W)
    (hF : ∀ z, DisplacementProfile E K m S J (F z))
    (hB : ∀ i ∈ B, i ∉ S) (hW : ∀ z, (∑ i ∈ B, W z i^2) ≤ 4*E)
    (hc : SlopeChoice E K θ ε) :
    ε/2 * (∫ z, M z * slopeError B (F z) (W z) ∂P) +
      (∑ i, ∫ z, M z * W z i * slopeProbe B (F z) (W z) ε i ∂P) ≤
      (∫ z, q z * penalizedDisplacement K (F z.1) (slopeProbe B (F z.1) (W z.1) ε) z.2 ∂P.prod (normalVector ι)) +
      (∫ z, D z ∂P)/θ := by
  have he := (integrable_slopeError (P := P) hM hf hw hF hB hW).const_mul (ε/2)
  have hh (i : ι) (_ : i ∈ Finset.univ) :=
    integrable_slopeProduct (P := P) hM hf hw hF hB hW hc i
  have hj := integrable_slopeDisplacement (P := P) hq hf hw hF hB hW hc
  rw [← integral_const_mul,← integral_finsetSum _ hh,
    ← integral_add he (integrable_finsetSum _ hh),
    integral_prod _ hj,← integral_div,← integral_add hj.integral_prod_left (hi.div_const θ)]
  refine integral_mono (he.add (integrable_finsetSum _ hh))
    (hj.integral_prod_left.add (hi.div_const θ)) ?_
  intro z
  have hq' : UnitLikelihood (fun x => q (z,x)) :=
    ⟨hq.1.comp (measurable_prodMk_left (x := z)),fun x => hq.2 (z,x)⟩
  have hz := slope_test hJ hq' (hF z) hB (hW z) hc
  rw [ht z,hd z,Finset.mul_sum] at hz
  simp only [← mul_assoc] at hz ⊢
  exact hz

end FPP3
