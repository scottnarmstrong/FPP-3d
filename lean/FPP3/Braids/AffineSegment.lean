module

public import FPP3.Braids.AffineWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Affine interpolation through a pair of endpoints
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


noncomputable def affineSpeed (a b : ℚ) (x y : BraidSpace) : BraidSpace :=
  ((b:ℝ)-a)⁻¹ • (y-x)

noncomputable def affineSegment (a b : ℚ) (x y : BraidSpace) : RationalTrajectory :=
  affineTrack (x - (a:ℝ) • affineSpeed a b x y) (affineSpeed a b x y)

theorem affineSegment_formula (a b l : ℚ) (x y : BraidSpace) :
    affineSegment a b x y l = x + ((l:ℝ)-a) • affineSpeed a b x y := by
  rw [affineSegment,affineTrack,sub_smul]
  abel

theorem affineSegment_left (a b : ℚ) (x y : BraidSpace) :
    affineSegment a b x y a = x := by
  simp [affineSegment_formula]

theorem affineSegment_right (hab : a < b) (x y : BraidSpace) :
    affineSegment a b x y b = y := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  rw [affineSegment_formula,affineSpeed,smul_inv_smul₀ ht.ne',add_sub_cancel]

theorem affineTrack_sub (p q x y : BraidSpace) :
    affineTrack p q - affineTrack x y = affineTrack (p-x) (q-y) := by
  funext t
  rw [Pi.sub_apply,affineTrack,affineTrack,affineTrack,smul_sub]
  abel

theorem affineTrack_approximation (hab : a < b)
    (ha : dist (affineTrack p q a) x ≤ δ)
    (hb : dist (affineTrack p q b) y ≤ δ) :
    TracksIn a b (3*δ) (affineTrack p q - affineSegment a b x y) := by
  have ha' : ‖(affineTrack p q - affineSegment a b x y) a‖ ≤ δ := by
    rwa [Pi.sub_apply,affineSegment_left,← dist_eq_norm]
  have hb' : ‖(affineTrack p q - affineSegment a b x y) b‖ ≤ δ := by
    rwa [Pi.sub_apply,affineSegment_right hab,← dist_eq_norm]
  unfold affineSegment at *
  rw [affineTrack_sub] at ha' hb' ⊢
  exact affineTrack_window hab ha' hb'

theorem matched_affine_approximation (hab : a < b)
    (h : (w,w') ∈ matchedTracks a b B ε (affineTrack p q))
    (ha : dist (affineTrack p q a) x ≤ δ)
    (hb : dist (affineTrack p q b) y ≤ δ) :
    (w,w') ∈ matchedTracks a b B (ε+3*δ) (affineSegment a b x y) := by
  refine ⟨h.1,h.2.1,?_⟩
  intro l hl
  have he := (norm_add_le _ _).trans (add_le_add (h.2.2 _ hl)
    (affineTrack_approximation hab ha hb l hl))
  rw [Pi.sub_apply,sub_add_sub_cancel] at he
  exact he

end FPP3
