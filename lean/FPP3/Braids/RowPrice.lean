module

public import FPP3.Braids.RecordVariance
public import IsotropicVariance.Infra.EfronStein.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A measurable endpoint price from finitely many time slabs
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

abbrev RowPath (τ : ℕ → ℚ) (N : ℕ) :=
  {w : RationalTrajectory // w (τ 0) = 0 ∧ w (τ N) = 0}

noncomputable def zeroRowPath (τ : ℕ → ℚ) (N : ℕ) : RowPath τ N := ⟨0,rfl,rfl⟩

noncomputable def rowTravel (τ : ℕ → ℚ) (F : Fin N → RationalField) (w : RowPath τ N) : ℝ :=
  ∑ j : Fin N, linkCost (F j) w.val (τ j.val) (τ (j.val+1))

noncomputable def rowPrice (τ : ℕ → ℚ) (F : Fin N → RationalField) : ℝ :=
  ⨅ w : RowPath τ N, rowTravel τ F w

theorem rowTravel_continuous (τ : ℕ → ℚ) (N : ℕ) :
    Continuous (fun z : (Fin N → RationalField) × RowPath τ N => rowTravel τ z.1 z.2) := by
  refine continuous_finsetSum _ (fun j _ => ?_)
  have hh : Continuous (fun z : (Fin N → RationalField) × RowPath τ N =>
      (z.1 j,z.2.val)) := by fun_prop
  exact (linkCost_continuous (τ j.val) (τ (j.val+1))).comp hh

theorem rowPrice_measurable (τ : ℕ → ℚ) (N : ℕ) :
    Measurable (fun F : Fin N → RationalField => rowPrice τ F) := by
  let : Nonempty (RowPath τ N) := ⟨zeroRowPath τ N⟩
  let : SecondCountableTopology RationalTrajectory := by infer_instance
  let : SecondCountableTopology (RowPath τ N) :=
    secondCountableTopology_induced (RowPath τ N) RationalTrajectory Subtype.val
  let S := Set.range (denseSeq (RowPath τ N))
  let : Countable S := (Set.countable_range (denseSeq (RowPath τ N))).to_subtype
  have hd : Dense S := denseRange_denseSeq (RowPath τ N)
  have he (F : Fin N → RationalField) :
      rowPrice τ F = ⨅ w : S, rowTravel τ F w.val :=
    (hd.ciInf' (f := rowTravel τ F)
      ((rowTravel_continuous τ N).comp (continuous_const.prodMk continuous_id))).symm
  simp_rw [he]
  refine Measurable.iInf (fun w => ?_)
  exact ((rowTravel_continuous τ N).comp (continuous_id.prodMk continuous_const)).measurable

noncomputable def timeRows (τ : ℕ → ℚ) (N : ℕ) (X : RationalField) : Fin N → RationalField :=
  fun j => restrictRational (τ j.val) (τ (j.val+1)) X

theorem timeRows_continuous (τ : ℕ → ℚ) (N : ℕ) : Continuous (timeRows τ N) :=
  continuous_pi fun _ => restrictRational_continuous _ _

theorem rowTravel_timeRows (hτ : StrictMono τ) (X : RationalField) (w : RowPath τ N) :
    rowTravel τ (timeRows τ N X) w = meshCost X w.val τ N := by
  rw [rowTravel,meshCost,← Fin.sum_univ_eq_sum_range]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hj := hτ (Nat.lt_succ_self j.val)
  rw [timeRows,linkCost_strict _ _ hj,linkCost_strict _ _ hj]
  rw [restrictRational_eq (i := rationalStep _ _ hj) (a := (τ j.val:ℝ))
    (b := (τ (j.val+1):ℝ)) le_rfl le_rfl]

theorem rowPrice_timeRows (hτ : StrictMono τ) (hN : 0 < N) (hc : RationalComposes X) :
    rowPrice τ (timeRows τ N X) = rationalOrigin (rationalStep _ _ (hτ hN)) X := by
  let : Nonempty (RowPath τ N) := ⟨zeroRowPath τ N⟩
  have he (w : RowPath τ N) : rationalOrigin (rationalStep _ _ (hτ hN)) X ≤
      rowTravel τ (timeRows τ N X) w := by
    rw [rowTravel_timeRows hτ]
    have hh := actionLe_link (actionLe_of_meshCost hc hτ (le_refl (meshCost X w.val τ N)))
      (meshNodes_mem _ (Nat.zero_le _)) (meshNodes_mem _ le_rfl) (hτ hN)
    rw [w.property.1,w.property.2] at hh
    exact hh
  refine le_antisymm ?_ (le_ciInf he)
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hc (hτ hN) 0 0 _).mp le_rfl
  have hb : BddBelow (range (rowTravel τ (timeRows τ N X))) := ⟨_,forall_mem_range.mpr he⟩
  refine (ciInf_le hb (⟨w,hw,hw'⟩ : RowPath τ N)).trans ?_
  rw [rowTravel_timeRows hτ]
  exact meshCost_of_actionLe hτ (actionLe_mono ha (meshNodes_interval hτ N))

end FPP3
