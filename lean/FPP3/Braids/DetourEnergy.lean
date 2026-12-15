module

public import FPP3.Braids.DetourCuts
public import FPP3.Braids.KineticTriangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quadratic excess of the two outer legs
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}


theorem kinetic_sum_lower (hu : 0 < u) (hv : 0 < v) (x y z : BraidSpace) :
    (dist x y + dist y z)^2 / (2*(u+v)) ≤ kinetic u x y + kinetic v y z := by
  unfold kinetic
  have ht := add_pos hu hv
  field_simp
  nlinarith only [sq_nonneg (v*dist x y-u*dist y z)]

theorem kinetic_detour (hu : 0 < u) (hv : 0 < v) (ht : u+v ≤ 1) (hH : 0 < H)
    (hx : ‖x‖ ≤ H) (hz : ‖z‖ ≤ H) (hy : 5*H/2 ≤ ‖y‖) :
    kinetic (u+v) x z + H^2 ≤ kinetic u x y + kinetic v y z := by
  have h₁ : 3*H ≤ dist x y + dist y z := by
    have hl := dist_triangle y x 0
    have hr := dist_triangle y z 0
    rw [dist_zero_right,dist_zero_right,dist_comm y x] at hl
    rw [dist_zero_right,dist_zero_right] at hr
    linarith only [hl,hr,hx,hy,hz]
  have h₂ : dist x z ≤ 2*H := by
    have hh := dist_triangle x 0 z
    rw [dist_zero_right,dist_zero_left] at hh
    linarith only [hh,hx,hz]
  refine le_trans ?_ (kinetic_sum_lower hu hv x y z)
  rw [kinetic,le_div_iff₀ (by positivity),add_mul,div_mul_cancel₀ _ (by positivity)]
  nlinarith only [pow_le_pow_left₀ (by positivity) h₁ 2,
    pow_le_pow_left₀ dist_nonneg h₂ 2,mul_le_mul_of_nonneg_left ht (sq_nonneg H),sq_nonneg H]

theorem kineticLink_detour (had : a < d') (hde : d' < e') (heb : e' < b)
    (ht : (b:ℝ)-a ≤ 1) (hH : 0 < H)
    (ha : ‖w a‖ ≤ H) (hb : ‖w b‖ ≤ H) (hd : 5*H/2 ≤ ‖w d'‖) :
    kineticLink w a b + H^2 ≤
      kineticLink w a d' + kineticLink w d' e' + kineticLink w e' b := by
  have hu : 0 < (d':ℝ)-a := sub_pos.mpr (by exact_mod_cast had)
  have hv : 0 < (b:ℝ)-d' := sub_pos.mpr (by exact_mod_cast hde.trans heb)
  have hh := kinetic_detour hu hv (by linarith only [ht]) hH ha hb hd
  rw [show (d':ℝ)-a+((b:ℝ)-d') = (b:ℝ)-a by ring] at hh
  have hh' : kineticLink w a b + H^2 ≤ kineticLink w a d' + kineticLink w d' b := hh
  linarith only [hh',kineticLink_triangle hde.le heb.le w]

end FPP3
