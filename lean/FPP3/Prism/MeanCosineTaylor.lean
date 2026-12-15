module

public import FPP3.Prism.MeanLossPair
public import FPP3.Prism.ColumnFreshLoss
public import FPP3.Prism.Telescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cosine Taylor estimates averaged over observations
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H Y : Ω → (ι → ℝ) → ℝ} {V : Ω → ι → ℝ}


theorem mean_cosine_taylor [IsProbabilityMeasure P]
    (hτ : 0 < τ) (hm' : Measurable (Function.uncurry Y))
    (hE : 0 ≤ E) (hl' : ∀ w, EuclideanLipSq E (Y w))
    (hm : Measurable (Function.uncurry H)) (hv : Measurable V)
    (hk : ∀ w, (∑ i, V w i^2) ≤ K) (hL : 0 ≤ L) (hl : ∀ w, EuclideanLipSq L (H w))
    (hb : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M)
    (he : ∀ w x, Y w x = normalLinear (V w) x + H w x) :
    |freshPower P Y 2 - meanCosine P Y τ -
      (∫ w, gaussianCorrection τ (∑ i, V w i^2) ∂P) - meanLossPair P H V τ| ≤
      4*meanLinearTail P H V τ + (2/τ^2)*freshPower P H 4 := by
  have hb' (w : Ω) : (∫ x, Y w x ∂normalVector ι)^2 ≤ M := by
    have hv' : MemLp (normalLinear (V w)) 2 (normalVector ι) := normal_projection_memLp _
    have hzero : (∫ x, normalLinear (V w) x ∂normalVector ι) = 0 := normal_projection_zero _
    simp_rw [he w]
    rw [integral_add (hv'.integrable (by norm_num)) ((euclideanLipSq_memLp hL (hl w)).integrable
      (by norm_num)),hzero,zero_add]
    exact hb w
  have hi := integrable_fresh_second (P := P) hm' hE hl' hb'
  have hj : Integrable (fun w => ∫ x, cosineTest τ (Y w x) ∂normalVector ι) P :=
    (integrable_cosineTest (P := P.prod (normalVector ι)) hm'.aemeasurable τ).integral_prod_left
  have hz : Measurable (fun w => ∑ i, V w i^2) :=
    Finset.measurable_sum _ fun i _ => ((measurable_pi_apply i).comp hv).pow_const _
  have hh := integrable_gaussianCorrection (μ := P) hτ hz.aemeasurable
    (ae_of_all _ fun w => ⟨Finset.sum_nonneg fun _ _ => sq_nonneg _,hk w⟩)
  have hc := integrable_normalLossPair (P := P) hτ hm hv hk hL hl hb
  have hx := (integrable_parametric_linearTail (P := P) hm hL hl hb hv τ).const_mul (4:ℝ)
  have hy := (integrable_fresh_fourth (P := P) hm hL hl hb).const_mul (2/τ^2)
  have hs : Integrable (fun w => (∫ x, Y w x ^ 2 ∂normalVector ι) -
      (∫ x, cosineTest τ (Y w x) ∂normalVector ι)) P := hi.sub hj
  have ht : Integrable (fun w => (∫ x, Y w x ^ 2 ∂normalVector ι) -
      (∫ x, cosineTest τ (Y w x) ∂normalVector ι) - gaussianCorrection τ (∑ i, V w i^2)) P :=
    hs.sub hh
  rw [freshPower,meanCosine,meanLossPair,meanLinearTail,freshPower,← integral_sub hi hj,
    ← integral_sub hs hh,← integral_sub ht hc,← integral_const_mul,← integral_const_mul,
    ← integral_add hx hy]
  exact abs_integral_le_integral_abs.trans (integral_mono (ht.sub hc).abs (hx.add hy) fun w =>
    normal_cosine_taylor hτ (euclideanLipSq_memLp hE (hl' w)) hL (hl w) (he w))

end FPP3
