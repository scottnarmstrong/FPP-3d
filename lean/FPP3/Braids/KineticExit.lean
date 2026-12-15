module

public import FPP3.Braids.RemoteExchange
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exact excess of a broken kinetic chord
-/

public section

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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

theorem broken_kinetic_identity (hs : 0 < s) (ht : 0 < t) (x y z : BraidSpace) :
    2*s*t*(s+t) * (kinetic s x z + kinetic t z y - kinetic (s+t) x y) =
      ‖t • (z-x) + s • (z-y)‖^2 := by
  have he : ‖x-y‖^2 = ‖z-x‖^2 - 2*⟪z-x,z-y⟫ + ‖z-y‖^2 := by
    rw [← norm_sub_sq_real,show z-x-(z-y) = y-x by abel,norm_sub_rev]
  rw [kinetic,kinetic,kinetic,dist_comm x z,dist_eq_norm,dist_eq_norm,dist_eq_norm,
    he,norm_add_sq_real,real_inner_smul_left,real_inner_smul_right,
    norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_of_pos hs,abs_of_pos ht]
  field_simp
  ring

theorem broken_radius (hs : 0 < s) (ht : 0 < t)
    (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) (z : BraidSpace) :
    (s+t)*(‖z‖-B) ≤ ‖t • (z-x) + s • (z-y)‖ := by
  have he : (s+t) • z = t • (z-x) + s • (z-y) + (t • x + s • y) := by
    rw [add_smul,smul_sub,smul_sub]
    abel
  have hh : ‖(s+t) • z‖ ≤ ‖t • (z-x) + s • (z-y)‖ + (‖t • x‖ + ‖s • y‖) := by
    rw [he]
    exact (norm_add_le _ _).trans (add_le_add le_rfl (norm_add_le _ _))
  simp only [norm_smul,Real.norm_eq_abs,abs_of_pos hs,abs_of_pos ht,
    abs_of_pos (add_pos hs ht)] at hh
  linarith only [hh,mul_le_mul_of_nonneg_left hx ht.le,mul_le_mul_of_nonneg_left hy hs.le]

theorem kinetic_exit (hs : 0 < s) (ht : 0 < t)
    (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) (hz : B ≤ ‖z‖) :
    (‖z‖-B)^2 ≤ 2*(s+t)*(kinetic s x z + kinetic t z y - kinetic (s+t) x y) := by
  have he := pow_le_pow_left₀ (mul_nonneg (add_pos hs ht).le (sub_nonneg.mpr hz))
    (broken_radius hs ht hx hy z) 2
  rw [mul_pow,← broken_kinetic_identity hs ht] at he
  have hh : s*t ≤ (s+t)^2 := by nlinarith only [sq_nonneg s,sq_nonneg t,mul_pos hs ht]
  apply le_of_mul_le_mul_left _ (mul_pos hs ht)
  exact ((mul_le_mul_of_nonneg_right hh (sq_nonneg _)).trans he).trans_eq (by ring)

end FPP3
