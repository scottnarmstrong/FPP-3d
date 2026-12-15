module

public import FPP3.Braids.DyadicCorrection
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing at most two costs per dyadic generation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}

theorem dyadicTime_zero (o : ℚ) (n : ℕ) : dyadicTime o n 0 = o := by
  simp [dyadicTime]

theorem dyadicTime_end (o : ℚ) (n : ℕ) : dyadicTime o n (2^n) = o+1 := by
  simp [dyadicTime]

theorem dyadicTime_even (o : ℚ) (n j : ℕ) :
    dyadicTime o (n+1) (2*j) = dyadicTime o n j := by
  unfold dyadicTime
  push_cast
  rw [pow_succ]
  field_simp

theorem dyadicTime_difference (o : ℚ) (n j k : ℕ) :
    (dyadicTime o n k:ℝ) - (dyadicTime o n j:ℝ) = ((k:ℝ) - (j:ℝ)) * dyadicSize n := by
  unfold dyadicTime dyadicSize
  push_cast
  ring

theorem dyadicTime_mem (o : ℚ) (h : j ≤ 2^n) :
    dyadicTime o n j ∈ Icc o (o+1) := by
  have h₁ := (dyadicTime_strict o n).monotone (Nat.zero_le j)
  have h₂ := (dyadicTime_strict o n).monotone h
  rw [dyadicTime_zero] at h₁
  rw [dyadicTime_end] at h₂
  exact ⟨h₁,h₂⟩

theorem dyadicTime_child (o : ℚ) (n j : ℕ) :
    dyadicTime o (n+1) (2*j+1) ∈ Ioo (dyadicTime o n j) (dyadicTime o n (j+1)) := by
  rw [← dyadicTime_even o n j,← dyadicTime_even o n (j+1)]
  exact ⟨dyadicTime_strict o _ (by omega),dyadicTime_strict o _ (by omega)⟩

theorem dyadic_parent_indices (h : j < k) :
    ∃ a b : ℕ, (j = 2*a ∨ j+1 = 2*a) ∧ (k = 2*b ∨ k = 2*b+1) ∧ a ≤ b := by
  refine ⟨(j+1)/2,k/2,?_,?_,?_⟩ <;> omega

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {F : ℚ → ℚ → ℝ} {W : ℕ → ℝ}

def TimeSubadditive (F : ℚ → ℚ → ℝ) (a b : ℚ) : Prop :=
  (∀ t, a ≤ t → t ≤ b → F t t ≤ 0) ∧
  ∀ s t u, a ≤ s → s ≤ t → t ≤ u → u ≤ b → F s u ≤ F s t + F t u

def StepBound (F : ℚ → ℚ → ℝ) (W : ℕ → ℝ) (a b o : ℚ) (n : ℕ) : Prop :=
  ∀ j < 2^n, a ≤ dyadicTime o n j → dyadicTime o n (j+1) ≤ b →
    F (dyadicTime o n j) (dyadicTime o n (j+1)) ≤ W n

theorem dyadic_trivial_step (hF : TimeSubadditive F a b) (hW : ∀ n, 0 ≤ W n)
    (hs : StepBound F W a b o n) (hk : k ≤ 2^n)
    (hj : j = k ∨ j+1 = k) (ha : a ≤ dyadicTime o n j) (hb : dyadicTime o n k ≤ b) :
    F (dyadicTime o n j) (dyadicTime o n k) ≤ W n := by
  rcases hj with rfl | rfl
  · exact (hF.1 _ ha hb).trans (hW n)
  · exact hs _ hk ha hb

