module

public import FPP3.Braids.SpatialErrorModulus
public import FPP3.Braids.RestoreCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restoring a localized change with the correction bound on the same region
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}

def thickenedRegion (E : Set BraidSpace) (η : ℝ) : Set BraidSpace :=
  {x | ∃ y ∈ E, dist y x ≤ η}

theorem thickenedRegion_ball (η : ℝ) (hx : x ∈ E) :
    closedBall x η ⊆ thickenedRegion E η := by
  intro y hy
  exact ⟨x,hx,by rw [dist_comm]; exact mem_closedBall.mp hy⟩

theorem thickenedRegion_bound (hE : E ⊆ closedBall (0:BraidSpace) B)
    (hx : x ∈ E) (hp : dist x p ≤ η) (hη : η ≤ 1) : ‖p‖ ≤ B+1 := by
  have hh := dist_triangle 0 x p
  rw [dist_zero_left,dist_zero_left] at hh
  exact hh.trans (add_le_add (by simpa only [mem_closedBall,dist_zero_right] using hE hx)
    (hp.trans hη))

theorem SpatialErrorModulus.enlarge (h : SpatialErrorModulus X a b (B+1) δ ε)
    (hE : E ⊆ closedBall (0:BraidSpace) B) (hd : a ≤ d) (hde : d < e) (he : e ≤ b)
    (hx : x ∈ E) (hy : y ∈ E) (hp : dist x p ≤ η) (hq : dist y q ≤ η)
    (hη : η ≤ 1) (hδ : η ≤ δ) :
    |rationalError X d e p q| ≤ |rationalError X d e x y| + ε := by
  have hx' : ‖x‖ ≤ B := by simpa only [mem_closedBall,dist_zero_right] using hE hx
  have hy' : ‖y‖ ≤ B := by simpa only [mem_closedBall,dist_zero_right] using hE hy
  have hh := h d e hd hde he x y p q (by linarith) (by linarith)
    (thickenedRegion_bound hE hx hp hη) (thickenedRegion_bound hE hy hq hη)
    (hp.trans hδ) (hq.trans hδ)
  linarith only [hh,abs_sub_abs_le_abs_sub (rationalError X d e p q)
    (rationalError X d e x y)]


theorem LocalErrorGap.thicken (h : LocalErrorGap X Y a b E C)
    (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes X) (hc' : RationalComposes Y)
    (h₁ : SmallCorrection X a b) (h₂ : SmallCorrection Y a b)
    (hB : 0 ≤ B) (hE : E ⊆ closedBall (0:BraidSpace) B) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ LocalErrorGap X Y a b (thickenedRegion E η) (C+ε) := by
  obtain ⟨δ,hδ,hl⟩ := spatial_error_modulus hX hc h₁ (by positivity : 0 ≤ B+1) (half_pos hε)
  obtain ⟨δ',hδ',hr⟩ := spatial_error_modulus hY hc' h₂ (by positivity : 0 ≤ B+1) (half_pos hε)
  let η := min 1 (min δ δ')
  have hη : η ≤ 1 := min_le_left _ _
  have hm : η ≤ min δ δ' := min_le_right _ _
  refine ⟨η,by unfold η; positivity,?_⟩
  rintro d e hd hde he p ⟨x,hx,hp⟩ q ⟨y,hy,hq⟩
  have hh := hl.enlarge hE hd hde he hx hy hp hq hη (hm.trans (min_le_left _ _))
  have hk := hr.enlarge hE hd hde he hx hy hp hq hη (hm.trans (min_le_right _ _))
  linarith only [hh,hk,h d e hd hde he x hx y hy]

theorem sharp_restore (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (hc : RationalComposes Y) (hs : SameSpatialActions Eᶜ X Y)
    (hc' : RationalComposes X) (hab : a < b)
    (h₁ : SmallCorrection X a b) (h₂ : SmallCorrection Y a b)
    (hB : 0 ≤ B) (hE : E ⊆ closedBall (0:BraidSpace) B)
    (hC : 0 ≤ C) (hg : LocalErrorGap X Y a b E C) (x y : BraidSpace) :
    |Y (rationalStep a b hab) (x,y) - X (rationalStep a b hab) (x,y)| ≤ C := by
  refine le_of_forall_pos_le_add fun ε hε => ?_
  obtain ⟨η,hη,hh⟩ := hg.thicken hX hY hc' hc h₁ h₂ hB hE hε
  exact restore_difference hX hY hc hs hc' hab hη (fun _ hx => thickenedRegion_ball η hx)
    (by positivity) hh x y

end FPP3
