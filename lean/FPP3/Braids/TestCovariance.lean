module

public import Mathlib.Probability.Independence.Integration
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A mismatch bound for probability tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}

def UnitTest {Ω : Type*} (f : Ω → ℝ) : Prop := ∀ x, f x ∈ Icc 0 1

omit [MeasurableSpace Ω] in
theorem UnitTest.mul (hf : UnitTest f) (hg : UnitTest g) : UnitTest (fun x => f x * g x) :=
  fun x => ⟨mul_nonneg (hf x).1 (hg x).1,
    (mul_le_of_le_one_left (hg x).1 (hf x).2).trans (hg x).2⟩

omit [MeasurableSpace Ω] [MeasurableSpace Ξ] in
theorem UnitTest.comp (hf : UnitTest f) (T : Ξ → Ω) : UnitTest (fun x => f (T x)) :=
  fun x => hf (T x)

omit [MeasurableSpace Ω] in
theorem UnitTest.norm (hf : UnitTest f) (x : Ω) : ‖f x‖ ≤ 1 := by
  rw [Real.norm_of_nonneg (hf x).1]
  exact (hf x).2

theorem UnitTest.integrable [IsFiniteMeasure P] (hf : UnitTest f) (hm : Measurable f) :
    Integrable f P :=
  Integrable.of_bound hm.aestronglyMeasurable 1 (Eventually.of_forall hf.norm)

theorem UnitTest.integral [IsProbabilityMeasure P] (hf : UnitTest f) (hm : Measurable f) :
    (∫ x, f x ∂P) ∈ Icc (0:ℝ) 1 := by
  refine ⟨integral_nonneg (fun x => (hf x).1),?_⟩
  simpa using integral_mono (hf.integrable hm (P := P)) (integrable_const (1:ℝ))
    (fun x => (hf x).2)

noncomputable def eventTest {Ω : Type*} (E : Set Ω) : Ω → ℝ :=
  E.indicator 1

omit [MeasurableSpace Ω] in
theorem eventTest_mem {x : Ω} (hx : x ∈ E) : eventTest E x = 1 :=
  indicator_of_mem hx _

omit [MeasurableSpace Ω] in
theorem eventTest_notMem {x : Ω} (hx : x ∉ E) : eventTest E x = 0 :=
  indicator_of_notMem hx _

omit [MeasurableSpace Ω] in
theorem eventTest_unit (E : Set Ω) : UnitTest (eventTest E) := by
  intro x
  by_cases hx : x ∈ E
  · rw [eventTest_mem hx]
    exact ⟨zero_le_one,le_rfl⟩
  · rw [eventTest_notMem hx]
    exact ⟨le_rfl,zero_le_one⟩

theorem eventTest_measurable (hE : MeasurableSet E) : Measurable (eventTest E) :=
  measurable_const.indicator hE

theorem eventTest_integral (P : Measure Ω) (hE : MeasurableSet E) :
    ∫ x, eventTest E x ∂P = P.real E :=
  integral_indicator_one hE

omit [MeasurableSpace Ω] in
theorem eventTest_inter (E F : Set Ω) :
    eventTest (E ∩ F) = fun x => eventTest E x * eventTest F x := by
  funext x
  by_cases h : x ∈ E <;> by_cases h' : x ∈ F <;> simp [eventTest,h,h']

