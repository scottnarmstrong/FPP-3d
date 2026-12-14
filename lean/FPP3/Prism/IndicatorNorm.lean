module

public import FPP3.Prism.RecordLikelihood
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.CondJensen
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A conditional bound on every finite block of a marked event
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter

namespace FPP3

variable {Ω ι β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {D : Ω → β} {d : β} {E : Set Ω}
  {F : Ω → ι → ℝ} {M R : ℝ} {J : Finset ι}

theorem condExp_indicator_norm {Y : Type*} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    [CompleteSpace Y] {G : Ω → Y} (hE : MeasurableSet E)
    (hi : Integrable G P) (hb : ∀ x, ‖G x‖ ≤ M) :
    ∀ᵐ x ∂P, ‖P[E.indicator G | m] x‖ ≤ M * eventMass P m E x := by
  let e := E.indicator (fun _ => (1:ℝ))
  have he : Integrable e P := (integrable_const _).indicator hE
  have hh : (fun x => ‖E.indicator G x‖) ≤ᵐ[P] M • e := by
    refine ae_of_all _ fun x => ?_
    by_cases h : x ∈ E
    · simpa only [e,Pi.smul_apply,smul_eq_mul,indicator_of_mem h,mul_one] using hb x
    simp only [e,Pi.smul_apply,smul_eq_mul,indicator_of_notMem h,norm_zero,mul_zero,le_refl]
  have hv := condExp_mono (m := m) (hi.indicator hE).norm (he.const_mul M) hh
  filter_upwards [norm_condExp_le (m := m) (μ := P) (E.indicator G),hv,
    condExp_smul (μ := P) M e m] with x hx hy hz
  exact hx.trans (hy.trans_eq hz)

theorem conditional_block_sq (hE : MeasurableSet E) (hf : Measurable F)
    (hR : 0 ≤ R) (hb : ∀ x, (∑ i ∈ J, F x i^2) ≤ R) :
    ∀ᵐ x ∂P, (∑ i ∈ J, (P[E.indicator (fun y => F y i) | m] x)^2) ≤
      R * (eventMass P m E x)^2 := by
  classical
  let G : Ω → EuclideanSpace ℝ J := fun x => WithLp.toLp 2 (fun i : J => F x i.1)
  have hg : Measurable G :=
    (WithLp.measurable_toLp 2 _).comp (Measurable.of_eval fun i : J =>
      (measurable_pi_apply i.1).comp hf)
  have hu (x : Ω) : ‖G x‖ ≤ √R := by
    rw [← sq_le_sq₀ (norm_nonneg _) (sqrt_nonneg _),sq_sqrt hR,EuclideanSpace.real_norm_sq_eq]
    exact (J.sum_attach (fun i => F x i^2)).le.trans (hb x)
  have hi : Integrable G P := Integrable.of_bound hg.aestronglyMeasurable _ (ae_of_all _ hu)
  have he (i : J) : ∀ᵐ x ∂P, (P[E.indicator G | m] x) i =
      P[E.indicator (fun y => F y i.1) | m] x := by
    let T := EuclideanSpace.proj (𝕜 := ℝ) i
    have hh := T.comp_condExp_comm (m := m) (hi.indicator hE)
    rw [← indicator_comp_of_zero (map_zero T)] at hh
    exact hh
  filter_upwards [condExp_indicator_norm (m := m) hE hi hu,ae_all_iff.mpr he] with x hx hx'
  have hh := pow_le_pow_left₀ (norm_nonneg _) hx 2
  rw [EuclideanSpace.real_norm_sq_eq,mul_pow,sq_sqrt hR] at hh
  simp_rw [hx'] at hh
  exact (J.sum_attach (fun i => (P[E.indicator (fun y => F y i) | m] x)^2)).symm.le.trans hh

end FPP3
