module

public import FPP3.Braids.RowControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Kinetic control of the largest displacement in a row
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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}

def UnitSteps (τ : ℕ → ℚ) (N : ℕ) : Prop :=
  StrictMono τ ∧ ∀ j < N, (τ (j+1):ℝ)-τ j ≤ 1

theorem row_peak (w : RowPath τ N) :
    ∃ k : ℕ, k ≤ N ∧ ∀ j ≤ N, ‖w.val (τ j)‖ ≤ ‖w.val (τ k)‖ := by
  obtain ⟨k,hk,h⟩ := Finset.exists_max_image (Finset.range (N+1))
    (fun j => ‖w.val (τ j)‖) (by simp)
  exact ⟨k,Nat.lt_succ_iff.mp (Finset.mem_range.mp hk),
    fun j hj => h j (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))⟩

theorem prefix_sum (G : ℕ → ℝ) (N : ℕ) :
    ∑ j : Fin N, (G (j.val+1) - G j.val) = G N - G 0 := by
  rw [Fin.sum_univ_eq_sum_range (fun j => G (j+1)-G j)]
  exact Finset.sum_range_sub G N

theorem RowControl.potential (h : RowControl τ F A v) (hτ : UnitSteps τ N)
    (hA : 0 ≤ A) (hv : 0 ≤ v) (w : RowPath τ N)
    (hk : k ≤ N) (hh : ∀ j ≤ N, ‖w.val (τ j)‖ ≤ H) (ht : 0 ≤ t) :
    t*‖w.val (τ k)‖ - N*(A*(v+32)*(1+2*H) + t^2/2) ≤ rowTravel τ F w := by
  let G (j : ℕ) := t * ‖w.val (τ (min j k))‖
  let B := A*(v+32)*(1+2*H)
  have he (j : Fin N) : G (j.val+1) - G j.val - (B+t^2/2) ≤
      linkCost (F j) w.val (τ j.val) (τ (j.val+1)) := by
    have hu {u : ℝ} (hu : 0 ≤ u) := (h j).link_lower (hτ.1 (Nat.lt_succ_self _)) (hτ.2 _ j.isLt)
      hA hv (hh _ j.isLt.le) (hh _ j.isLt) hu
    by_cases hj : j.val < k
    · simp only [G,B,min_eq_left hj.le,min_eq_left (show j.val+1 ≤ k from hj)]
      exact hu ht
    · have hj' := le_of_not_gt hj
      simp only [G,B,min_eq_right hj',min_eq_right (hj'.trans (Nat.le_succ _)),sub_self]
      linarith only [hu (le_refl 0),sq_nonneg t]
  have hg := Finset.sum_le_sum (s := Finset.univ) (fun j _ => he j)
  rw [Finset.sum_sub_distrib,prefix_sum,Finset.sum_const,Finset.card_univ,
    Fintype.card_fin,nsmul_eq_mul] at hg
  simp only [G,min_eq_right hk,zero_min,w.property.1,norm_zero,mul_zero,sub_zero] at hg
  exact hg

noncomputable def rowLoss (N : ℕ) (K : ℝ) : ℝ :=
  N*(K+(2*N*K+1)^2/2)

theorem RowControl.position (h : RowControl τ F A v) (hτ : UnitSteps τ N)
    (hA : 0 ≤ A) (hv : 0 ≤ v) (w : RowPath τ N) (hj : j ≤ N) :
    ‖w.val (τ j)‖ ≤ rowTravel τ F w + rowLoss N (A*(v+32)) := by
  obtain ⟨k,hk,hh⟩ := row_peak w
  have he := h.potential hτ hA hv w hk hh
    (by positivity : 0 ≤ 2*(N:ℝ)*(A*(v+32))+1)
  unfold rowLoss
  linarith only [he,hh j hj]

theorem RowControl.bddBelow (h : RowControl τ F A v) (hτ : UnitSteps τ N)
    (hA : 0 ≤ A) (hv : 0 ≤ v) :
    BddBelow (range (rowTravel τ F)) := by
  refine ⟨-rowLoss N (A*(v+32)),forall_mem_range.mpr fun w => ?_⟩
  have he := (norm_nonneg _).trans (h.position hτ hA hv w (Nat.zero_le _))
  linarith only [he]

end FPP3
