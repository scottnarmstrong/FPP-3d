module

public import FPP3.Prism.GaussianTest
public import FPP3.Prism.HorizontalSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrated price differences under the bounded cosine test
-/

public section

open MeasureTheory ProbabilityTheory

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {X Y R S V W : Ω → ℝ} {T : ℝ}

theorem integral_cosine_bounds (hX : Integrable X P) (T : ℝ) :
    0 ≤ (∫ z, cosineTest T (X z) ∂P) ∧ (∫ z, cosineTest T (X z) ∂P) ≤ 4*T^2 :=
  integral_range (integrable_cosineTest hX.aemeasurable T)
    (fun _ => ⟨cosineTest_nonneg T _,cosineTest_le T _⟩)

theorem integral_cosine_move (hT : 0 < T) (hX : Integrable X P) (hY : Integrable Y P)
    (hR : Integrable R P) (hS : Integrable S P) (hV : Integrable V P) (hW : Integrable W P)
    (h : ∀ z, X z - Y z = R z - S z - V z + W z) :
    |(∫ z, cosineTest T (X z) ∂P) - (∫ z, cosineTest T (Y z) ∂P)| ≤
      2*T*((∫ z, |R z| ∂P) + (∫ z, |V z| ∂P)) + 2*T*((∫ z, |S z| ∂P) + (∫ z, |W z| ∂P)) := by
  have hx := integrable_cosineTest hX.aemeasurable T
  have hy := integrable_cosineTest hY.aemeasurable T
  have hi : Integrable (fun z => 2*T*(|R z| + |V z|)) P :=
    (hR.abs.add hV.abs).const_mul _
  have hj : Integrable (fun z => 2*T*(|S z| + |W z|)) P :=
    (hS.abs.add hW.abs).const_mul _
  rw [← integral_sub hx hy,← integral_add hR.abs hV.abs,← integral_add hS.abs hW.abs,
    ← integral_const_mul,← integral_const_mul,← integral_add hi hj]
  refine abs_integral_le_integral_abs.trans (integral_mono (hx.sub hy).abs (hi.add hj) ?_)
  intro z
  refine (cosineTest_lipschitz hT _ _).trans ?_
  simp only [← mul_add,h z]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  refine abs_le.mpr ⟨?_,?_⟩
  · linarith only [neg_le_abs (R z),le_abs_self (S z),le_abs_self (V z),neg_le_abs (W z)]
  linarith only [le_abs_self (R z),neg_le_abs (S z),neg_le_abs (V z),le_abs_self (W z)]

end FPP3
