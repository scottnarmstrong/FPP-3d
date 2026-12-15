module

public import FPP3.Braids.ScaleIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing nonnegative moments through the second limit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {F G : RationalField → ℝ}

theorem ScaleLimit.integralBound (h : ScaleLimit ρ μₙ μ) (hc : Continuous F)
    (hf : ∀ X, 0 ≤ F X) (hh : ∀ n, IntegralBound (μₙ n : Measure RationalField) F K) :
    IntegralBound (μ : Measure RationalField) F K := by
  have hz : 0 ≤ ∫ X, F X ∂(μₙ 0 : Measure RationalField) := integral_nonneg hf
  have hK := hz.trans (hh 0).2
  refine IntegralBound.from_lintegral hc.measurable hf hK ?_
  have hop (A : Set RationalField) (ha : IsOpen A) :
      (μ : Measure RationalField) A ≤ atTop.liminf (fun n => (μₙ n : Measure RationalField) A) :=
    ProbabilityMeasure.le_liminf_measure_open_of_tendsto h.2.2.2 ha
  have hu := lintegral_le_liminf_lintegral_of_forall_isOpen_measure_le_liminf_measure
    hc (show 0 ≤ F from hf) hop
  refine hu.trans (liminf_le_of_frequently_le (Eventually.frequently (Eventually.of_forall ?_)))
  intro n
  rw [← ofReal_integral_eq_lintegral_ofReal (hh n).1 (ae_of_all _ hf)]
  exact ENNReal.ofReal_le_ofReal (hh n).2

theorem ScaleLimit.cap (h : ScaleLimit ρ μₙ μ) (hc : Continuous F)
    (hf : ∀ X, 0 ≤ F X) (hε : 0 < ε) :
    Tendsto (fun n => ∫ X, min (F X) (1/ε) ∂(μₙ n : Measure RationalField)) atTop
      (𝓝 (∫ X, min (F X) (1/ε) ∂(μ : Measure RationalField))) := by
  let T := fun X => min (F X) (1/ε)
  have ht : Continuous T := hc.min continuous_const
  have hb (X) : ‖T X‖ ≤ 1/ε := by
    have hh : 0 ≤ T X := le_min (hf X) (by positivity)
    rw [Real.norm_eq_abs,abs_of_nonneg hh]
    exact min_le_right _ _
  let Y := BoundedContinuousFunction.ofNormedAddCommGroup T ht (1/ε) hb
  exact (ProbabilityMeasure.tendsto_iff_forall_integral_rclike_tendsto ℝ).mp h.2.2.2 Y

theorem ScaleLimit.mean (h : ScaleLimit ρ μₙ μ) (hc : Continuous F)
    (hf : ∀ X, 0 ≤ F X) (hg : Continuous G) (hs : ∀ X, F X ^ 2 ≤ G X)
    (hh : ∀ n, IntegralBound (μₙ n : Measure RationalField) G K) :
    Integrable F (μ : Measure RationalField) ∧
      Tendsto (fun n => ∫ X, F X ∂(μₙ n : Measure RationalField)) atTop
        (𝓝 (∫ X, F X ∂(μ : Measure RationalField))) := by
  have hi := h.integralBound hg (fun X => (sq_nonneg _).trans (hs X)) hh
  refine ⟨integrable_quadratic hc.measurable hi.1 hs,?_⟩
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨ε,hε,he⟩ := small_allowance K (show 0 < δ/3 by positivity)
  have ha := h.cap hc hf hε
  have ht := integral_cap_error hε hc.measurable hf hi.1 hs hi.2
  filter_upwards [Metric.tendsto_nhds.mp ha _ (show 0 < δ/3 by positivity)] with n hu
  have hl := integral_cap_error hε hc.measurable hf (hh n).1 hs (hh n).2
  rw [dist_comm] at ht
  refine lt_of_le_of_lt (dist_triangle4 _ (∫ X, min (F X) (1/ε) ∂(μₙ n : Measure RationalField))
    (∫ X, min (F X) (1/ε) ∂(μ : Measure RationalField)) _) ?_
  linarith only [hl,hu,ht,he]

end FPP3
