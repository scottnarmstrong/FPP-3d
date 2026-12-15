module

public import FPP3.Braids.StretchWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial independence in the units of any record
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}

theorem stretchField_spatial (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (E : Set BraidSpace) :
    @Measurable _ _ (spatialActionInfo ((W • ·) '' E)) (spatialActionInfo E)
      (stretchField hu W Q) := by
  refine @measurable_generateFrom RationalField RationalField
    (spatialActionInfo ((W • ·) '' E)) (spatialEvents E) (stretchField hu W Q) ?_
  rintro A ⟨a,b,B,H,D,G,hab,hH,hG,hs,rfl⟩
  rw [stretch_action_preimage hu hW hQ hab.le]
  exact actionHit_spatial (mul_lt_mul_of_pos_left hab hu)
    (div_nonneg (mul_nonneg hW.le hH) (sqrt_nonneg _))
    (hG.image (stretchTrack_continuous _ _)) (stretch_window hu hW hs) _

theorem stretch_spatial (hs : RationalSpatialIndependence ν) (hu : 0 < u)
    (hW : 0 < W) (hQ : 0 < Q) : RationalSpatialIndependence (stretchLaw ν hu W Q) := by
  intro E₁ E₂ δ hδ hsep
  have hi := hs ((W • ·) '' E₁) ((W • ·) '' E₂) (W*δ) (mul_pos hW hδ) (by
    rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩
    rw [stretch_distance hW,mul_left_comm]
    exact mul_lt_mul_of_pos_left (hsep x hx y hy) hW)
  apply (indep_iff_forall_indepSet _).mpr
  intro A B hA hB
  apply (indepSet_iff_measure_inter_eq_mul (spatialActionInfo_le E₁ _ hA)
    (spatialActionInfo_le E₂ _ hB) _).mpr
  simp only [stretchLaw_apply _ hu hW hQ,preimage_inter]
  exact ((indep_iff_forall_indepSet _).mp hi _ _
    (stretchField_spatial hu hW hQ E₁ hA) (stretchField_spatial hu hW hQ E₂ hB)).measure_inter_eq_mul

theorem record_spatial (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hi : stepSize i ≤ 1) :
    RationalSpatialIndependence (scaleLaw ν ρ i) := by
  have ht := stepSize_pos i
  have hQ := gaugeEnvelope_pos hν hr ht hi
  exact stretch_spatial hν.1.2.1 (sub_pos.mpr i.property) (Real.sqrt_pos.mpr (mul_pos ht hQ)) hQ

end FPP3
