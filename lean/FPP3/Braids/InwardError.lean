module

public import FPP3.Braids.DyadicSubadditivity
public import FPP3.Braids.DyadicUpper
public import FPP3.Braids.RationalTimeLimit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing to deterministic rational endpoints by inward approximation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}

noncomputable def inwardLeft (o a : ℚ) (n : ℕ) : ℕ :=
  ⌈((a:ℝ)-(o:ℝ)) * 2^n⌉₊

noncomputable def inwardRight (o b : ℚ) (n : ℕ) : ℕ :=
  ⌊((b:ℝ)-(o:ℝ)) * 2^n⌋₊

theorem dyadicTime_real (o : ℚ) (n j : ℕ) :
    (dyadicTime o n j:ℝ) = o + (j:ℝ) / 2^n := by
  unfold dyadicTime
  push_cast
  rfl

theorem inward_bounds_left (ha : o ≤ a) (n : ℕ) :
    (a:ℝ) ≤ (dyadicTime o n (inwardLeft o a n):ℝ) ∧
      (dyadicTime o n (inwardLeft o a n):ℝ) ≤ (a:ℝ) + dyadicSize n := by
  have he : 0 ≤ ((a:ℝ)-(o:ℝ)) * 2^n :=
    mul_nonneg (sub_nonneg.mpr (by exact_mod_cast ha)) (by positivity)
  have hc := Nat.le_ceil (((a:ℝ)-(o:ℝ)) * 2^n)
  have ht := Nat.ceil_lt_add_one he
  rw [dyadicTime_real,dyadicSize,inwardLeft]
  constructor
  · rw [← sub_le_iff_le_add',le_div_iff₀ (by positivity)]
    exact hc
  · rw [← le_sub_iff_add_le',div_le_iff₀ (by positivity)]
    refine ht.le.trans_eq ?_
    field_simp
    ring

theorem inward_bounds_right (hb : o ≤ b) (n : ℕ) :
    (b:ℝ) - dyadicSize n ≤ (dyadicTime o n (inwardRight o b n):ℝ) ∧
      (dyadicTime o n (inwardRight o b n):ℝ) ≤ (b:ℝ) := by
  have he : 0 ≤ ((b:ℝ)-(o:ℝ)) * 2^n :=
    mul_nonneg (sub_nonneg.mpr (by exact_mod_cast hb)) (by positivity)
  have hc := Nat.floor_le he
  have ht := Nat.sub_one_lt_floor (((b:ℝ)-(o:ℝ)) * 2^n)
  rw [dyadicTime_real,dyadicSize,inwardRight]
  constructor
  · rw [← sub_le_iff_le_add',le_div_iff₀ (by positivity)]
    refine le_trans (le_of_eq ?_) ht.le
    field_simp
    ring
  · rw [← le_sub_iff_add_le',div_le_iff₀ (by positivity)]
    exact hc

theorem inward_index_right (hb : b ∈ Icc o (o+1)) (n : ℕ) :
    inwardRight o b n ≤ 2^n := by
  have hh : dyadicTime o n (inwardRight o b n) ≤ b := by
    exact_mod_cast (inward_bounds_right hb.1 n).2
  exact (dyadicTime_strict o n).le_iff_le.mp ((hh.trans hb.2).trans_eq (dyadicTime_end o n).symm)

theorem dyadicSize_tendsto : Tendsto dyadicSize atTop (𝓝 0) :=
  (tendsto_pow_atTop_atTop_of_one_lt (by norm_num : (1:ℝ) < 2)).inv_tendsto_atTop

theorem inward_left_limit (ha : o ≤ a) :
    Tendsto (fun N => (dyadicTime o N (inwardLeft o a N):ℝ)) atTop (𝓝 (a:ℝ)) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ?_
    (fun N => (inward_bounds_left ha N).1) (fun N => (inward_bounds_left ha N).2)
  simpa only [add_zero] using dyadicSize_tendsto.const_add (a:ℝ)

theorem inward_right_limit (hb : o ≤ b) :
    Tendsto (fun N => (dyadicTime o N (inwardRight o b N):ℝ)) atTop (𝓝 (b:ℝ)) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le ?_ tendsto_const_nhds
    (fun N => (inward_bounds_right hb N).1) (fun N => (inward_bounds_right hb N).2)
  simpa only [sub_zero] using dyadicSize_tendsto.const_sub (b:ℝ)

theorem inward_interval (ha : o ≤ a) (hab : a < b) (hb : b ≤ o+1)
    (hδ : (b:ℝ) - (a:ℝ) ≤ dyadicSize n) :
    ∀ᶠ N in atTop, DyadicInterval o (dyadicTime o N (inwardLeft o a N))
      (dyadicTime o N (inwardRight o b N)) n N (inwardLeft o a N) (inwardRight o b N) := by
  have hh := ha.trans hab.le
  filter_upwards [eventually_ge_atTop n,
    (inward_left_limit ha).eventually_lt (inward_right_limit hh) (by exact_mod_cast hab)]
    with N hn hl
  refine ⟨hn,(dyadicTime_strict o N).lt_iff_lt.mp (by exact_mod_cast hl),
    inward_index_right ⟨hh,hb⟩ N,rfl,rfl,?_⟩
  exact (sub_le_sub (inward_bounds_right hh N).2 (inward_bounds_left ha N).1).trans hδ

theorem moving_error_subsequence (ht : RationalTimeContinuous ν) (hab : a < b)
    (hτ : Tendsto (fun n => (τ n:ℝ)) atTop (𝓝 (a:ℝ)))
    (hυ : Tendsto (fun n => (υ n:ℝ)) atTop (𝓝 (b:ℝ))) (x y : BraidSpace) :
    ∃ l : ℕ → ℕ, StrictMono l ∧ ∀ᵐ X ∂(ν : Measure RationalField),
      Tendsto (fun n => rationalError X (τ (l n)) (υ (l n)) x y) atTop
        (𝓝 (rationalError X a b x y)) := by
  obtain ⟨l,hl,hh⟩ := (ht a b hab τ υ hτ hυ x y).exists_seq_tendsto_ae
  have he : 0 < (b:ℝ)-(a:ℝ) := sub_pos.mpr (by exact_mod_cast hab)
  have hk : Tendsto (fun n => kinetic ((υ n:ℝ)-(τ n:ℝ)) x y) atTop
      (𝓝 (kinetic ((b:ℝ)-(a:ℝ)) x y)) :=
    tendsto_const_nhds.div ((hυ.sub hτ).const_mul 2) (by positivity)
  exact ⟨l,hl,hh.mono fun _ hx => hx.sub (hk.comp hl.tendsto_atTop)⟩

theorem inward_error_bound (ht : RationalTimeContinuous ν) (ha : o ≤ a) (hab : a < b) (hb : b ≤ o+1)
    (hδ : (b:ℝ) - (a:ℝ) ≤ dyadicSize n)
    (hx : ‖x‖ ≤ (2:ℝ)^m) (hy : ‖y‖ ≤ (2:ℝ)^m) (α C v : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), DyadicInterpolation X o α C v →
      |rationalError X a b x y| ≤ enlargedBudget α C v m n := by
  obtain ⟨l,hl,hh⟩ := moving_error_subsequence (τ := fun N => dyadicTime o N (inwardLeft o a N))
    (υ := fun N => dyadicTime o N (inwardRight o b N)) ht hab
    (inward_left_limit ha) (inward_right_limit (ha.trans hab.le)) x y
  filter_upwards [hh] with X hX
  intro hi
  refine le_of_tendsto hX.abs ?_
  filter_upwards [hl.tendsto_atTop.eventually (inward_interval ha hab hb hδ)] with j hj
  rw [rationalError_apply X hj.lt]
  exact hi _ _ _ _ _ _ _ hj _ _ hx hy

end FPP3
