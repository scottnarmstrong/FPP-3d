module

public import FPP3.Braids.FreeSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A logarithmic scale for near-minimizer tolerances
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


theorem PowerBound.exp_gap (hf : PowerBound f) (hab : s < t) (hδ : 0 < δ) :
    ∀ᶠ u : ℝ in atTop, f u * exp (s*u) ≤ δ*exp (t*u) := by
  filter_upwards [hf.exp_small (sub_pos.mpr hab) hδ] with u hu
  refine le_trans ?_ (mul_le_mul_of_nonneg_right hu (exp_pos (t*u)).le)
  rw [mul_assoc,← Real.exp_add,show -(t-s)*u+t*u = s*u by ring]

noncomputable def expMesh (t : ℝ) : ℕ := ⌈exp (4*t)⌉₊

theorem expMesh_pos (t : ℝ) : 0 < expMesh t := Nat.ceil_pos.mpr (exp_pos _)

theorem expMesh_upper (ht : 0 ≤ t) : (expMesh t:ℝ)+1 ≤ 3*exp (4*t) := by
  have hh : (expMesh t:ℝ) < exp (4*t)+1 := Nat.ceil_lt_add_one (exp_pos _).le
  linarith only [hh,Real.one_le_exp_iff.mpr (by positivity : 0 ≤ 4*t)]

theorem expMesh_lower (t : ℝ) : √(1/(expMesh t:ℝ)) ≤ exp (-2*t) := by
  refine (Real.sqrt_le_iff).mpr ⟨(exp_pos _).le,?_⟩
  have hp := Nat.cast_pos (α := ℝ) |>.mpr (expMesh_pos t)
  rw [div_le_iff₀ hp]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (Nat.le_ceil _) (sq_nonneg _))
  rw [sq,← Real.exp_add,← Real.exp_add,show -2*t + -2*t + 4*t = 0 by ring,Real.exp_zero]

theorem expMesh_error (hf : PowerBound f) (hR : 0 ≤ R) (hδ : 0 < δ) :
    ∀ᶠ t : ℝ in atTop,
      2*f t*√(1/(expMesh t:ℝ))+(4*(1+(f t+R))^3*exp (-2*t)+2*exp (-2*t)) ≤
        δ*exp (-1*t) := by
  have h₁ := powerBound_const zero_le_one
  have h₂ := powerBound_const (by norm_num : (0:ℝ) ≤ 2)
  have h₄ := powerBound_const (by norm_num : (0:ℝ) ≤ 4)
  have hg := ((h₂.mul hf).add (h₄.mul
    ((h₁.add (hf.add (powerBound_const hR))).pow 3))).add h₂
  have he := hg.exp_gap (by norm_num : (-2:ℝ) < -1) hδ
  obtain ⟨_,_,hh⟩ := hf
  filter_upwards [he,hh] with t ht ht'
  refine le_trans (add_le_add (mul_le_mul_of_nonneg_left (expMesh_lower t)
    (mul_nonneg (by norm_num) ht'.1)) le_rfl) ?_
  exact le_trans (by apply le_of_eq; ring) ht

end FPP3
