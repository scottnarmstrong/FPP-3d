module

public import FPP3.Braids.RowPotential
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic replacement bound with no selected minimizing path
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
variable {F G : Fin N → RationalField} {A : ℝ}
variable {W₀ : RowPath τ N}

theorem RowControl.price_upper (h : RowControl τ F A v) (hτ : UnitSteps τ N)
    (hA : 0 ≤ A) (hv : 0 ≤ v) :
    rowPrice τ F ≤ N * (A*(v+32)) := by
  refine (ciInf_le (h.bddBelow hτ hA hv) (zeroRowPath τ N)).trans ?_
  have he (j : Fin N) : linkCost (F j) (zeroRowPath τ N).val (τ j.val) (τ (j.val+1)) ≤
      A*(v+32) := by
    have hh := (abs_le.mp ((h j).linear hA hv 0 0)).2
    have hj := hτ.1 (Nat.lt_succ_self j.val)
    rw [rationalError,rationalCost_apply _ hj] at hh
    rw [linkCost_strict _ _ hj]
    simp only [kinetic,dist_self,zero_pow (by decide : 2 ≠ 0),zero_div,sub_zero,
      norm_zero,add_zero,mul_one] at hh
    exact hh
  refine (Finset.sum_le_sum (s := Finset.univ) (fun j _ => he j)).trans_eq ?_
  rw [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]

theorem rowTravel_replace (h : RowControl τ F A v) (h' : RowControl τ G A v)
    (hτ : UnitSteps τ N) (i : Fin N) (he : ∀ j, j ≠ i → F j = G j)
    (w : RowPath τ N) (hh : ∀ j ≤ N, ‖w.val (τ j)‖ ≤ (2:ℝ)^m) :
    rowTravel τ G w ≤ rowTravel τ F w + 2*A*(v+16+16*(m:ℝ)) := by
  classical
  have hj := hτ.1 (Nat.lt_succ_self i.val)
  have hl := (abs_le.mp ((h i) m _ _ (hh _ i.isLt.le) (hh _ i.isLt))).1
  have hr := (abs_le.mp ((h' i) m _ _ (hh _ i.isLt.le) (hh _ i.isLt))).2
  rw [rationalError,rationalCost_apply _ hj] at hl hr
  let f (U : Fin N → RationalField) (j : Fin N) :=
    linkCost (U j) w.val (τ j.val) (τ (j.val+1))
  have hs : ∑ j ∈ Finset.univ.erase i, f F j = ∑ j ∈ Finset.univ.erase i, f G j := by
    refine Finset.sum_congr rfl fun j hj' => ?_
    unfold f
    rw [he _ (Finset.mem_erase.mp hj').1]
  have hu : f G i ≤ f F i + 2*A*(v+16+16*(m:ℝ)) := by
    unfold f
    rw [linkCost_strict _ _ hj,linkCost_strict _ _ hj]
    linarith only [hl,hr]
  have hg (U : Fin N → RationalField) :
      rowTravel τ U w = ∑ j ∈ Finset.univ.erase i, f U j + f U i :=
    (Finset.sum_erase_add _ _ (Finset.mem_univ _)).symm
  rw [hg G,hg F,hs,add_assoc]
  exact add_le_add_right hu _

theorem rowPrice_replace (h : RowControl τ F A v) (h' : RowControl τ G A v)
    (hτ : UnitSteps τ N) (hA : 0 ≤ A) (hv : 0 ≤ v)
    (i : Fin N) (he : ∀ j, j ≠ i → F j = G j)
    (hm : N*(A*(v+32)) + 1 + rowLoss N (A*(v+32)) ≤ (2:ℝ)^m) :
    rowPrice τ G - rowPrice τ F ≤ 2*A*(v+16+16*(m:ℝ)) := by
  apply le_of_forall_pos_le_add
  intro ε hε
  have hn : (range (rowTravel τ F)).Nonempty :=
    ⟨_,mem_range_self (zeroRowPath τ N)⟩
  have hg : rowPrice τ F < rowPrice τ F + min ε 1 := lt_add_of_pos_right _ (by positivity)
  obtain ⟨_,⟨w,rfl⟩,hw⟩ := exists_lt_of_csInf_lt hn hg
  have hh (j : ℕ) (hj : j ≤ N) : ‖w.val (τ j)‖ ≤ (2:ℝ)^m := by
    refine (h.position hτ hA hv w hj).trans ?_
    exact (add_le_add_left (hw.le.trans (add_le_add (h.price_upper hτ hA hv)
      (min_le_right _ _))) _).trans hm
  have hu := (ciInf_le (h'.bddBelow hτ hA hv) w).trans (rowTravel_replace h h' hτ i he w hh)
  change rowPrice τ G ≤ rowTravel τ F w + 2*A*(v+16+16*(m:ℝ)) at hu
  linarith only [hu,hw,min_le_left ε 1]

end FPP3
