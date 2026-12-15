module

public import FPP3.Prism.SteinFlowEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A mean value theorem for the weighted frequency interpolation
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {u : ℝ} {V : Ω → ℝ} [IsFiniteMeasure P]


theorem steinFlow_mean_value (hf : TestMoments P f) (hv : BoundedTest V) (hp : ∀ x, 0 ≤ V x)
    (hg : TestMoments P g) (hh : TestMoments P h) (hu : 0 < u) :
    ∃ t ∈ Ioo 0 u,
      (∫ x, g x * (steinFlow u u (V x) (f x) * h x) ∂P) =
        u * (∫ x, g x * (steinSpeed u t (V x) (f x) * h x) ∂P) := by
  let F := fun t x => g x * (steinFlow u t (V x) (f x) * h x)
  let D := fun t x => g x * (steinSpeed u t (V x) (f x) * h x)
  have ha : UniformTest P (Icc 0 u) F := (hg.uniform _).mul
    ((uniform_stein_flow hf hv hp u).mul (hh.uniform _))
  have hb : UniformTest P (Icc 0 u) D := (hg.uniform _).mul
    ((uniform_stein_speed hf hv hp u).mul (hh.uniform _))
  have hd (t) (_ : t ∈ Icc 0 u) (x) : HasDerivAt (fun r => F r x) (D t x) t :=
    ((steinFlow_deriv u t (V x) (f x)).mul_const (h x)).const_mul (g x)
  have hc : ContinuousOn (fun t => ∫ x, F t x ∂P) (Icc 0 u) :=
    ha.continuousOn (fun x t ht => (hd t ht x).continuousAt.continuousWithinAt)
  obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope (fun t => ∫ x, F t x ∂P)
    (fun t => ∫ x, D t x ∂P) hu hc
    (fun t ht => ha.deriv hb (Icc_mem_nhds ht.1 ht.2) hd)
  refine ⟨t,ht,?_⟩
  have hz : (∫ x, F 0 x ∂P) = 0 := by simp [F,steinFlow_zero]
  rw [hz,sub_zero,sub_zero] at he
  exact ((eq_div_iff hu.ne').mp he).symm.trans (mul_comm _ _)

end FPP3
