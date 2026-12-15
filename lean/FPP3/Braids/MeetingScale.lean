module

public import FPP3.Braids.MeetingDiameter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting a finite meeting catalogue before the stability tolerances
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
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


theorem meeting_scale (hs : 0 < s) (hℓ : 0 < ℓ) (hδ : 0 < δ)
    (hR : 0 ≤ R) :
    ∃ h : ℚ, 0 < h ∧ 4*(h:ℝ) ≤ s ∧ 2*(h:ℝ) ≤ ℓ ∧ 2*R*√(2*(h:ℝ)) < δ := by
  let r := δ/(2*R+1)
  have hr : 0 < r := by unfold r; positivity
  obtain ⟨h,hh,he⟩ := exists_rat_btwn (show (0:ℝ) < min (s/4) (min (ℓ/2) (r^2/2)) by positivity)
  obtain ⟨hl,hu⟩ := lt_min_iff.mp he
  obtain ⟨hu,hk⟩ := lt_min_iff.mp hu
  refine ⟨h,by exact_mod_cast hh,by linarith,by linarith,?_⟩
  have hn := (Real.sqrt_le_sqrt (show 2*(h:ℝ) ≤ r^2 by linarith)).trans_eq (Real.sqrt_sq hr.le)
  exact (mul_le_mul_of_nonneg_left hn (by positivity)).trans_lt
    ((mul_lt_mul_of_pos_right (lt_add_one (2*R)) hr).trans_eq
      (mul_div_cancel₀ _ (by positivity)))

def clashNet (a h : ℚ) (N : ℕ) (B H δ : ℝ) : Set RationalField :=
  ⋃ i : Fin N, affineClash (meetingLeft a h i) (meetingRight a h i) B H δ

theorem clashNet_small (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (a : ℚ) (hh : 0 < h)
    (N : ℕ) (hB : 0 ≤ B) (H : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      (ν : Measure RationalField).real (clashNet a h N B H δ) ≤ ε :=
  affine_windows hρ hr (meetingNet_strict (N := N) a hh) hB H hε

theorem clashNet_meeting (hh : 0 < h) (hN : b ≤ a+(N:ℚ)*h)
    (he : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (hX : X ∉ clashNet a h N B (H+2*(K*(1+2*B))) γ)
    (hw : TracksIn a b B w) (hz : TracksIn a b B w')
    (ha : AffineClose a b γ w w')
    (h₁ : ActionLe X w (Icc a b) a b H) (h₂ : ActionLe X w' (Icc a b) a b H) :
    MeetsEvery a b (2*(h:ℝ)) w w' := by
  refine meetingNet_meets hh hN ?_
  intro i hl hu
  have hi := (meetingNet_strict a hh i).le
  exact affine_window_meeting (l₀ := meetingLeft a h) (l₁ := meetingRight a h) hX
    i hl hu hw hz ha (action_subinterval_bound he hK hw h₁ hl hi hu)
    (action_subinterval_bound he hK hz h₂ hl hi hu)

end FPP3