theorem dyadic_trim (hF : TimeSubadditive F a b) (hW : ∀ n, 0 ≤ W n)
    (hs : StepBound F W a b o (n+1))
    (hjk : j < k) (hk : k ≤ 2^(n+1))
    (ha : a ≤ dyadicTime o (n+1) j) (hb : dyadicTime o (n+1) k ≤ b) :
    ∃ r t : ℕ, r ≤ t ∧ t ≤ 2^n ∧
      dyadicTime o (n+1) j ≤ dyadicTime o n r ∧
      dyadicTime o n t ≤ dyadicTime o (n+1) k ∧
      F (dyadicTime o (n+1) j) (dyadicTime o (n+1) k) ≤
        F (dyadicTime o n r) (dyadicTime o n t) + 2*W (n+1) := by
  obtain ⟨r,t,hr,ht,hrt⟩ := dyadic_parent_indices hjk
  rw [pow_succ] at hk
  have hm := (dyadicTime_strict o (n+1)).monotone
  have h₁ := hm (show j ≤ 2*r by omega)
  have h₂ := hm (show 2*r ≤ 2*t by omega)
  have h₃ := hm (show 2*t ≤ k by omega)
  refine ⟨r,t,hrt,by omega,?_,?_,?_⟩
  · rwa [← dyadicTime_even o n r]
  · rwa [← dyadicTime_even o n t]
  · rw [← dyadicTime_even o n r,← dyadicTime_even o n t]
    have h₄ := dyadic_trivial_step hF hW hs (by rw [pow_succ]; omega : 2*r ≤ 2^(n+1)) hr ha
      (h₂.trans (h₃.trans hb))
    have h₅ := dyadic_trivial_step hF hW hs (by rw [pow_succ]; exact hk : k ≤ 2^(n+1))
      (show 2*t = k ∨ 2*t+1 = k by omega) (ha.trans (h₁.trans h₂)) hb
    have h₆ := hF.2 _ _ _ ha h₁ (h₂.trans h₃) hb
    have h₇ := hF.2 _ _ _ (ha.trans h₁) h₂ h₃ hb
    linarith only [h₄,h₅,h₆,h₇]

theorem dyadic_adjacent
    (hj : j ≤ k) (hδ : (dyadicTime o n k:ℝ) - (dyadicTime o n j:ℝ) ≤ dyadicSize n) :
    j = k ∨ j+1 = k := by
  rw [dyadicTime_difference] at hδ
  have he : (k:ℝ) - (j:ℝ) ≤ 1 :=
    le_of_mul_le_mul_right (hδ.trans_eq (one_mul _).symm) (dyadicSize_pos _)
  have hk : k ≤ j+1 := by exact_mod_cast sub_le_iff_le_add'.mp he
  omega

theorem dyadic_subadditive (hF : TimeSubadditive F a b) (hW : ∀ n, 0 ≤ W n)
    (hs : ∀ m ∈ Icc n N, StepBound F W a b o m) (hn : n ≤ N)
    (hj : j ≤ k) (hk : k ≤ 2^N)
    (ha : a ≤ dyadicTime o N j) (hb : dyadicTime o N k ≤ b)
    (hδ : (dyadicTime o N k:ℝ) - (dyadicTime o N j:ℝ) ≤ dyadicSize n) :
    F (dyadicTime o N j) (dyadicTime o N k) ≤
      2 * ∑ m ∈ Finset.range (N - n + 1), W (n+m) := by
  induction N,hn using Nat.le_induction generalizing j k with
  | base =>
    have he := dyadic_trivial_step hF hW (hs n (left_mem_Icc.mpr le_rfl)) hk
      (dyadic_adjacent hj hδ) ha hb
    simpa only [Nat.sub_self,zero_add,Finset.sum_range_one,Nat.add_zero] using
      he.trans (by linarith [hW n] : W n ≤ 2 * W n)
  | succ N hn ih =>
    rcases hj.eq_or_lt with rfl | hj'
    · exact (hF.1 _ ha hb).trans (mul_nonneg (by norm_num)
        (Finset.sum_nonneg fun _ _ => hW _))
    obtain ⟨r,t,hrt,ht,hr',ht',he⟩ :=
      dyadic_trim hF hW (hs _ (right_mem_Icc.mpr (Nat.le_succ_of_le hn))) hj' hk ha hb
    have hu : (dyadicTime o N t:ℝ) - (dyadicTime o N r:ℝ) ≤ dyadicSize n :=
      (sub_le_sub (by exact_mod_cast ht') (by exact_mod_cast hr')).trans hδ
    have hi := ih (fun m hm => hs m ⟨hm.1,hm.2.trans (Nat.le_succ _)⟩)
      hrt ht (ha.trans hr') (ht'.trans hb) hu
    rw [show N+1-n+1 = (N-n+1)+1 by omega,Finset.sum_range_succ,
      show n + (N - n + 1) = N+1 by omega]
    linarith only [he,hi]

end FPP3
