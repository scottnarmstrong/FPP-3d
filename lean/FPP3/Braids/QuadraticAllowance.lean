module

public import FPP3.Braids.RationalExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adding a nonnegative quadratic allowance to a signed observable
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F G : Ω → ℝ} {a b ε K A : ℝ}

theorem quadratic_allowance (hε : 0 < ε) (h : a^2 ≤ b) :
    0 ≤ 1/ε + ε*b + a := by
  apply nonneg_of_mul_nonneg_left _ hε
  rw [add_mul,add_mul,div_mul_cancel₀ _ hε.ne']
  linarith only [sq_nonneg (ε*a+1),sq_nonneg (ε*a),mul_le_mul_of_nonneg_left h (sq_nonneg ε)]

theorem integrable_quadratic [IsFiniteMeasure P] (hF : Measurable F) (hG : Integrable G P)
    (h : ∀ ω, F ω ^ 2 ≤ G ω) : Integrable F P := by
  refine ((integrable_const (1:ℝ)).add hG).mono' hF.aestronglyMeasurable (ae_of_all _ ?_)
  intro ω
  rw [Real.norm_eq_abs]
  change |F ω| ≤ 1 + G ω
  exact abs_le.mpr ⟨by linarith only [sq_nonneg (F ω+1),h ω,sq_nonneg (F ω)],
    by linarith only [sq_nonneg (F ω-1),h ω,sq_nonneg (F ω)]⟩

theorem allowance_integral [IsProbabilityMeasure P] (ε : ℝ)
    (hF : Integrable F P) (hG : Integrable G P) :
    Integrable (fun ω => 1/ε + ε*G ω + F ω) P ∧
    (∫ ω, 1/ε + ε*G ω + F ω ∂P) = 1/ε + ε*(∫ ω, G ω ∂P) + (∫ ω, F ω ∂P) := by
  have hh : Integrable (fun ω => 1/ε + ε*G ω) P :=
    (integrable_const (1/ε)).add (hG.const_mul ε)
  refine ⟨hh.add hF,?_⟩
  rw [integral_add hh hF,integral_add (integrable_const _) (hG.const_mul _),
    integral_const,probReal_univ,one_smul,integral_const_mul]

end FPP3
