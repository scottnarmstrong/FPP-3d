module

public import FPP3.Directed.MiddleNoise
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Ordering the minimizers of translates of a random potential
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

open scoped ENNReal RealInnerProductSpace

variable {F : SitePotential} {P : Measure SitePotential} {D : BraidSpace → ℝ}
    {e w : BraidSpace} {r p L : ℝ}

/-- Translating the quadratic penalty by v tilts it by a linear form.
Only differences of penalties occur. -/
def QuadraticPenalty (D : BraidSpace → ℝ) (L : ℝ) : Prop :=
  ∀ z w v : BraidSpace, D (z-v) - D (w-v) = D z - D w - L * ⟪z-w,v⟫

theorem kinetic_penalty (a : ℝ) (x : BraidSpace) : QuadraticPenalty (fun z => kinetic a z x) a⁻¹ := by
  intro z w v
  have he (z : BraidSpace) : dist (z-v) x ^ 2 = ‖z-x‖^2 - 2*⟪z-x,v⟫ + ‖v‖^2 := by
    rw [dist_eq_norm,sub_right_comm,norm_sub_sq_real]
  dsimp only [kinetic]
  rw [he,he,dist_eq_norm,dist_eq_norm]
  simp only [inner_sub_left]
  ring

theorem split_penalty (a b : ℝ) (x y : BraidSpace) :
    QuadraticPenalty (fun z => kinetic a x z + kinetic b z y) (a⁻¹+b⁻¹) := by
  intro z w v
  have h₁ := kinetic_penalty a x z w v
  have h₂ := kinetic_penalty b y z w v
  have hi (z) : kinetic a x z = kinetic a z x := by rw [kinetic,kinetic,dist_comm]
  dsimp only at h₁ h₂ ⊢
  simp only [hi,add_mul]
  linarith only [h₁,h₂]

def SiteMinimum (F : SitePotential) (D : BraidSpace → ℝ) (x : BraidSpace) : Prop :=
  ∀ y, F x + D x ≤ F y + D y

theorem SiteMinimum.tilt (hx : SiteMinimum (movePotential e F) D x)
    (h : QuadraticPenalty D L) (y : BraidSpace) :
    F (x+e) + D (x+e) ≤ F y + D y + L * ⟪x+e-y,e⟫ := by
  have ht := h (x+e) y e
  rw [add_sub_cancel_right] at ht
  have hh : F (x+e) + D x ≤ F (y-e+e) + D (y-e) := hx (y-e)
  rw [sub_add_cancel] at hh
  linarith only [ht,hh]

theorem SiteMinimum.ordered (hx : SiteMinimum (movePotential (r • e) F) D x)
    (hy : SiteMinimum (movePotential (p • e) F) D y) (h : QuadraticPenalty D L)
    (hL : 0 < L) (hrp : r < p) :
    ⟪x+r • e,e⟫ ≤ ⟪y+p • e,e⟫ := by
  have hx' := hx.tilt h (y+p • e)
  have hy' := hy.tilt h (x+r • e)
  rw [real_inner_smul_right,inner_sub_left] at hx' hy'
  apply le_of_mul_le_mul_left _ (mul_pos hL (sub_pos.mpr hrp))
  linarith only [hx',hy']

end FPP3
