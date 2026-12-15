module

public import FPP3.Prism.BoundedTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrable envelopes for families of translated Gaussian tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {S : Set ℝ} {F G : ℝ → Ω → ℝ}


def UniformTest (P : Measure Ω) (S : Set ℝ) (F : ℝ → Ω → ℝ) : Prop :=
  (∀ t, Measurable (F t)) ∧ ∃ H, TestMoments P H ∧ ∀ t ∈ S, ∀ x, |F t x| ≤ H x

theorem UniformTest.moments (hf : UniformTest P S F) (ht : t ∈ S) :
    TestMoments P (F t) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  refine ⟨hm t,fun n => (hh.2 n).mono' ((hm t).pow_const n).aestronglyMeasurable
    (ae_of_all _ fun x => ?_)⟩
  rw [Real.norm_eq_abs,abs_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) (hb t ht x) _

theorem TestMoments.uniform (hf : TestMoments P f) (S : Set ℝ) :
    UniformTest P S (fun _ => f) :=
  ⟨fun _ => hf.1,_,hf.abs,fun _ _ _ => le_rfl⟩

theorem UniformTest.mul (hf : UniformTest P S F) (hg : UniformTest P S G) :
    UniformTest P S (fun t x => F t x * G t x) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  obtain ⟨hn,K,hk,hc⟩ := hg
  refine ⟨fun t => (hm t).mul (hn t),_,hh.mul hk,fun t ht x => ?_⟩
  rw [abs_mul]
  exact mul_le_mul (hb t ht x) (hc t ht x) (abs_nonneg _) ((abs_nonneg _).trans (hb t ht x))

theorem UniformTest.add (hf : UniformTest P S F) (hg : UniformTest P S G) :
    UniformTest P S (fun t x => F t x + G t x) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  obtain ⟨hn,K,hk,hc⟩ := hg
  exact ⟨fun t => (hm t).add (hn t),_,hh.add hk,fun t ht x =>
    (abs_add_le _ _).trans (add_le_add (hb t ht x) (hc t ht x))⟩

theorem UniformTest.sub (hf : UniformTest P S F) (hg : UniformTest P S G) :
    UniformTest P S (fun t x => F t x - G t x) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  obtain ⟨hn,K,hk,hc⟩ := hg
  exact ⟨fun t => (hm t).sub (hn t),_,hh.add hk,fun t ht x =>
    (abs_sub _ _).trans (add_le_add (hb t ht x) (hc t ht x))⟩

theorem uniformTest_sum [IsFiniteMeasure P] {ι : Type*} (J : Finset ι) {U : ι → ℝ → Ω → ℝ}
    (hu : ∀ i ∈ J, UniformTest P S (U i)) :
    UniformTest P S (fun t x => ∑ i ∈ J, U i t x) := by
  classical
  induction J using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using (testMoments_const (P := P) 0).uniform S
  | @insert i J hi ih =>
    simp_rw [Finset.sum_insert hi]
    exact (hu i (Finset.mem_insert_self _ _)).add (ih fun j hj => hu j (Finset.mem_insert_of_mem hj))

theorem uniformTest_bound [IsFiniteMeasure P] (hm : ∀ t, Measurable (F t))
    (hb : ∀ t ∈ S, ∀ x, |F t x| ≤ a) : UniformTest P S F :=
  ⟨hm,_,testMoments_const a,hb⟩

theorem UniformTest.const_mul [IsFiniteMeasure P] (hf : UniformTest P S F) (a : ℝ) :
    UniformTest P S (fun t x => a * F t x) := ((testMoments_const a).uniform S).mul hf

theorem UniformTest.mul_const [IsFiniteMeasure P] (hf : UniformTest P S F) (a : ℝ) :
    UniformTest P S (fun t x => F t x * a) := hf.mul ((testMoments_const a).uniform S)

end FPP3
