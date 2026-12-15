module

public import FPP3.Braids.LimitCell
public import FPP3.Braids.MeshCount
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform correction bounds for the consecutive dyadic steps
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}

def StepTail (ν : ProbabilityMeasure RationalField) (α γ C : ℝ) : Prop :=
  ∀ i : RationalStep, stepSize i ≤ 1 → ∀ p q : BraidSpace,
    ∀ a : ℝ, 0 ≤ a →
      (ν : Measure RationalField) {X | C*(stepSize i)^α*a ≤ cellMaximum i p q ((stepSize i)^γ) X} ≤
        ENNReal.ofReal (2*exp (-a))

def WindowCorrection (X : RationalField) (i : RationalStep) (R Z : ℝ) : Prop :=
  ∀ x y, ‖x‖ ≤ R → ‖y‖ ≤ R → |rationalCorrection i X (x,y)| ≤ Z

theorem critical_step_tail (h : HasCellMoments ν) :
    ∃ C : ℝ, 0 < C ∧ StepTail ν ((1:ℝ)/3) ((2:ℝ)/3) C :=
  rational_cell_tails h

theorem step_window_tail (h : StepTail ν α γ C) (hi : stepSize i ≤ 1)
    (hk : 1 ≤ k) (hm : meshRadius k ≤ (stepSize i)^γ) (R : ℕ) (hv : 0 ≤ v) :
    (ν : Measure RationalField).real
      {X | ¬ WindowCorrection X i R (C * (stepSize i)^α * v)} ≤
      ((4*(R:ℝ)+1)^4 * (k:ℝ)^8) * (2*exp (-v)) := by
  let A (p : WindowMesh R k × WindowMesh R k) :=
    {X | C * (stepSize i)^α * v ≤
      cellMaximum i (windowPoint R k p.1) (windowPoint R k p.2) ((stepSize i)^γ) X}
  have hh (p) : (ν : Measure RationalField).real (A p) ≤ 2*exp (-v) :=
    (ENNReal.toReal_mono ENNReal.ofReal_ne_top (h i hi _ _ _ hv)).trans_eq
      (ENNReal.toReal_ofReal (by positivity))
  refine le_trans (finite_failure_union (A := A) ?_ hh)
    (mul_le_mul_of_nonneg_right (mesh_pair_count R hk) (by positivity))
  intro X hx
  by_contra hn
  apply hx
  intro x y h₁ h₂
  obtain ⟨p,hp⟩ := windowPoint_cover hk h₁
  obtain ⟨q,hq⟩ := windowPoint_cover hk h₂
  exact (le_cellMaximum i X (hp.trans hm) (hq.trans hm)).trans
    (le_of_not_gt fun h' => hn (mem_iUnion.mpr ⟨(p,q),h'.le⟩))

def dyadicTime (o : ℚ) (n j : ℕ) : ℚ := o + j / (2:ℚ)^n

noncomputable def dyadicSize (n : ℕ) : ℝ := ((2:ℝ)^n)⁻¹

theorem dyadicSize_pos (n : ℕ) : 0 < dyadicSize n := by
  unfold dyadicSize
  positivity

theorem dyadicSize_le (n : ℕ) : dyadicSize n ≤ 1 :=
  inv_le_one_of_one_le₀ (one_le_pow₀ (by norm_num))

theorem dyadicTime_strict (o : ℚ) (n : ℕ) : StrictMono (dyadicTime o n) := by
  intro i j h
  exact add_lt_add_of_le_of_lt le_rfl (div_lt_div_of_pos_right (by exact_mod_cast h) (by positivity))

def dyadicStep (o : ℚ) (n j : ℕ) : RationalStep :=
  rationalStep (dyadicTime o n j) (dyadicTime o n (j+1))
    (dyadicTime_strict o n (Nat.lt_succ_self j))

theorem dyadicStep_size (o : ℚ) (n j : ℕ) :
    stepSize (dyadicStep o n j) = dyadicSize n := by
  change (dyadicTime o n (j+1) : ℝ) - (dyadicTime o n j : ℝ) = _
  unfold dyadicTime dyadicSize
  push_cast
  ring

