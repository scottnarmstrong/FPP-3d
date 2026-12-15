module

public import FPP3.Prism.UniformTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint tests admitting a common Gaussian envelope in the fresh variable
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : Ω → (ι → ℝ) → ℝ} {S : Set ℝ}
    {U V : Ω → ι → ℝ} {u : ℝ} {J : Finset ι}


def NormalFamily (F : Ω → (ι → ℝ) → ℝ) : Prop :=
  Measurable (Function.uncurry F) ∧ ∃ H, TestMoments (normalVector ι) H ∧ ∀ w x, |F w x| ≤ H x

theorem NormalFamily.slice (hf : NormalFamily F) (w : Ω) :
    TestMoments (normalVector ι) (F w) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  have hn : Measurable (F w) := hm.comp (measurable_const.prodMk measurable_id)
  refine ⟨hn,fun n => (hh.2 n).mono' (hn.pow_const n).aestronglyMeasurable
    (ae_of_all _ fun x => ?_)⟩
  rw [Real.norm_eq_abs,abs_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) (hb w x) _

theorem NormalFamily.mean (hf : NormalFamily F) :
    BoundedTest (fun w => ∫ x, F w x ∂normalVector ι) := by
  obtain ⟨H,hh,hb⟩ := hf.2
  exact boundedTest_of_bound hf.1.stronglyMeasurable.integral_prod_right'.measurable
    (fun w => abs_integral_le_integral_abs.trans
      (integral_mono (hf.slice w).integrable.abs hh.integrable (hb w)))

theorem NormalFamily.joint (hf : NormalFamily F) (P : Measure Ω) [IsFiniteMeasure P] :
    TestMoments (P.prod (normalVector ι)) (Function.uncurry F) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  refine ⟨hm,fun n => ((hh.2 n).comp_snd P).mono' (hm.pow_const n).aestronglyMeasurable
    (ae_of_all _ fun x => ?_)⟩
  rw [Real.norm_eq_abs,abs_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) (hb _ _) _

theorem NormalFamily.mul (hf : NormalFamily F) (hg : NormalFamily G) :
    NormalFamily (fun w x => F w x * G w x) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  obtain ⟨hn,K,hk,hc⟩ := hg
  refine ⟨hm.mul hn,_,hh.mul hk,fun w x => ?_⟩
  rw [abs_mul]
  exact mul_le_mul (hb w x) (hc w x) (abs_nonneg _) ((abs_nonneg _).trans (hb w x))

theorem NormalFamily.add (hf : NormalFamily F) (hg : NormalFamily G) :
    NormalFamily (fun w x => F w x + G w x) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  obtain ⟨hn,K,hk,hc⟩ := hg
  exact ⟨hm.add hn,_,hh.add hk,fun w x =>
    (abs_add_le _ _).trans (add_le_add (hb w x) (hc w x))⟩

theorem NormalFamily.sub (hf : NormalFamily F) (hg : NormalFamily G) :
    NormalFamily (fun w x => F w x - G w x) := by
  obtain ⟨hm,H,hh,hb⟩ := hf
  obtain ⟨hn,K,hk,hc⟩ := hg
  exact ⟨hm.sub hn,_,hh.add hk,fun w x =>
    (abs_sub _ _).trans (add_le_add (hb w x) (hc w x))⟩

theorem normalFamily_sum (J : Finset ι) {U : ι → Ω → (ι → ℝ) → ℝ}
    (hu : ∀ i ∈ J, NormalFamily (U i)) :
    NormalFamily (fun w x => ∑ i ∈ J, U i w x) := by
  classical
  induction J using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    exact ⟨measurable_const,_,testMoments_const 0,fun _ _ => le_of_eq (abs_zero)⟩
  | @insert i J hi ih =>
    simp_rw [Finset.sum_insert hi]
    exact (hu i (Finset.mem_insert_self _ _)).add (ih fun j hj => hu j (Finset.mem_insert_of_mem hj))

theorem normalFamily_bounded (hf : BoundedTest (Function.uncurry F)) : NormalFamily F := by
  obtain ⟨hm,M,_,hb⟩ := hf
  exact ⟨hm,_,testMoments_const M,fun w x => hb (w,x)⟩

theorem normalFamily_fixed (hf : BoundedTest f) : NormalFamily (ι := ι) (fun w _ => f w) :=
  normalFamily_bounded (hf.comp measurable_fst)

end FPP3
