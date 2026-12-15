module

public import FPP3.Braids.VisitPoints
public import FPP3.Braids.SpatialTransfer
public import FPP3.Braids.PathSplice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restoring one chord after a spatially localized change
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
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}

theorem actionLe_self_transfer (Y : RationalField)
    (hw : ActionLe X w (Icc a a) a a D) : ActionLe Y w (Icc a a) a a D := by
  intro L hL
  rw [partition_self hL,partitionCost]
  exact hw [] ⟨left_mem_Icc.mpr le_rfl,rfl⟩

theorem SameSpatialActions.transfer_piece (h : SameSpatialActions Eᶜ X Y)
    (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hE : ∀ i ∈ Icc a b, a = b ∨ w i ∉ E)
    (hw : ActionLe X w (Icc a b) a b D) : ActionLe Y w (Icc a b) a b D := by
  rcases hab.eq_or_lt with rfl | hab
  · exact actionLe_self_transfer _ hw
  exact h.transfer hX hab (fun i hi => (hE i hi).resolve_left hab.ne) hw

theorem restore_chord (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes Y) (hs : SameSpatialActions Eᶜ X Y)
    (hw : ActionLe X w (Icc a b) a b D) (hw' : ∀ i ∈ Icc a b, w i ∈ U)
    (he : EnclosingCuts E E' w a b d e)
    (hc' : ∀ hde : d < e, ∀ x ∈ E', ∀ y ∈ E', ∀ c : ℝ,
      X (rationalStep d e hde) (x,y) ≤ c → Y ∈ confinedCrossing U d e x y (c+C)) :
    Y ∈ confinedCrossing U a b (w a) (w b) (D+C) := by
  obtain ⟨ha,hde,hb,hd,he,hl,hr⟩ := he
  have hdb := hde.le.trans hb
  obtain ⟨D₁,D',h₁,h',hd'⟩ := actionLe_split ha hdb hw
  obtain ⟨D₂,D₃,h₂,h₃,he'⟩ := actionLe_split hde.le hb h'
  have hm := actionLe_link h₂ (left_mem_Icc.mpr hde.le) (right_mem_Icc.mpr hde.le) hde
  have hv := hc' hde _ hd _ he _ hm
  have hL : Y ∈ confinedCrossing U a d (w a) (w d) D₁ :=
    (confinedCrossing_iff hY ha).mpr ⟨w,rfl,rfl,fun _ hi => hw' _ (Icc_subset_Icc le_rfl hdb hi),
      hs.transfer_piece hX ha hl h₁⟩
  have hR : Y ∈ confinedCrossing U e b (w e) (w b) D₃ :=
    (confinedCrossing_iff hY hb).mpr ⟨w,rfl,rfl,fun _ hi => hw' _
      (Icc_subset_Icc (ha.trans hde.le) le_rfl hi),hs.transfer_piece hX hb hr h₃⟩
  have hh := confinedCrossing_join hY hc hde.le hb hv hR le_rfl
  exact confinedCrossing_join hY hc ha hdb hL hh (by linarith only [hd',he'])

theorem restore_path (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes Y) (hs : SameSpatialActions Eᶜ X Y)
    (hab : a < b) (hw : ActionLe X w (Icc a b) a b D)
    (hε : 0 < ε) (hU : ∀ x ∈ E, closedBall x ε ⊆ E')
    (hw' : ∀ i ∈ Icc a b, w i ∈ U) (hC : 0 ≤ C)
    (hc' : ∀ d e : ℚ, a ≤ d → ∀ hde : d < e, e ≤ b → ∀ x ∈ E', ∀ y ∈ E', ∀ c : ℝ,
      X (rationalStep d e hde) (x,y) ≤ c → Y ∈ confinedCrossing U d e x y (c+C)) :
    Y ∈ confinedCrossing U a b (w a) (w b) (D+C) := by
  by_cases hv : (visits E w a b).Nonempty
  · obtain ⟨d,e,he⟩ := enclosing_cuts hX hab hw hv hε hU
    exact restore_chord hX hY hc hs hw hw' he (fun hde => hc' d e he.1 hde he.2.2.1)
  have he : ∀ i ∈ Icc a b, w i ∈ Eᶜ := fun i hi hu => hv ⟨i,hi,hu⟩
  exact (confinedCrossing_iff hY hab.le).mpr
    ⟨w,rfl,rfl,hw',actionLe_relax (le_add_of_nonneg_right hC) (hs.transfer hX hab he hw)⟩

end FPP3