theorem dyadic_mesh_radius (hγ : γ ≤ 1) (n : ℕ) :
    meshRadius (2^n) ≤ (dyadicSize n)^γ := by
  have he : meshRadius (2^n) = (dyadicSize n)^2 := by
    unfold meshRadius dyadicSize
    push_cast
    rfl
  rw [he]
  refine (pow_le_of_le_one (dyadicSize_pos n).le (dyadicSize_le n) (by decide : (2:ℕ) ≠ 0)).trans ?_
  simpa only [Real.rpow_one] using
    Real.rpow_le_rpow_of_exponent_ge (dyadicSize_pos n) (dyadicSize_le n) hγ

theorem dyadic_window_tail (h : StepTail ν α γ C) (hγ : γ ≤ 1) (o : ℚ) (m n j : ℕ)
    (hv : 0 ≤ v) :
    (ν : Measure RationalField).real
      {X | ¬ WindowCorrection X (dyadicStep o n j) ((2:ℝ)^m) (C * (dyadicSize n)^α * v)} ≤
      ((4*(2:ℝ)^m+1)^4 * ((2:ℝ)^n)^8) * (2*exp (-v)) := by
  have hi := (dyadicStep_size o n j).le.trans (dyadicSize_le n)
  have he := dyadic_mesh_radius hγ n
  rw [← dyadicStep_size o n j] at he
  have hh := step_window_tail h hi (one_le_pow₀ (by decide : (1:ℕ) ≤ 2)) he (2^m) hv
  rw [dyadicStep_size] at hh
  push_cast at hh
  exact hh

theorem power_two_decay (n : ℕ) :
    ((2:ℝ)^n)^10 * exp (-(16*(n:ℝ))) ≤ 1 := by
  have he : (2:ℝ) ≤ exp 1 := by linarith only [Real.add_one_le_exp 1]
  have hh : ((2:ℝ)^n)^10 ≤ exp (16*(n:ℝ)) := by
    refine (pow_le_pow_left₀ (by positivity)
      (pow_le_pow_left₀ (by positivity) he n) 10).trans ?_
    rw [← exp_nat_mul,← exp_nat_mul]
    exact exp_le_exp.mpr (by push_cast; linarith [Nat.cast_nonneg (α := ℝ) n])
  rw [exp_neg,← div_eq_mul_inv]
  exact (div_le_one (exp_pos _)).mpr hh

theorem dyadic_entropy (v : ℝ) (m n : ℕ) :
    (2:ℝ)^n * (((4*(2:ℝ)^m+1)^4 * ((2:ℝ)^n)^8) *
      (2*exp (-(v + 16 * ((m:ℝ)+(n:ℝ)))))) ≤
      1250 * exp (-v) * ((1:ℝ)/2)^m * ((1:ℝ)/2)^n := by
  have hm : 4*(2:ℝ)^m+1 ≤ 5*2^m := by linarith [one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2) (n := m)]
  have he : ((2:ℝ)^m)^5 * exp (-(16*(m:ℝ))) ≤ 1 :=
    (mul_le_mul_of_nonneg_right
      (pow_le_pow_right₀ (one_le_pow₀ (by norm_num : (1:ℝ) ≤ 2)) (by decide : (5:ℕ) ≤ 10))
      (exp_pos _).le).trans (power_two_decay _)
  have hc := mul_le_mul he (power_two_decay n) (by positivity) (by positivity)
  rw [one_mul] at hc
  refine le_trans (b := (2:ℝ)^n * (((5*(2:ℝ)^m)^4 * ((2:ℝ)^n)^8) *
      (2*exp (-(v + 16 * ((m:ℝ)+(n:ℝ))))))) ?_ ?_
  · exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
      (pow_le_pow_left₀ (by positivity) hm 4) (by positivity)) (by positivity)) (by positivity)
  · have hh : -(v + 16 * ((m:ℝ)+(n:ℝ))) = -v + (-(16*(m:ℝ)) + -(16*(n:ℝ))) := by ring
    rw [hh,exp_add,exp_add,div_pow,div_pow,one_pow,one_pow]
    field_simp
    linarith only [hc,mul_le_mul_of_nonneg_left hc (exp_pos (-v)).le]

