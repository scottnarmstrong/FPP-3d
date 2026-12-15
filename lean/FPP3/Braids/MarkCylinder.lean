module

public import FPP3.Braids.WorldCorrection
public import FPP3.Braids.LocalHorizonTimes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform correction estimate over the full renewal cylinder
-/

@[expose] public section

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


theorem LocalCorrection.cylinder (h : LocalCorrection (localField ν hr t z X) r L₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (hh : LocalHorizon r (localTime r t a) (localTime r t b) D) (hR : 1 ≤ R) :
    CylinderError X a b z (R*localWidth ν r) (localErrorBound L₀ D R * localGauge ν r) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hu := localTime_strict hr t
  intro d e hd hde he x y hx hy
  have h₁ : ‖localPoint (localWidth ν r) z x‖ ≤ R := by
    rwa [localPoint_norm hW,div_le_iff₀ hW]
  have h₂ : ‖localPoint (localWidth ν r) z y‖ ≤ R := by
    rwa [localPoint_norm hW,div_le_iff₀ hW]
  have hf := h.uniform hL (hh.sub (hu.monotone hd) (hu.monotone he)) (hu hde) hR h₁ h₂
  rw [localField_world_error hν hr hr' _ _ _ (hu hde),worldTime_local hr,worldTime_local hr,
    worldPoint_local hW,worldPoint_local hW,abs_div,abs_of_pos hQ,div_le_iff₀ hQ] at hf
  exact hf

theorem mark_horizon (hr : 0 < r) (ht : t ∈ Icc (0:ℚ) 1) (z : BraidSpace) (W : ℝ) :
    LocalHorizon r (localTime r t (markStart r (markCenter r W t z)))
      (localTime r t (markStop r (markCenter r W t z))) 13 := by
  have hl : 0 ≤ markStart r (markCenter r W t z) := le_max_left _ _
  have hu : markStop r (markCenter r W t z) ≤ 1 := min_le_left _ _
  obtain ⟨hl',hu'⟩ := localTime_bounds hr ht hl hu
  obtain ⟨h₁,h₂⟩ := markCenter_time hr W t z
  refine ⟨by norm_num,hl',hu',?_,?_⟩
  · have hh : (-13:ℚ) ≤ localTime r t (markStart r (markCenter r W t z)) := by
      rw [localTime,le_div_iff₀ hr]
      linarith only [h₂,show centerTime r (markCenter r W t z)-12*r ≤
        markStart r (markCenter r W t z) from le_max_right _ _]
    exact_mod_cast hh
  have hh : localTime r t (markStop r (markCenter r W t z)) ≤ (13:ℚ) := by
    rw [localTime,div_le_iff₀ hr]
    linarith only [h₁,hr,show markStop r (markCenter r W t z) ≤
      centerTime r (markCenter r W t z)+12*r from min_le_right _ _]
  exact_mod_cast hh

noncomputable def markError (L H : ℝ) := localErrorBound L 13 (3*H^3)

def MarkErrorControl (ν : ProbabilityMeasure RationalField) (r : ℚ) (L H : ℝ)
    (y : MarkCenter) (X : RationalField) : Prop :=
  CylinderError X (markStart r y) (markStop r y) (centerPosition (localWidth ν r) y)
    (2*H^3*localWidth ν r) (markError L H*localGauge ν r)

theorem LocalCorrection.markErrorControl (h : LocalCorrection (localField ν hr t z X) r L₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 2 ≤ H) :
    MarkErrorControl ν r L₀ H (markCenter r (localWidth ν r) t z) X := by
  have hW := localWidth_pos hν (by exact_mod_cast hr) hr'
  have hh := h.cylinder hν hr' hL (mark_horizon hr ht z (localWidth ν r))
    (show 1 ≤ 3*H^3 by linarith only [hH,cube_gap hH])
  apply hh.shift
  rw [dist_comm]
  have hp := mul_le_mul_of_nonneg_right (show 1 ≤ H^3 by linarith only [hH,cube_gap hH]) hW.le
  linarith only [markCenter_position hW r t z,hp]

end FPP3
