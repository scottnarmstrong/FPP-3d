module

public import FPP3.Braids.ActionControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The endpoint chord and the residual have deterministic moduli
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


theorem interval_time_gap (hl : l ∈ Icc a b) (ho : o ∈ Icc a b) :
    |(l:ℝ)-o| ≤ (b:ℝ)-a := by
  rw [abs_sub_le_iff]
  exact ⟨sub_le_sub (by exact_mod_cast hl.2) (by exact_mod_cast ho.1),
    sub_le_sub (by exact_mod_cast ho.2) (by exact_mod_cast hl.1)⟩

theorem affineTrack_abs_distance (p q : BraidSpace) (l o : ℚ) :
    dist (affineTrack p q l) (affineTrack p q o) = ‖q‖ * |(l:ℝ)-o| := by
  rw [dist_eq_norm,affineTrack_increment,norm_smul,Real.norm_eq_abs,mul_comm]

theorem chord_holder (hab : a < b) (hs : 0 < s) (hL : s ≤ (b:ℝ)-a)
    (hT : (b:ℝ)-a ≤ T) (hw : TracksIn a b B w) :
    TrackHolder a b ((2*B/s)*√T) (affineSegment a b (w a) (w b)) := by
  have ha := hw a (left_mem_Icc.mpr hab.le)
  have hb := hw b (right_mem_Icc.mpr hab.le)
  have hB := (norm_nonneg _).trans ha
  have hp : ‖affineSpeed a b (w a) (w b)‖ ≤ 2*B/s := by
    refine le_trans (affineTrack_speed (p := w a-(a:ℝ) • affineSpeed a b (w a) (w b))
      (R := B) hab ?_ ?_) (div_le_div_of_nonneg_left (by positivity) hs hL)
    · exact (congrArg norm (affineSegment_left a b (w a) (w b))).trans_le ha
    exact (congrArg norm (affineSegment_right hab (w a) (w b))).trans_le hb
  intro l hl m hm
  have he := (interval_time_gap hl hm).trans hT
  rw [affineSegment,affineTrack_abs_distance,mul_assoc]
  refine mul_le_mul hp ?_ (abs_nonneg _) (by positivity)
  exact (Real.mul_self_sqrt (abs_nonneg _)).symm.trans_le
    (mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt he) (Real.sqrt_nonneg _))

theorem residual_holder (hab : a < b) (hs : 0 < s) (hL : s ≤ (b:ℝ)-a)
    (hT : (b:ℝ)-a ≤ T) (hw : TracksIn a b B w) (hm : TrackHolder a b R w) :
    TrackHolder a b (R+(2*B/s)*√T) (fun l => trackResidual a l b w) := by
  intro l hl m hm'
  simp only [trackResidual,add_mul]
  exact (dist_sub_sub_le _ _ _ _).trans (add_le_add (hm l hl m hm')
    (chord_holder hab hs hL hT hw l hl m hm'))

theorem residual_affine_difference (a b l : ℚ) (w w' : RationalTrajectory) :
    trackResidual a l b w - trackResidual a l b w' =
      w l - w' l - affineSegment a b (w a-w' a) (w b-w' b) l := by
  rw [trackResidual,trackResidual,sub_sub_sub_comm]
  congr 1
  simp only [affineSegment_formula,affineSpeed,smul_sub]
  abel

end FPP3
