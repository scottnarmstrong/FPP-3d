module

public import FPP3.Braids.LimitNegative
public import FPP3.Slow.SlowLimit
import Mathlib.Tactic.Ring

/-!
# Origin moments under a second weak limit

The laws in this sequence are already scaling limits. Their common
exponential moment bound on compact time intervals permits passage to
expectations in the next weak limit.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {ν μ : ProbabilityMeasure RationalField}
    {μₙ : ℕ → ProbabilityMeasure RationalField} {ρ R K s t : ℝ}

theorem scale_origin_bound (hρ : 0 < ρ) (hr : ρ ≤ 1) (hs : 0 < s) (ht : 0 < t)
    (hR : 0 < R) :
    ∃ K : ℝ, 1 ≤ K ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ i : RationalStep, stepSize i ∈ Icc s t →
        IntegralBound (ν : Measure RationalField) (fun X => exp (R*|rationalOrigin i X|)) K := by
  obtain ⟨K,hK,h⟩ := uniform_cell_moment hρ hr hs ht hR zero_le_one
  refine ⟨K,hK,?_⟩
  intro ν hν i hi
  exact (h _ hν i hi 0 0).mono (origin_exp_continuous i R).measurable (fun _ => (exp_pos _).le)
    (ae_of_all _ fun X => exp_le_exp.mpr (mul_le_mul_of_nonneg_left
      (origin_le_cellMaximum i zero_le_one X) hR.le))

theorem ScaleLimit.origin_moments (h : ScaleLimit ρ μₙ μ) : OriginMoments μ := by
  intro s t R hs ht hR
  obtain ⟨K,hK,hb⟩ := scale_origin_bound h.1 h.2.1 hs ht hR
  exact ⟨K,zero_lt_one.trans_le hK,fun i hi => h.integralBound (origin_exp_continuous i R)
    (fun _ => (exp_pos _).le) fun n => hb _ (h.2.2.1 n) i hi⟩

theorem ScaleLimit.origin_mean (h : ScaleLimit ρ μₙ μ) (i : RationalStep) :
    0 ≤ ∫ X, rationalOrigin i X ∂(μ : Measure RationalField) := by
  have hi := stepSize_pos i
  obtain ⟨K,_,hb⟩ := scale_origin_bound h.1 h.2.1 hi hi (by norm_num : (0:ℝ) < 2)
  have he (n) := hb _ (h.2.2.1 n) i ⟨le_rfl,le_rfl⟩
  let f := rationalOrigin i
  have hp := h.mean (F := fun X => max (f X) 0)
    ((rationalOrigin_continuous i).max continuous_const) (fun _ => le_max_right _ _)
    (origin_exp_continuous i 2) (fun X => le_trans ?_ (origin_square i X)) he
  · have hm := h.mean (F := fun X => max (-f X) 0)
      ((rationalOrigin_continuous i).neg.max continuous_const) (fun _ => le_max_right _ _)
      (origin_exp_continuous i 2) (fun X => le_trans ?_ (origin_square i X)) he
    · have heq : rationalOrigin i = fun X => max (f X) 0 - max (-f X) 0 := by
        funext X
        change f X = _
        rcases le_total (f X) 0 with ht|ht
        · rw [max_eq_right ht,max_eq_left (neg_nonneg.mpr ht)]; ring
        rw [max_eq_left ht,max_eq_right (neg_nonpos.mpr ht)]; ring
      rw [heq,integral_sub hp.1 hm.1]
      apply ge_of_tendsto (hp.2.sub hm.2)
      filter_upwards with n
      have hh := (h.2.2.1 n).2.2.2.2.2.2.1 i
      have hf := (h.2.2.1 n).2.2.2.2.2.1.memLp i
      have hi' : Integrable f (μₙ n : Measure RationalField) := hf.integrable (by norm_num)
      have hp' : Integrable (fun X => max (f X) 0) (μₙ n : Measure RationalField) :=
        hi'.sup (integrable_const 0)
      have hm' : Integrable (fun X => max (-f X) 0) (μₙ n : Measure RationalField) :=
        hi'.neg.sup (integrable_const 0)
      rw [heq,integral_sub hp' hm'] at hh
      exact hh
    · change max (-f X) 0 ^ 2 ≤ f X ^ 2
      rcases le_total (-f X) 0 with ht|ht
      · rw [max_eq_right ht]; simp [sq_nonneg]
      rw [max_eq_left ht,neg_sq]
  · change max (f X) 0 ^ 2 ≤ f X ^ 2
    rcases le_total (f X) 0 with ht|ht
    · rw [max_eq_right ht]; simp [sq_nonneg]
    rw [max_eq_left ht]

theorem ScaleLimit.associated (h : ScaleLimit ρ μₙ μ)
    (hν : ∀ n, SlowBase (μₙ n) ρ) : RationalAssociated μ :=
  association_limit orderObservations_continuous h.2.2.2
    (Eventually.of_forall fun j => (hν j).associated)

theorem ScaleLimit.normalized (h : ScaleLimit ρ μₙ μ)
    (hν : ∀ n, SlowBase (μₙ n) ρ) : RationalNormalized μ := by
  have ht := h.originRay_tendsto unitStep zero_lt_one
  have hh : ∀ n, originRay (μₙ n) unitStep 1 = 2 := by
    intro n
    simpa only [originRay,one_mul] using (hν n).unit
  simp only [hh] at ht
  have he : originRay μ unitStep 1 = 2 := tendsto_nhds_unique ht tendsto_const_nhds
  refine ⟨fun i => (h.origin_moments.memLp i).integrable (by norm_num),fun m hm =>
    h.origin_mean _,?_,?_⟩
  · simpa only [one_mul] using h.origin_moments.integrable unitStep zero_lt_one
  · simpa only [originRay,one_mul] using he

end FPP3
