module

public import FPP3.Braids.FiberBox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A frame for the scaled axial window
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}

noncomputable def axisFrame (L t : ℝ) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  AffineIsometryEquiv.constVAdd ℝ (Pt 2) ((t*L) • e₁)

theorem axisFrame_start (L W t : ℝ) : axisFrame L t 0 = braidPoint L W t 0 := by
  rw [braidPoint_axis]
  simp [axisFrame]

theorem axisFrame_end (L W t u : ℝ) :
    axisFrame L t (((u-t)*L) • e₁) = braidPoint L W u 0 := by
  simp only [braidPoint_axis,axisFrame,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,← add_smul]
  ring_nf

theorem axisFrame_tr (L W t s : ℝ) (z : BraidSpace) :
    Pt.tr ((axisFrame L t).symm (braidPoint L W s z)) = W • z := by
  have hh (v : Pt 2) : Pt.tr (axisFrame L t v) = Pt.tr v := by
    simp only [axisFrame,AffineIsometryEquiv.coe_constVAdd,vadd_eq_add,Pt.tr_add,
      IsotropicVariance.Paper.Proofs.Localization.Pt.tr_smul_e₁,zero_add]
  rw [← hh,(axisFrame L t).apply_symm_apply,braidPoint_tr]

theorem axisFrame_radius (hW : 0 ≤ W) (L t s : ℝ) (z : BraidSpace) :
    ‖Pt.tr ((axisFrame L t).symm (braidPoint L W s z))‖ = W * ‖z‖ := by
  rw [axisFrame_tr,norm_smul,Real.norm_of_nonneg hW]

end FPP3
