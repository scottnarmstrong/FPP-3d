module

public import FPP3.Braids.ActionSplit
public import FPP3.Braids.ContinuumPairs
public import FPP3.Braids.ResidualAgreement

/-!
# Extending a tested mesh by minimizing each chord

Insert a minimizing trajectory between each pair of successive nodes.
Additivity on the resulting partition preserves the cost exactly.
This step lets a comparison for genuine paths control a mesh test.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {t H : ℝ}

variable {w v : RationalTrajectory} {a b l : ℚ} {e : ℕ → ℚ} {N : ℕ} {B L c : ℝ} {E : Set BraidSpace}

theorem mesh_lift (hX : RationalComposes X) (he : StrictMono e)
    (w : RationalTrajectory) (N : ℕ) :
    ∃ v, EqOn v w (meshNodes e N) ∧
      ActionLe X v (Icc (e 0) (e N)) (e 0) (e N) (meshCost X w e N) := by
  induction N with
  | zero =>
    refine ⟨w,fun _ _ => rfl,?_⟩
    intro L hL
    rw [partition_self hL,partitionCost,meshCost_zero]
  | succ n ih =>
    obtain ⟨u,hu,hu'⟩ := ih
    have hh := he (Nat.lt_succ_self n)
    have h₀ := he.monotone (Nat.zero_le n)
    obtain ⟨r,hr,hr',hr''⟩ := (rational_action_min hX hh (w (e n)) (w (e (n+1))) _).mp le_rfl
    let v : RationalTrajectory := fun t => if t ≤ e n then u t else r t
    have hl : EqOn u v (Icc (e 0) (e n)) := fun i hi => (ite_eq_left hi.2).symm
    have ht : EqOn r v (Icc (e n) (e (n+1))) := by
      intro i hi
      rcases hi.1.eq_or_lt with rfl | hi'
      · rw [hr,show v (e n) = u (e n) from ite_eq_left le_rfl,hu (meshNodes_mem e le_rfl)]
      exact (ite_eq_right hi'.not_ge).symm
    refine ⟨v,?_,actionLe_join hX h₀ hh.le
      (actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr h₀) (right_mem_Icc.mpr h₀) hu' hl)
      (actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr hh.le) (right_mem_Icc.mpr hh.le) hr'' ht)
      (meshCost_succ X w he n).symm.le⟩
    rintro _ ⟨k,hk,rfl⟩
    rcases (show k ≤ n+1 from hk).eq_or_lt with rfl | hk'
    · exact (ht (right_mem_Icc.mpr hh.le)).symm.trans hr'
    have h := meshNodes_mem e (Nat.le_of_lt_succ hk')
    exact (hl (meshNodes_interval he n h)).symm.trans (hu h)

theorem uniform_mesh_lift (hX : RationalComposes X) (hab : a < b) (hN : 0 < N)
    (hc : meshCost X w (uniformTimes a b N) N ≤ c) :
    ∃ v, EqOn v w (uniformNodes a b N) ∧ ActionLe X v (Icc a b) a b c := by
  obtain ⟨v,he,hv⟩ := mesh_lift hX (uniformTimes_strict hab hN) w N
  rw [uniformTimes_zero,uniformTimes_end _ _ hN] at hv
  exact ⟨v,he,fun L hL => (hv L hL).trans hc⟩

theorem window_track (h : w ∈ pathWindow (Icc a b) E B H) : TrackHolder a b H w := by
  intro l hl m hm
  rcases lt_trichotomy l m with hlt | rfl | hgt
  · rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hlt.le : (l:ℝ) ≤ m))]
    exact pathWindow_modulus h hl hm hlt
  · simp
  rw [dist_comm,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hgt.le : (m:ℝ) ≤ l))]
  exact pathWindow_modulus h hm hl hgt

end FPP3