theorem geometric_union_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {A : ℕ → Set Ω} (hC : 0 ≤ C)
    (h : ∀ n : ℕ, P.real (A n) ≤ C*((1:ℝ)/2)^n) :
    P.real (⋃ n, A n) ≤ C * 2 := by
  have he (n : ℕ) : P (A n) ≤ ENNReal.ofReal (C * ((1:ℝ)/2)^n) := by
    have hh := ENNReal.ofReal_le_ofReal (h n)
    rwa [measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)] at hh
  have hh := (measure_iUnion_le A).trans (ENNReal.tsum_le_tsum he)
  have hs : Summable (fun n : ℕ => C * ((1:ℝ)/2)^n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
  rw [← ENNReal.ofReal_tsum_of_nonneg (fun _ => by positivity) hs,
    tsum_mul_left,tsum_geometric_two] at hh
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hh).trans_eq
    (ENNReal.toReal_ofReal (by positivity))

theorem geometric_double_union {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {A : ℕ → ℕ → Set Ω} (hC : 0 ≤ C)
    (h : ∀ m n : ℕ, P.real (A m n) ≤ C*((1:ℝ)/2)^m*((1:ℝ)/2)^n) :
    P.real (⋃ m, ⋃ n, A m n) ≤ C * 4 := by
  refine le_trans (b := C*2*2) (geometric_union_bound (by positivity) ?_) (by linarith)
  intro m
  exact (geometric_union_bound (by positivity) (h m)).trans_eq (by ring)

def DyadicControl (X : RationalField) (o : ℚ) (α C v : ℝ) : Prop :=
  ∀ m n j : ℕ, j < 2^n → WindowCorrection X (dyadicStep o n j) ((2:ℝ)^m)
      (C * (dyadicSize n)^α * (v + 16 * ((m:ℝ)+(n:ℝ))))

theorem dyadic_level_tail (h : StepTail ν α γ C) (hγ : γ ≤ 1) (o : ℚ)
    (hv : 0 ≤ v) (m n : ℕ) :
    (ν : Measure RationalField).real
      {X | ¬ ∀ j : ℕ, j < 2^n → WindowCorrection X (dyadicStep o n j) ((2:ℝ)^m)
      (C * (dyadicSize n)^α * (v + 16 * ((m:ℝ)+(n:ℝ))))} ≤
      1250 * exp (-v) * ((1:ℝ)/2)^m * ((1:ℝ)/2)^n := by
  let A (j : Fin (2^n)) := {X | ¬ WindowCorrection X (dyadicStep o n j.val) ((2:ℝ)^m)
      (C * (dyadicSize n)^α * (v + 16 * ((m:ℝ)+(n:ℝ))))}
  have hh (j : Fin (2^n)) := dyadic_window_tail h hγ o m n j.val
    (by positivity : 0 ≤ v + 16 * ((m:ℝ)+(n:ℝ)))
  refine (finite_failure_union (A := A) ?_ hh).trans ?_
  · intro X hX
    by_contra hn
    exact hX (fun j hj => Classical.byContradiction fun h' => hn
      (mem_iUnion.mpr ⟨⟨j,hj⟩,h'⟩))
  · rw [Fintype.card_fin]
    push_cast
    exact dyadic_entropy v m n

theorem dyadic_control_tail (h : StepTail ν α γ C) (hγ : γ ≤ 1) (o : ℚ) (hv : 0 ≤ v) :
    (ν : Measure RationalField).real {X | ¬ DyadicControl X o α C v} ≤ 5000 * exp (-v) := by
  have he := geometric_double_union (by positivity) (dyadic_level_tail h hγ o hv)
  refine (measureReal_mono ?_).trans (he.trans_eq (by ring))
  intro X hx
  by_contra hn
  exact hx fun m n => Classical.byContradiction fun h' => hn (mem_iUnion.mpr
    ⟨m,mem_iUnion.mpr ⟨n,h'⟩⟩)

theorem critical_dyadic_control (h : HasCellMoments ν) :
    ∃ C : ℝ, 0 < C ∧ ∀ o : ℚ, ∀ v : ℝ, 0 ≤ v →
      (ν : Measure RationalField).real {X | ¬ DyadicControl X o ((1:ℝ)/3) C v} ≤ 5000 * exp (-v) := by
  obtain ⟨C,hC,ht⟩ := critical_step_tail h
  exact ⟨C,hC,fun o _ hv => dyadic_control_tail ht (by norm_num) o hv⟩

end FPP3
