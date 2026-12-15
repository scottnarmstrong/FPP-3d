module

public import FPP3.Braids.AffineSegment
public import FPP3.Braids.MeshCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite family of affine tracks with uniformly bounded endpoints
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}


noncomputable def clippedPoint {m k : ℕ} (i : WindowMesh m k) : BraidSpace :=
  if ‖windowPoint m k i‖ ≤ (m:ℝ)+1 then windowPoint m k i else 0

theorem clippedPoint_bound (i : WindowMesh m k) : ‖clippedPoint i‖ ≤ (m:ℝ)+1 := by
  unfold clippedPoint
  split
  · assumption
  rw [norm_zero]
  positivity

theorem clippedPoint_cover (hk : 1 ≤ k) (hx : ‖x‖ ≤ (m:ℝ))
    (hδ : meshRadius k ≤ δ) (hd : δ ≤ 1) :
    ∃ i : WindowMesh m k, dist x (clippedPoint i) ≤ δ := by
  obtain ⟨i,hi⟩ := windowPoint_cover hk hx
  have he : ‖windowPoint m k i‖ ≤ (m:ℝ)+1 := by
    have hh := norm_sub_norm_le (windowPoint m k i) x
    rw [← dist_eq_norm,dist_comm] at hh
    linarith
  exact ⟨i,by rw [clippedPoint,ite_eq_left he]; exact hi.trans hδ⟩

abbrev AffineNet (m k : ℕ) := WindowMesh m k × WindowMesh m k

noncomputable def netTrack (a b : ℚ) {m k : ℕ} (i : AffineNet m k) : RationalTrajectory :=
  affineSegment a b (clippedPoint i.1) (clippedPoint i.2)

theorem netTrack_endpoints (hab : a < b) (i : AffineNet m k) :
    ‖netTrack a b i a‖ ≤ (m:ℝ)+1 ∧ ‖netTrack a b i b‖ ≤ (m:ℝ)+1 := by
  rw [netTrack,affineSegment_left,affineSegment_right hab]
  exact ⟨clippedPoint_bound _,clippedPoint_bound _⟩

def AffineClose (a b : ℚ) (δ : ℝ) (w w' : RationalTrajectory) : Prop :=
  ∀ ε : ℝ, δ < ε → ∃ p q : BraidSpace,
    ∀ l ∈ Icc a b, ‖w l - w' l - affineTrack p q l‖ ≤ ε

theorem AffineClose.cover (h : AffineClose a b δ w w') (hab : a < b)
    (hw : TracksIn a b B w) (hw' : TracksIn a b B w')
    (hm : 2*B+1 ≤ (m:ℝ)) (hk : 1 ≤ k) (hδ : 0 < δ)
    (hd : δ ≤ 1/2) (he : meshRadius k ≤ δ) :
    ∃ i : AffineNet m k, (w,w') ∈ matchedTracks a b B (5*δ) (netTrack a b i) := by
  obtain ⟨p,q,hp⟩ := h (2*δ) (by linarith)
  have hc (l : ℚ) (hl : l ∈ Icc a b) :
      ∃ i : WindowMesh m k, dist (affineTrack p q l) (clippedPoint i) ≤ δ := by
    refine clippedPoint_cover hk ?_ he (by linarith)
    have hh := norm_sub_norm_le (affineTrack p q l) (w l-w' l)
    rw [norm_sub_rev (affineTrack p q l)] at hh
    linarith only [hh,hp l hl,(norm_sub_le _ _).trans (add_le_add (hw l hl) (hw' l hl)),hd,hm]
  obtain ⟨i,hi⟩ := hc a (left_mem_Icc.mpr hab.le)
  obtain ⟨j,hj⟩ := hc b (right_mem_Icc.mpr hab.le)
  refine ⟨(i,j),?_⟩
  rw [show 5*δ = 2*δ+3*δ by ring]
  exact matched_affine_approximation hab ⟨hw,hw',hp⟩ hi hj

end FPP3