noncomputable def testMismatch {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (f g : Ω → ℝ) : ℝ := P.real {x | f x ≠ g x}

theorem testMismatch_comm (P : Measure Ω) (f g : Ω → ℝ) :
    testMismatch P f g = testMismatch P g f := by
  simp only [testMismatch,ne_comm]

theorem testMismatch_mul [IsFiniteMeasure P] (f g h k : Ω → ℝ) :
    testMismatch P (fun x => f x * g x) (fun x => h x * k x) ≤
      testMismatch P f h + testMismatch P g k := by
  refine (measureReal_mono ?_).trans (measureReal_union_le _ _)
  intro x hx
  by_contra he
  have hh : f x = h x := Classical.byContradiction fun hn => he (Or.inl hn)
  have hk : g x = k x := Classical.byContradiction fun hn => he (Or.inr hn)
  exact hx (congrArg₂ (· * ·) hh hk)

theorem testMismatch_comp [IsFiniteMeasure P] (f g : Ω → ℝ) (H : ℝ → ℝ) :
    testMismatch P (fun x => H (f x)) (fun x => H (g x)) ≤ testMismatch P f g :=
  measureReal_mono (fun _ hx h => hx (congrArg H h))

omit [MeasurableSpace Ω] in
theorem testMismatch_le_indicator (hf : UnitTest f) (hg : UnitTest g) (x : Ω) :
    |f x-g x| ≤ eventTest {x | f x ≠ g x} x := by
  by_cases hx : f x = g x
  · rw [eventTest_notMem (show x ∉ {x | f x ≠ g x} from fun h => h hx),hx,sub_self,abs_zero]
  · rw [eventTest_mem (show x ∈ {x | f x ≠ g x} from hx)]
    exact abs_sub_le_iff.mpr ⟨(sub_le_self _ (hg x).1).trans (hf x).2,
      (sub_le_self _ (hf x).1).trans (hg x).2⟩

theorem test_integral_gap [IsFiniteMeasure P]
    (hf : UnitTest f) (hf' : Measurable f) (hg : UnitTest g) (hg' : Measurable g) :
    |(∫ x, f x ∂P) - ∫ x, g x ∂P| ≤ testMismatch P f g := by
  have he : MeasurableSet {x | f x ≠ g x} := (measurableSet_eq_fun hf' hg').compl
  have hi := hf.integrable (P := P) hf'
  have hj := hg.integrable (P := P) hg'
  rw [← integral_sub hi hj,testMismatch,← eventTest_integral P he]
  exact abs_integral_le_integral_abs.trans (integral_mono (hi.sub hj).abs
    ((eventTest_unit _).integrable (eventTest_measurable he)) (testMismatch_le_indicator hf hg))

theorem test_product_gap (hb : b ∈ Icc (0:ℝ) 1) (hc : c ∈ Icc (0:ℝ) 1) (a d : ℝ) :
    |a*b-c*d| ≤ |a-c| + |b-d| := by
  refine (abs_sub_le _ (c*b) _).trans (add_le_add ?_ ?_)
  · rw [← sub_mul,abs_mul,abs_of_nonneg hb.1]
    exact mul_le_of_le_one_right (abs_nonneg _) hb.2
  · rw [← mul_sub,abs_mul,abs_of_nonneg hc.1]
    exact mul_le_of_le_one_left (abs_nonneg _) hc.2

theorem test_product_integral_gap [IsProbabilityMeasure P]
    (hf : UnitTest f) (hf' : Measurable f) (hg : UnitTest g) (hg' : Measurable g)
    (hh : UnitTest h) (hh' : Measurable h) (hk : UnitTest k) (hk' : Measurable k) :
    |(∫ x, f x ∂P) * (∫ x, g x ∂P) - (∫ x, h x ∂P) * (∫ x, k x ∂P)| ≤
      testMismatch P f h + testMismatch P g k :=
  (test_product_gap (hg.integral hg') (hh.integral hh') _ _).trans
    (add_le_add (test_integral_gap hf hf' hh hh') (test_integral_gap hg hg' hk hk'))

noncomputable def testCovariance {Ω : Type*} [MeasurableSpace Ω]
    (P : Measure Ω) (f g : Ω → ℝ) : ℝ :=
  (∫ x, f x * g x ∂P) - (∫ x, f x ∂P) * (∫ x, g x ∂P)

theorem testCovariance_event (P : Measure Ω) (hE : MeasurableSet E) (hF : MeasurableSet F) :
    testCovariance P (eventTest E) (eventTest F) = P.real (E ∩ F) - P.real E * P.real F := by
  rw [testCovariance,← eventTest_inter E F,eventTest_integral P (hE.inter hF),
    eventTest_integral P hE,eventTest_integral P hF]

theorem testCovariance_indep (hf : Measurable f) (hg : Measurable g)
    (hi : IndepFun f g P) : testCovariance P f g = 0 := by
  exact sub_eq_zero.mpr (hi.integral_fun_mul_eq_mul_integral
    hf.aestronglyMeasurable hg.aestronglyMeasurable)

theorem testCovariance_gap [IsProbabilityMeasure P]
    (hf : UnitTest f) (hf' : Measurable f) (hg : UnitTest g) (hg' : Measurable g)
    (hh : UnitTest h) (hh' : Measurable h) (hk : UnitTest k) (hk' : Measurable k) :
    |testCovariance P f g - testCovariance P h k| ≤
      2 * (testMismatch P f h + testMismatch P g k) := by
  have hp := (test_integral_gap (P := P) (hf.mul hg) (hf'.mul hg') (hh.mul hk) (hh'.mul hk')).trans
    (testMismatch_mul f g h k)
  have hq := test_product_integral_gap (P := P) hf hf' hg hg' hh hh' hk hk'
  unfold testCovariance
  rw [sub_sub_sub_comm,two_mul]
  exact (abs_sub _ _).trans (add_le_add hp hq)

end FPP3
