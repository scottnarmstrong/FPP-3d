module

public import FPP3.Braids.ConnectionEnd
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Connecting a whole ball to its center in either direction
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

theorem sum_connections (hc : RationalComposes X) (hab : a < b)
    {Y : ℕ → BraidSpace} (hY : Y 0 = 0) {U : ℕ → ℝ}
    (hu : ∀ n : ℕ, X (leftConnection hab n) (Y (n+1),Y n) ≤ U n ∧
      X (rightConnection hab n) (Y n,Y (n+1)) ≤ U n)
    (x : BraidSpace) (N : ℕ) :
    rationalCost X a b x 0 ≤
      rationalCost X a (approachLeft a b N) x (Y N) + ∑ n ∈ Finset.range N, U n ∧
    rationalCost X a b 0 x ≤
      rationalCost X (approachRight a b N) b (Y N) x + ∑ n ∈ Finset.range N, U n := by
  induction N with
  | zero => simp [approachLeft_zero,approachRight_zero,hY]
  | succ N ih =>
    rw [Finset.sum_range_succ]
    have hl := rationalCost_triangle hc (approachLeft_mem hab (N+1)).1
      (approachLeft_step hab N) x (Y N) (Y (N+1))
    have hr := rationalCost_triangle hc (approachRight_step hab N)
      (approachRight_mem hab (N+1)).2 (Y N) x (Y (N+1))
    rw [rationalCost_apply _ (approachLeft_step hab N)] at hl
    rw [rationalCost_apply _ (approachRight_step hab N)] at hr
    have hh := hu N
    unfold leftConnection rightConnection at hh
    constructor
    · linarith only [ih.1,hl,hh.1]
    · linarith only [ih.2,hr,hh.2]

def BallConnection (X : RationalField) (a b : ℚ) (W D : ℝ) : Prop :=
  ∀ x, ‖x‖ ≤ W → rationalCost X a b x 0 ≤ D ∧ rationalCost X a b 0 x ≤ D

theorem connected_ball (hX : RegularField X) (hab : a < b) (hρ : 0 < ρ)
    (hr : ρ ≤ 1) (hv : 0 ≤ v) (hW : 0 < W) (hB : W^2 ≤ B *
      (((b:ℝ)-a) * ((b:ℝ)-a)^ρ)) (h : ConnectionControl X ρ v W hab) :
    BallConnection X a b W (connectionTotal ((b:ℝ)-a) ρ v B) := by
  intro x hx
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have hB' : 0 ≤ B := nonneg_of_mul_nonneg_left ((sq_nonneg W).trans hB) (by positivity)
  choose k hk using connectionPoint_cover hW hx
  let Y (n : ℕ) := connectionPoint W n (k n)
  have hs (n : ℕ) :
      X (leftConnection hab n) (Y (n+1),Y n) ≤ connectionIncrement ((b:ℝ)-a) ρ v B n ∧
      X (rightConnection hab n) (Y n,Y (n+1)) ≤ connectionIncrement ((b:ℝ)-a) ρ v B n := by
    have hd := connection_distance hW.le (hk n) (hk (n+1))
    exact ⟨connection_increment hρ hr ht (leftConnection_size hab n) hB hv
      ((dist_comm _ _).trans_le hd) ((h n).1 (k n,k (n+1))),
      connection_increment hρ hr ht (rightConnection_size hab n) hB hv
      hd ((h n).2 (k n,k (n+1)))⟩
  apply max_le_iff.mp
  apply le_of_forall_pos_le_add
  intro ε hε
  obtain ⟨N,hN⟩ := small_end_cost (hX.2.2 a b) hab hW.le hε
  have hl := approachLeft_mem hab N
  have hr' := approachRight_mem hab N
  have h₁ := hN a _ le_rfl hl.1 hl.2
    (by rw [approachLeft,Rat.cast_add,add_sub_cancel_left,gapTime_cast]) x (Y N)
    (Or.inl hx) (hk N)
  have h₂ := hN _ b hr'.1 hr'.2 le_rfl
    (by rw [approachRight,Rat.cast_sub,sub_sub_cancel,gapTime_cast]) (Y N) x
    (Or.inr hx) ((dist_comm _ _).trans_le (hk N))
  have hh := sum_connections hX.1 hab (connectionPoint_zero W (k 0)) hs x N
  have hu := connection_sum ht hρ hv hB' N
  apply max_le
  · exact hh.1.trans ((add_le_add h₁ hu).trans_eq (add_comm _ _))
  · exact hh.2.trans ((add_le_add h₂ hu).trans_eq (add_comm _ _))

end FPP3
