module

public import FPP3.Prism.SliceError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exact Gaussian correlation derivative without pathwise differentiation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

theorem hasDerivAt_of_quadratic_bound {f : ℝ → ℝ} {a D K : ℝ} (ha : 0 < a)
    (hf : ∀ h, |h| < a → |f (t+h) - f t - h*D| ≤ h^2*K) :
    HasDerivAt f D t := by
  rw [hasDerivAt_iff_tendsto_slope_zero,tendsto_iff_norm_sub_tendsto_zero]
  have hK : Tendsto (fun h : ℝ => |h| * K) (𝓝[≠] 0) (𝓝 0) := by
    simpa only [id_eq,abs_zero,zero_mul] using
      (tendsto_nhdsWithin_of_tendsto_nhds (s := ({(0:ℝ)}ᶜ : Set ℝ))
        ((tendsto_id : Tendsto (fun x : ℝ => x) (𝓝 0) (𝓝 0)).abs.mul_const K))
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ hK
  have he : ∀ᶠ h : ℝ in 𝓝 0, |h| < a :=
    Metric.eventually_nhds_iff.mpr ⟨a,ha,fun h hh => by rwa [Real.dist_eq,sub_zero] at hh⟩
  filter_upwards [he.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with h hh h'
  have hn : h ≠ 0 := h'
  rw [Real.norm_eq_abs,smul_eq_mul,inv_mul_eq_div,div_sub' hn,abs_div,
    div_le_iff₀ (abs_pos.mpr hn)]
  simpa only [mul_right_comm |h| K |h|,← sq,sq_abs] using hf h hh

noncomputable def correlationSlope (q F : (ι → ℝ) → ℝ) (t : ℝ) : ℝ :=
  (∫ z, sliceFirstPair q F t z ∂normalVector ι) / (1-t)

theorem normalCorrelation_error (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R)
    (ht : 0 ≤ t) (ht' : t < 1) (hh : |h| < 1-t) :
    |normalCorrelation q F (t+h) - normalCorrelation q F t -
      h * correlationSlope q F t| ≤ h^2 * correlationCost ι L M t := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi (h : ℝ) : Integrable (sliceProduct q F t h) (normalVector ι) :=
    (sliceProduct_pair_integrable hq hb hm hr t h).integral_prod_left
  rw [sliceProduct_average hq hb hm hr ht ht' hh,sliceProduct_zero hq hb hm hr ht ht',correlationSlope,
    ← mul_div_assoc, mul_div_right_comm]
  have he := integral_approximation_uniform (hi h) (hi 0)
    (sliceFirstPair_integrable hq hb hm hr t) (sliceProduct_error hq hb hL hf hr ht ht' hh)
  exact he

theorem normalCorrelation_hasDerivAt (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hr : ∀ x, |F x| ≤ R)
    (ht : 0 ≤ t) (ht' : t < 1) :
    HasDerivAt (normalCorrelation q F) (correlationSlope q F t) t :=
  hasDerivAt_of_quadratic_bound (sub_pos.mpr ht') fun _ hh =>
    normalCorrelation_error hq hb hL hf hr ht ht' hh

end FPP3
