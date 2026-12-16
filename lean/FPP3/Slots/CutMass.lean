module

public import FPP3.Slots.Fresh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reciprocal mass of a class of continuations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

variable (q : FreshCut P)

noncomputable def FreshCut.mass (S : Set Ω) : Ω → ℝ :=
  q.avg (S.indicator (fun _ => 1))

theorem FreshCut.mass_splice (S : Set Ω) (x y : Ω) :
    q.mass S (q.splice x y) = q.mass S x :=
  q.avg_erase _ _ _

theorem FreshCut.mass_open {x : Ω} (hS : MeasurableSet S) (hx : 0 < q.mass S x) :
    ∃ y, q.splice x y ∈ S := by
  rw [FreshCut.mass, q.avg_event hS] at hx
  obtain ⟨y,hy⟩ := nonempty_of_measure_ne_zero (show P (q.splice x ⁻¹' S) ≠ 0 from
    fun h => hx.ne' (by simp [measureReal_def,h]))
  exact ⟨y,hy⟩

variable [IsProbabilityMeasure P]

theorem FreshCut.mass_meas (hS : MeasurableSet S) : Measurable (q.mass S) :=
  q.avg_meas (measurable_const.indicator hS)

theorem FreshCut.mass_range (hS : MeasurableSet S) (x : Ω) : q.mass S x ∈ Icc (0:ℝ) 1 := by
  rw [FreshCut.mass, q.avg_event hS]
  exact ⟨measureReal_nonneg,measureReal_le_one⟩

theorem FreshCut.mass_pos (hS : MeasurableSet S) :
    ∀ᵐ x ∂P, x ∈ S → 0 < q.mass S x := by
  let A := S ∩ {x | ¬ 0 < q.mass S x}
  have hm : MeasurableSet A := hS.inter (measurableSet_lt measurable_const (q.mass_meas hS)).compl
  have hh : q.mass A = 0 := by
    funext x
    rw [FreshCut.mass,q.avg_event hm]
    by_cases h : 0 < q.mass S x
    · have he : q.splice x ⁻¹' A = ∅ := by
        ext y
        simp [A,q.mass_splice,h]
      simp [he]
    · have h₀ := le_antisymm (not_lt.mp h) (q.mass_range hS x).1
      rw [FreshCut.mass,q.avg_event hS] at h₀
      exact le_antisymm ((measureReal_mono (preimage_mono (inter_subset_left (s := S)))).trans
        h₀.le) measureReal_nonneg
  have he := q.integral (relayBound_one P hm).integrable
  change (∫ x, q.mass A x ∂P) = ∫ x, A.indicator (fun _ => (1:ℝ)) x ∂P at he
  simp only [hh,Pi.zero_apply,integral_zero,integral_indicator_const _ hm,smul_eq_mul,mul_one] at he
  have hz : P A = 0 := (measureReal_eq_zero_iff).mp he.symm
  filter_upwards [ae_iff.mpr (show P {x | ¬ x ∉ A} = 0 by simpa using hz)] with x hx h
  exact of_not_not fun h' => hx ⟨h,h'⟩

theorem FreshCut.mass_inv (hS : MeasurableSet S) :
    IntegrableOn (fun x => (q.mass S x)⁻¹) S P ∧
    (∫ x in S, (q.mass S x)⁻¹ ∂P) = P.real {x | 0 < q.mass S x} := by
  let f := S.indicator (fun x => (q.mass S x)⁻¹)
  have hf : Measurable f := (q.mass_meas hS).inv.indicator hS
  have h₀ : ∀ x, 0 ≤ f x := indicator_nonneg fun x _ =>
    inv_nonneg.mpr (q.mass_range hS x).1
  let A := {x | 0 < q.mass S x}
  have hm : MeasurableSet A := measurableSet_lt measurable_const (q.mass_meas hS)
  have he : q.avg f = A.indicator (fun _ => (1:ℝ)) := by
    funext x
    rw [q.avg_indicator hS]
    simp only [q.mass_splice,setIntegral_const,smul_eq_mul]
    rw [← q.avg_event hS]
    change q.mass S x * (q.mass S x)⁻¹ = _
    rcases (q.mass_range hS x).1.eq_or_lt with h|h
    · rw [indicator_of_notMem (show x ∉ A from h.not_lt),← h,zero_mul]
    rw [indicator_of_mem (show x ∈ A from h), mul_inv_cancel₀ h.ne']
  have hi : Integrable f P := by
    rw [← q.law.integrable_comp hf.aestronglyMeasurable,
      integrable_prod_iff (hf.comp q.law.measurable).aestronglyMeasurable]
    constructor
    · refine Eventually.of_forall fun x => ?_
      have hc : (fun y => f (q.splice x y)) = (q.splice x ⁻¹' S).indicator
          (fun _ => (q.mass S x)⁻¹) := by
        ext y
        by_cases h : q.splice x y ∈ S <;> simp [f,h,q.mass_splice]
      change Integrable (fun y => f (q.splice x y)) P
      rw [hc]
      exact (integrable_const _).indicator (q.meas x hS)
    · change Integrable (fun x => ∫ y, ‖f (q.splice x y)‖ ∂P) P
      simp only [Real.norm_eq_abs,abs_of_nonneg (h₀ _)]
      change Integrable (q.avg f) P
      rw [he]
      exact (integrable_const _).indicator hm
  refine ⟨(integrable_indicator_iff hS).mp hi,?_⟩
  rw [← integral_indicator hS,← q.integral hi,he, integral_indicator_const _ hm,
    smul_eq_mul,mul_one]

end FPP3
