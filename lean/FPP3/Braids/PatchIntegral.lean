module

public import Mathlib.MeasureTheory.Integral.Bochner.Set
public import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Squared errors controlled off a small exceptional set
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter Metric Real
open scoped ENNReal Topology Function

namespace FPP3

variable {X : Type*} [MeasurableSpace X] {μ : Measure X}
    {B δ ε η : ℝ} {D : Set X} {F : X → ℝ}


theorem square_error [IsFiniteMeasure μ] (hD : MeasurableSet D)
    (hB : ∀ x, |F x| ≤ B) (h : ∀ x ∉ D, |F x| ≤ δ) :
    (∫ x, (F x)^2 ∂μ) ≤ μ.real univ * δ^2 + μ.real D * B^2 := by
  let G := fun x => δ^2 + D.indicator (fun _ => B^2) x
  have hi := integrable_const (μ := μ) (δ^2)
  have hj := (integrable_const (μ := μ) (B^2)).indicator hD
  have hh (x : X) : (F x)^2 ≤ G x := by
    unfold G
    by_cases hx : x ∈ D
    · rw [indicator_of_mem hx]
      refine le_trans ?_ (le_add_of_nonneg_left (sq_nonneg _))
      simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (hB x) 2
    · rw [indicator_of_notMem hx,add_zero]
      simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg _) (h x hx) 2
  calc
    _ ≤ ∫ x, G x ∂μ := integral_mono_of_nonneg
      (Eventually.of_forall fun x => sq_nonneg _) (hi.add hj) (Eventually.of_forall hh)
    _ = _ := by
      unfold G
      rw [integral_add hi hj,integral_const,integral_indicator_const _ hD,smul_eq_mul,smul_eq_mul]

theorem square_error_tolerance (μ : Measure X) (B : ℝ) (hε : 0 < ε) :
    ∃ δ η : ℝ, 0 < δ ∧ 0 < η ∧ ∀ D : Set X, μ.real D ≤ η →
      μ.real univ * δ^2 + μ.real D * B^2 ≤ ε := by
  have hm : 0 ≤ μ.real univ := measureReal_nonneg
  let d := ε / 2 / (μ.real univ + 1)
  let r := ε / 2 / (B^2 + 1)
  have hd : 0 < d := by unfold d; positivity
  have hr : 0 < r := by unfold r; positivity
  refine ⟨√d,r,sqrt_pos_of_pos hd,hr,?_⟩
  intro D hD
  rw [sq_sqrt hd.le]
  have h₁ : d * (μ.real univ + 1) = ε/2 := div_mul_cancel₀ _ (by positivity)
  have h₂ : r * (B^2 + 1) = ε/2 := div_mul_cancel₀ _ (by positivity)
  linarith only [h₁,h₂,hd,hr,mul_le_mul_of_nonneg_right hD (sq_nonneg B)]

end FPP3
