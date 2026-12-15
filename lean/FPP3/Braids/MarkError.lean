module

public import FPP3.Braids.MarkCylinder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The renewal error is sublinear in the crossing level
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


theorem markError_nonneg (hL : 0 ≤ L₀) (hH : 0 ≤ H) : 0 ≤ markError L₀ H :=
  localErrorBound_nonneg hL (by norm_num) (by positivity)

theorem markError_small (L : ℝ) (hδ : 0 < δ) :
    ∀ᶠ H : ℝ in atTop, markError L H ≤ δ*H := by
  let A := L * (13:ℝ)^((58:ℝ)/100) * (3:ℝ)^((1:ℝ)/100)
  filter_upwards [eventually_gt_atTop (0:ℝ),
    (tendsto_rpow_atTop (by norm_num : (0:ℝ)<97/100)).eventually
      (eventually_ge_atTop (A/δ))] with H hH hh
  have he : markError L H = A * H^((3:ℝ)/100) := by
    unfold markError localErrorBound A
    rw [Real.mul_rpow (by norm_num) (by positivity),← Real.rpow_natCast_mul hH.le,
      show ((3:ℕ):ℝ)*((1:ℝ)/100)=3/100 by norm_num]
    ring
  rw [he]
  have hl := (div_le_iff₀ hδ).mp hh
  refine (mul_le_mul_of_nonneg_right hl (by positivity : 0 ≤ H^((3:ℝ)/100))).trans_eq ?_
  rw [mul_comm _ δ,mul_assoc,← Real.rpow_add hH,
    show (97:ℝ)/100+3/100=1 by norm_num,Real.rpow_one]

theorem mark_crossing_interval (hr : 0 < r) (hy : centerValid r y₀) :
    markStart r y₀ ≤ worldTime r (centerTime r y₀) (-5) ∧
    worldTime r (centerTime r y₀) (-4) ≤ markStop r y₀ := by
  obtain ⟨hl,hu⟩ := hy
  unfold worldTime markStart markStop
  constructor
  · exact max_le (by linarith only [hr,hl]) (by linarith only [hr])
  exact le_min (by linarith only [hr,hu]) (by linarith only [hr])

theorem MarkErrorControl.crossing (h : MarkErrorControl ν r L₀ H y₀ X)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (hH : 2 ≤ H)
    (hy : centerValid r y₀) :
    CylinderError (localField ν hr (centerTime r y₀) (centerPosition (localWidth ν r) y₀) X)
      (-5) (-4) 0 (3*H) (markError L₀ H) := by
  have hW := localWidth_pos hν (by exact_mod_cast hr) hr'
  obtain ⟨hl,hu⟩ := mark_crossing_interval hr hy
  apply CylinderError.localize hν hr hr'
  exact CylinderError.mono h hl hu
    (mul_le_mul_of_nonneg_right (by linarith only [hH,cube_gap hH]) hW.le) le_rfl

end FPP3
