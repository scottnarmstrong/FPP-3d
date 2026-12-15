module

public import FPP3.Prism.TestMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounded measurable tests under Gaussian translations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}


def BoundedTest (f : Ω → ℝ) : Prop :=
  Measurable f ∧ ∃ M : ℝ, 0 ≤ M ∧ ∀ x, |f x| ≤ M

theorem boundedTest_of_bound (hf : Measurable f) (h : ∀ x, |f x| ≤ a) : BoundedTest f :=
  ⟨hf,|a|,abs_nonneg _,fun x => (h x).trans (le_abs_self _)⟩

theorem boundedTest_const (a : ℝ) : BoundedTest (fun _ : Ω => a) :=
  ⟨measurable_const, |a|,abs_nonneg _,fun _ => le_rfl⟩

theorem BoundedTest.moments (hf : BoundedTest f) (P : Measure Ω) [IsFiniteMeasure P] :
    TestMoments P f := by
  obtain ⟨hm,M,_,hb⟩ := hf
  refine ⟨hm,fun n => Integrable.of_bound (hm.pow_const n).aestronglyMeasurable (M^n)
    (ae_of_all _ fun x => ?_)⟩
  rw [Real.norm_eq_abs,abs_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) (hb x) _

theorem BoundedTest.comp (hf : BoundedTest f) {g : Ξ → Ω} (hg : Measurable g) :
    BoundedTest (fun x => f (g x)) := by
  obtain ⟨hm,M,hM,hb⟩ := hf
  exact ⟨hm.comp hg,M,hM,fun _ => hb _⟩

theorem BoundedTest.mul (hf : BoundedTest f) (hg : BoundedTest g) :
    BoundedTest (fun x => f x * g x) := by
  obtain ⟨hm,M,hM,hb⟩ := hf
  obtain ⟨hn,N,hN,hc⟩ := hg
  refine ⟨hm.mul hn,M*N,mul_nonneg hM hN,fun x => ?_⟩
  rw [abs_mul]
  exact mul_le_mul (hb x) (hc x) (abs_nonneg _) hM

theorem BoundedTest.add (hf : BoundedTest f) (hg : BoundedTest g) :
    BoundedTest (fun x => f x + g x) := by
  obtain ⟨hm,M,hM,hb⟩ := hf
  obtain ⟨hn,N,hN,hc⟩ := hg
  exact ⟨hm.add hn,M+N,add_nonneg hM hN,fun x => (abs_add_le _ _).trans
    (add_le_add (hb x) (hc x))⟩

theorem BoundedTest.sub (hf : BoundedTest f) (hg : BoundedTest g) :
    BoundedTest (fun x => f x - g x) := by
  obtain ⟨hm,M,hM,hb⟩ := hf
  obtain ⟨hn,N,hN,hc⟩ := hg
  exact ⟨hm.sub hn,M+N,add_nonneg hM hN,fun x => (abs_sub _ _).trans
    (add_le_add (hb x) (hc x))⟩

theorem BoundedTest.mul_const (hf : BoundedTest f) (a : ℝ) :
    BoundedTest (fun x => f x * a) := hf.mul (boundedTest_const a)

theorem BoundedTest.const_mul (hf : BoundedTest f) (a : ℝ) :
    BoundedTest (fun x => a * f x) := (boundedTest_const a).mul hf

theorem boundedTest_sum {ι : Type*} (J : Finset ι) {F : ι → Ω → ℝ}
    (hf : ∀ i ∈ J, BoundedTest (F i)) : BoundedTest (fun x => ∑ i ∈ J, F i x) := by
  classical
  induction J using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using boundedTest_const (Ω := Ω) 0
  | @insert i J hi ih =>
    simp_rw [Finset.sum_insert hi]
    exact (hf i (Finset.mem_insert_self _ _)).add (ih fun j hj => hf j (Finset.mem_insert_of_mem hj))

theorem boundedTest_integral {F : Ω → Ξ → ℝ}
    (hf : BoundedTest (Function.uncurry F)) {Q : Measure Ξ} [IsFiniteMeasure Q]
    {H : Ξ → ℝ} (hH : TestMoments Q H) :
    BoundedTest (fun x => ∫ y, F x y * H y ∂Q) := by
  obtain ⟨hm,M,hM,hb⟩ := hf
  have hh (x : Ω) : BoundedTest (F x) :=
    ⟨hm.comp (measurable_const.prodMk measurable_id),M,hM,fun y => hb (x,y)⟩
  refine boundedTest_of_bound (a := M * (∫ y, |H y| ∂Q))
    (hm.mul (hH.1.comp measurable_snd)).stronglyMeasurable.integral_prod_right'.measurable ?_
  intro x
  rw [← integral_const_mul]
  refine abs_integral_le_integral_abs.trans (integral_mono
    (((hh x).moments Q).mul hH).integrable.abs (hH.integrable.abs.const_mul _) fun y => ?_)
  rw [abs_mul]
  exact mul_le_mul_of_nonneg_right (hb (x,y)) (abs_nonneg _)

end FPP3
