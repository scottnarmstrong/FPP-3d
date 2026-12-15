module

public import FPP3.Braids.ConfinedLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equality of the full action on paths avoiding a change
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space

theorem SameSpatialActions.symm (h : SameSpatialActions E X Y) : SameSpatialActions E Y X :=
  fun _ _ hab _ _ _ hw _ => (h _ _ hab _ _ _ hw _).symm

theorem SameSpatialActions.transfer (h : SameSpatialActions E X Y)
    (hX : GlobalEnvelope X) (hab : a < b)
    (hE : ∀ i ∈ Icc a b, w i ∈ E) (hw : ActionLe X w (Icc a b) a b D) :
    ActionLe Y w (Icc a b) a b D := by
  obtain ⟨K,hK,hl⟩ := hX a b
  have ht : 0 ≤ (b:ℝ)-(a:ℝ) := sub_nonneg.mpr (by exact_mod_cast hab.le)
  have ha := left_mem_Icc.mpr hab.le
  have hb := right_mem_Icc.mpr hab.le
  have hc := action_zero_window hl hK ht le_rfl (Subset.refl _) ha hb le_rfl hw hE
  have he : (Icc a b).EqOn w ((Icc a b).indicator w) :=
    fun i hi => (indicator_of_mem hi w).symm
  have hw' := actionLe_eqOn (Subset.refl _) ha hb hw he
  exact actionLe_eqOn (Subset.refl _) ha hb ((h a b hab _ _ _ hc D).mp hw') he.symm

theorem SameSpatialActions.all (h : SameSpatialActions E X Y)
    (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y) (hab : a < b)
    (hE : ∀ i ∈ Icc a b, w i ∈ E) (D : ℝ) :
    ActionLe X w (Icc a b) a b D ↔ ActionLe Y w (Icc a b) a b D :=
  ⟨h.transfer hX hab hE,h.symm.transfer hY hab hE⟩

theorem confinedCrossing_univ (hX : GlobalEnvelope X) (hc : RationalComposes X)
    (hab : a < b) :
    X ∈ confinedCrossing univ a b x y D ↔ X (rationalStep a b hab) (x,y) ≤ D := by
  rw [confinedCrossing_iff hX hab.le,rational_action_min hc hab]
  exact ⟨fun ⟨w,hl,hr,_,hw⟩ => ⟨w,hl,hr,hw⟩,
    fun ⟨w,hl,hr,hw⟩ => ⟨w,hl,hr,fun _ _ => mem_univ _,hw⟩⟩

theorem confinement_crossing (hX : GlobalEnvelope X) (hc : RationalComposes X)
    (hab : a < b) (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hx : ‖x‖ ≤ B) (hE : closedBall (0:BraidSpace) (confinementRadius H K B D) ⊆ E)
    (hD : X (rationalStep a b hab) (x,y) ≤ D) :
    X ∈ confinedCrossing E a b x y D := by
  obtain ⟨w,hl,hr,hw⟩ := (rational_action_min hc hab x y D).mp hD
  refine (confinedCrossing_iff hX hab.le).mpr ⟨w,hl,hr,?_,hw⟩
  intro i hi
  apply hE
  rw [mem_closedBall,dist_zero_right]
  exact action_confinement h hK hH hT hi (by rwa [hl]) hw

end FPP3
