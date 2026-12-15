module

public import FPP3.Prism.UniformDerivative
public import FPP3.Prism.SteinBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform moment bound along the frequency interval
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {u : ℝ} {V : Ω → ℝ} [IsFiniteMeasure P]


theorem uniform_stein_flow (hf : TestMoments P f) (hv : BoundedTest V) (hp : ∀ x, 0 ≤ V x)
    (u : ℝ) :
    UniformTest P (Icc 0 u) (fun t x => steinFlow u t (V x) (f x)) := by
  have hm := hf.1
  have hn := hv.1
  have ha : UniformTest P (Icc 0 u)
      (fun t x => steinWeight u t (V x) * sin (t*f x)) := by
    refine uniformTest_bound (a := 1) ?_ (fun t ht x => ?_)
    · intro t
      unfold steinWeight
      fun_prop
    rw [abs_mul,abs_of_pos (steinWeight_pos _ _ _)]
    exact (mul_le_of_le_one_left (abs_nonneg _) (steinWeight_le ht (hp x))).trans
      (abs_sin_le_one _)
  have hb : UniformTest P (Icc 0 u) (fun t x => t * steinWeight u 0 (V x)) := by
    refine uniformTest_bound (a := u) ?_ (fun t ht x => ?_)
    · intro t
      unfold steinWeight
      fun_prop
    rw [abs_mul,abs_of_nonneg ht.1,abs_of_pos (steinWeight_pos _ _ _)]
    exact (mul_le_of_le_one_right ht.1
      (steinWeight_le ⟨le_rfl,ht.1.trans ht.2⟩ (hp x))).trans ht.2
  exact ha.sub (hb.mul (hf.uniform _))

theorem uniform_stein_speed (hf : TestMoments P f) (hv : BoundedTest V) (hp : ∀ x, 0 ≤ V x)
    (u : ℝ) :
    UniformTest P (Icc 0 u) (fun t x => steinSpeed u t (V x) (f x)) := by
  have hm := hf.1
  have hn := hv.1
  have ha : UniformTest P (Icc 0 u) (fun t x => steinKernel u t (V x) (f x)) := by
    refine uniformTest_bound ?_ (fun _ ht x => steinKernel_coarse ht (hp x) _)
    intro t
    unfold steinKernel steinWeight
    fun_prop
  have hb : UniformTest P (Icc 0 u) (fun t x => steinX u t (V x) (f x)) := by
    refine uniformTest_bound ?_ (fun _ ht x => steinX_coarse ht (hp x) _)
    intro t
    unfold steinX steinWeight
    fun_prop
  exact ((hf.uniform _).mul ha).sub (((hv.moments _).uniform _).mul hb)

end FPP3
