module

public import FPP3.Braids.GlobalEnvelope
public import FPP3.Braids.BudgetEquivalence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A bounded action confines the entire path, including a free final endpoint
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ} {u : ℚ}

theorem budget_link (hp : FitsBudget X (fun i => (w i,p₀ i)) S)
    (hd : d ∈ S) (he : e ∈ S) (hde : d ≤ e) :
    linkCost X w d e ≤ p₀ e - p₀ d := by
  rcases hde.eq_or_lt with rfl | hde
  · rw [linkCost_self,sub_self]
  rw [linkCost_strict _ _ hde]
  exact hp _ hd _ he hde

theorem LinearEnvelope.potential (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hd : a ≤ d) (hde : d ≤ e) (he : e ≤ b) (w : RationalTrajectory) (hu : 0 ≤ v) :
    (v-K)*‖w e‖ - (v+K)*‖w d‖ - K - H*v^2/2 ≤ linkCost X w d e := by
  rcases hde.eq_or_lt with rfl | hde
  · rw [linkCost_self]
    have h₁ : 0 ≤ K*‖w d‖ := by positivity
    have h₂ : 0 ≤ H*v^2 := by positivity
    linarith only [h₁,h₂,hK]
  rw [linkCost_strict _ _ hde]
  have ht : 0 < (e:ℝ) - d := sub_pos.mpr (by exact_mod_cast hde)
  have he' : (e:ℝ)-d ≤ H := (sub_le_sub (by exact_mod_cast he) (by exact_mod_cast hd)).trans hT
  have hh := dist_triangle 0 (w d) (w e)
  rw [dist_zero_left,dist_zero_left] at hh
  linarith only [h.lower hd hde he (w d) (w e),kinetic_potential ht (w d) (w e) v,
    mul_le_mul_of_nonneg_right he' (sq_nonneg v),mul_le_mul_of_nonneg_left hh hu]

noncomputable def confinementRadius (H K B D : ℝ) : ℝ :=
  |D| + (4*K+1)*B + 2*K + H*(3*K+1)^2

theorem confinementRadius_nonneg (hH : 0 ≤ H) (hK : 0 ≤ K) (hB : 0 ≤ B) (D : ℝ) :
    0 ≤ confinementRadius H K B D := by
  unfold confinementRadius
  positivity

theorem budget_confinement (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hp : FitsBudget X (fun i => (w i,p₀ i)) S) (ha : a ∈ S) (hb : b ∈ S)
    (hu : u ∈ S) (hu' : u ∈ Icc a b) (hx : ‖w a‖ ≤ B) (hD : p₀ b - p₀ a ≤ D) :
    ‖w u‖ ≤ confinementRadius H K B D := by
  have h₁ := (h.potential hK hH hT le_rfl hu'.1 hu'.2 w
    (by positivity : 0 ≤ 3*K+1)).trans (budget_link hp ha hu hu'.1)
  have h₂ := (h.potential hK hH hT hu'.1 hu'.2 le_rfl w hK).trans
    (budget_link hp hu hb hu'.2)
  have h₃ := mul_le_mul_of_nonneg_left hx (by positivity : 0 ≤ 4*K+1)
  have h₄ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hK
    (by linarith : K ≤ 3*K+1) 2) hH
  unfold confinementRadius
  linarith only [h₁,h₂,h₃,h₄,hD,le_abs_self D]

theorem action_confinement (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hu : u ∈ Icc a b) (hx : ‖w a‖ ≤ B)
    (hw : ActionLe X w (Icc a b) a b D) :
    ‖w u‖ ≤ confinementRadius H K B D := by
  have hab := hu.1.trans hu.2
  obtain ⟨p,hp,hp'⟩ := (actionLe_interval_iff hab).mp hw
  exact budget_confinement h hK hH hT hp' (left_mem_Icc.mpr hab)
    (right_mem_Icc.mpr hab) hu hu hx hp

end FPP3
