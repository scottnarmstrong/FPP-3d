module

public import FPP3.Growth.MeshLift
import Mathlib.Tactic.Positivity

/-!
# Uniform control of the paths obtained by filling a mesh
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {X : RationalField} {i : RationalStep} {R K H δ : ℝ}

variable {w v : RationalTrajectory} {a b l : ℚ} {N : ℕ} {B L c : ℝ}

def meshTube (a b : ℚ) (N : ℕ) (R δ : ℝ) (w : RationalTrajectory) :=
  pathWindow (Icc a b) univ R R ∩
    {v | EqOn v w (uniformNodes a b N) ∧ ∀ l ∈ Icc a b, dist (v l) (w l) ≤ δ}

theorem meshTube_compact (a b : ℚ) (N : ℕ) (R δ : ℝ) (w : RationalTrajectory) :
    IsCompact (meshTube a b N R δ w) := by
  refine (pathWindow_compact isClosed_univ _ _ _).inter_right (IsClosed.inter ?_ ?_)
  · change IsClosed {v : RationalTrajectory | ∀ l, l ∈ uniformNodes a b N → v l = w l}
    exact closed_all fun l => closed_all fun _ =>
      isClosed_eq (continuous_apply l) continuous_const
  exact closed_all fun l => closed_all fun _ =>
    isClosed_le ((continuous_apply l).dist continuous_const) continuous_const

theorem meshTube_cost (hab : a < b) (hN : 0 < N)
    (hv : v ∈ meshTube a b N R δ w) (hc : ActionLe X v (Icc a b) a b c) :
    meshCost X w (uniformTimes a b N) N ≤ c := by
  have hh := actionLe_mono hc (uniformNodes_subset hab hN)
  have he : a ∈ uniformNodes a b N := ⟨0,Nat.zero_le _,uniformTimes_zero _ _ _⟩
  have he' : b ∈ uniformNodes a b N := ⟨N,Nat.le_refl _,uniformTimes_end _ _ hN⟩
  have h := actionLe_eqOn (uniformNodes_subset hab hN) he he' hh hv.2.1
  apply meshCost_of_actionLe (uniformTimes_strict hab hN)
  rw [uniformTimes_zero,uniformTimes_end _ _ hN]
  exact h

def MeshRecovery (a b : ℚ) (B H L K R δ : ℝ) (N : ℕ) : Prop :=
  ∀ ⦃X w c⦄, RationalComposes X → LinearEnvelope X a b K →
    w ∈ pathWindow (Icc a b) univ B H → c ≤ L →
    meshCost X w (uniformTimes a b N) N ≤ c →
      X ∈ actionHit (meshTube a b N R δ w) (Icc a b) a b c

theorem eventually_mesh_recovery (hab : a < b) (hK : 0 ≤ K) (hδ : 0 < δ)
    (B H L : ℝ) :
    ∃ R : ℝ, ∀ᶠ N in atTop, MeshRecovery a b B H L K R δ N := by
  let T : ℝ := (b:ℝ)-a
  have hT : 0 < T := sub_pos.mpr (by exact_mod_cast hab)
  let R := max (max 0 H) (max (confinementRadius T K B L) (actionModulus T K B L))
  have hR : 0 ≤ R := (le_max_left 0 H).trans (le_max_left _ _)
  have hH : H ≤ R := (le_max_right 0 H).trans (le_max_left _ _)
  obtain ⟨m,hm,hm'⟩ := holder_mesh_size hT hR hδ
  refine ⟨R,?_⟩
  filter_upwards [eventually_ge_atTop m] with N hN
  have hn := hm.trans_le hN
  have he : 2*R*√(T/N)+0 ≤ δ := by
    rw [add_zero]
    exact le_trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt (div_le_div_of_nonneg_left
      hT.le (by positivity : 0 < (m:ℝ)) (by exact_mod_cast hN))) (by positivity)) hm'
  intro X w c hX hx hw hc h
  obtain ⟨u,hu,hu'⟩ := uniform_mesh_lift hX hab hn h
  let I := Icc a b
  let v := I.indicator u
  have ha := left_mem_Icc.mpr hab.le
  have hb := right_mem_Icc.mpr hab.le
  have hv : EqOn v u I := fun _ hi => indicator_of_mem hi _
  have heq : EqOn v w (uniformNodes a b N) := fun _ hi =>
    (hv (uniformNodes_subset hab hn hi)).trans (hu hi)
  have h₀ : ‖u a‖ ≤ B := by
    rw [hu (show a ∈ uniformNodes a b N from ⟨0,Nat.zero_le _,uniformTimes_zero _ _ _⟩)]
    exact pathWindow_norm hw _
  have huL : ActionLe X u I a b L := fun l hl => (hu' l hl).trans hc
  have hvR : v ∈ pathWindow I univ R R :=
    pathWindow_mono ((le_max_left _ _).trans (le_max_right _ _))
      ((le_max_right _ _).trans (le_max_right _ _))
      (action_zero_window hx hK hT.le le_rfl (Subset.refl _) ha hb h₀ huL
        (fun _ _ => mem_univ _))
  refine ⟨v,⟨hvR,heq,?_⟩,actionLe_eqOn (Subset.refl _) ha hb hu' hv.symm⟩
  intro l hl
  refine holder_mesh_agreement hab hn le_rfl hR he (window_track hvR)
    (window_track (pathWindow_mono (le_refl B) hH hw)) ?_ hl
  intro i
  have hi : timeNet a b N i ∈ uniformNodes a b N :=
    meshNodes_mem _ (Nat.le_of_lt_succ i.isLt)
  rw [heq hi,dist_self]

end FPP3
