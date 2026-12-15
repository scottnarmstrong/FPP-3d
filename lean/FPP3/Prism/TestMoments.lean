module

public import FPP3.Prism.NormalPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An algebra of real tests with all finite moments
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}


def TestMoments (P : Measure Ω) (f : Ω → ℝ) : Prop :=
  Measurable f ∧ ∀ n : ℕ, Integrable (fun x => f x ^ n) P

theorem TestMoments.memLp (hf : TestMoments P f) :
    MemLp f 2 P :=
  (memLp_two_iff_integrable_sq hf.1.aestronglyMeasurable).mpr (hf.2 2)

theorem TestMoments.integrable (hf : TestMoments P f) :
    Integrable f P := by simpa only [pow_one] using hf.2 1

theorem TestMoments.pow (hf : TestMoments P f) (n : ℕ) :
    TestMoments P (fun x => f x^n) := by
  refine ⟨hf.1.pow_const _, fun m => ?_⟩
  simpa only [pow_mul] using hf.2 (n*m)

theorem TestMoments.mul (hf : TestMoments P f) (hg : TestMoments P g) :
    TestMoments P (fun x => f x * g x) := by
  refine ⟨hf.1.mul hg.1, fun n => ?_⟩
  simp_rw [mul_pow]
  exact (hf.pow n).memLp.integrable_mul (hg.pow n).memLp

theorem TestMoments.abs (hf : TestMoments P f) :
    TestMoments P (fun x => |f x|) := by
  refine ⟨continuous_abs.measurable.comp hf.1, fun n => ?_⟩
  simpa only [abs_pow] using (hf.2 n).abs

theorem TestMoments.add (hf : TestMoments P f) (hg : TestMoments P g) :
    TestMoments P (fun x => f x + g x) := by
  refine ⟨hf.1.add hg.1,fun n => ?_⟩
  simp_rw [add_pow]
  exact integrable_finsetSum _ fun i _ =>
    (((hf.pow i).mul (hg.pow (n-i))).integrable.mul_const _)

theorem TestMoments.neg (hf : TestMoments P f) :
    TestMoments P (fun x => -f x) := by
  refine ⟨hf.1.neg,fun n => ?_⟩
  simp_rw [← neg_one_mul (f _),mul_pow]
  exact (hf.2 n).const_mul _

theorem TestMoments.sub (hf : TestMoments P f) (hg : TestMoments P g) :
    TestMoments P (fun x => f x - g x) := by
  simpa only [sub_eq_add_neg] using hf.add hg.neg

theorem testMoments_const [IsFiniteMeasure P] (a : ℝ) : TestMoments P (fun _ => a) :=
  ⟨measurable_const,fun _ => integrable_const _⟩

theorem TestMoments.const_mul [IsFiniteMeasure P] (hf : TestMoments P f) (a : ℝ) :
    TestMoments P (fun x => a * f x) := (testMoments_const a).mul hf

theorem TestMoments.mul_const [IsFiniteMeasure P] (hf : TestMoments P f) (a : ℝ) :
    TestMoments P (fun x => f x * a) := hf.mul (testMoments_const a)

theorem testMoments_sum [IsFiniteMeasure P] {ι : Type*} (J : Finset ι) {F : ι → Ω → ℝ}
    (hf : ∀ i ∈ J, TestMoments P (F i)) : TestMoments P (fun x => ∑ i ∈ J, F i x) := by
  classical
  induction J using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using testMoments_const (P := P) 0
  | @insert i J hi ih =>
    simp_rw [Finset.sum_insert hi]
    exact (hf i (Finset.mem_insert_self _ _)).add (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

end FPP3
