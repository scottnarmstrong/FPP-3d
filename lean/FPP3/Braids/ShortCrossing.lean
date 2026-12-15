module

public import FPP3.Braids.SubrecordDuration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confined zero-to-zero passages on short intervals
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
variable {η : ℝ} {i₀ : RationalStep}

def ballCrossing (a b : ℚ) (H D : ℝ) : Set RationalField :=
  confinedCrossing (closedBall 0 H) a b 0 0 D

theorem ballCrossing_measurable (hab : a < b) (H D : ℝ) :
    MeasurableSet (ballCrossing a b H D) :=
  spatialActionInfo_le _ _ (confinedCrossing_spatial isClosed_closedBall hab 0 0 D)

theorem ballCrossing_restrict (a b : ℚ) (H D : ℝ) :
    restrictRational a b ⁻¹' ballCrossing a b H D = ballCrossing a b H D :=
  windowHit_restrict le_rfl le_rfl _ _ _

theorem ballCrossing_mono (hX : GlobalEnvelope X) (hab : a ≤ b) (hr : H ≤ R) (hd : D ≤ K)
    (h : X ∈ ballCrossing a b H D) : X ∈ ballCrossing a b R K := by
  obtain ⟨w,h₁,h₂,hw,ha⟩ := (confinedCrossing_iff hX hab).mp h
  exact (confinedCrossing_iff hX hab).mpr
    ⟨w,h₁,h₂,fun i hi => closedBall_subset_closedBall hr (hw i hi),
      fun L hL => (ha L hL).trans hd⟩

theorem short_origin_confined (h : LinearEnvelope X a b K) (hK : 0 ≤ K) (hab : a ≤ b)
    (ht : ((b:ℝ)-a)*(5*K+1)^2 ≤ 1) (hl : w a = 0) (hr : w b = 0)
    (ha : ActionLe X w (Icc a b) a b K) (hu : u ∈ Icc a b) :
    ‖w u‖ ≤ 1 := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hab).mp ha
  have he : 0 ≤ (b:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast hab)
  have h₁ := (h.potential hK he le_rfl le_rfl hu.1 hu.2 w
    (by positivity : 0 ≤ 5*K+1)).trans
    (budget_link hp' (left_mem_Icc.mpr hab) hu hu.1)
  have h₂ := (h.potential hK he le_rfl hu.1 hu.2 le_rfl w (le_refl 0)).trans
    (budget_link hp' hu (right_mem_Icc.mpr hab) hu.2)
  rw [hl,norm_zero] at h₁
  rw [hr,norm_zero] at h₂
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 3*K+1)
  linarith only [h₁,h₂,hp,ht]

theorem short_origin_crossing (hX : RegularField X) (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hab : a < b) (ht : ((b:ℝ)-a)*(5*K+1)^2 ≤ 1) :
    X ∈ ballCrossing a b 1 K := by
  have he := (abs_le.mp (h a b le_rfl hab le_rfl 0 0)).2
  rw [rationalError,rationalCost_apply _ hab] at he
  simp only [kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,
    norm_zero,add_zero,mul_one] at he
  obtain ⟨w,hl,hr,ha⟩ := (rational_action_min hX.1 hab 0 0 K).mp he
  refine (confinedCrossing_iff hX.2.1 hab.le).mpr ⟨w,hl,hr,?_,ha⟩
  intro u hu
  rw [mem_closedBall,dist_zero_right]
  exact short_origin_confined h hK hab.le ht hl hr ha hu

end FPP3
