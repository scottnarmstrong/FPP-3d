module

public import FPP3.Braids.TrackExtension
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fast crossing that forces a meeting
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
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ} {w' : RationalTrajectory}

def fastFailure (o : ℚ) (H ε ζ : ℝ) : Set RationalField :=
  fastViolation o (3*H) ((1+ζ)*H) ∪ {X | ¬ FastMeeting X o (3*H) ((1-ε)*H)}

def FastCrossingLaw (ν : ProbabilityMeasure RationalField) (H ε ζ δ : ℝ) : Prop :=
  ∀ o : ℚ,
    (ν : Measure RationalField).real (fastFailure o H ε ζ) ≤ δ*unitTail ν H ∧
    (1-δ)*unitTail ν H ≤ (ν : Measure RationalField).real (ballCrossing o (o+1) (H/8) (-H))

theorem small_violation_meeting (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hi : stepSize i ≤ 1) (hH : 128 ≤ H) (hζ : ζ ≤ 1/2) (hδ : 0 < δ)
    (h : SmallViolations (scaleLaw ν ρ i) H ε ζ (δ/2)) :
    FastCrossingLaw (scaleLaw ν ρ i) H ε ζ δ := by
  intro o
  have hp := unitTail_nonneg (scaleLaw ν ρ i) H
  constructor
  · have hh := record_clone hν hr hi (stepsAt o) (3*H) ((1-ε)*H)
    have he := (measureReal_mono (μ := (scaleLaw ν ρ i : Measure RationalField))
      (show {X | ¬ FastMeeting X o (3*H) ((1-ε)*H)} ⊆
        fastDisjointHit (stepsAt o) (3*H) ((1-ε)*H) from
        fun _ hf => of_not_not fun hn => hf (fast_meeting_of_no_disjoint hn))).trans
      (hh.trans (h o).2)
    exact (measureReal_union_le _ _).trans ((add_le_add (h o).1 he).trans_eq (by ring))
  exact (mul_le_mul_of_nonneg_right (by linarith : 1-δ ≤ 1-δ/2) hp).trans
    (h.crossing (scale_model_step hν hr hi) hH hζ o)

theorem fast_meeting_bound (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∀ δ : ℝ, 0 < δ → ∀ᶠ S : ℝ in atTop, ∃ U : ℝ,
        ∀ ν : ProbabilityMeasure RationalField, MomentLimit ν →
        ∀ i, NearRecord ν ρ i → ∃ H ∈ Icc S U, FastCrossingLaw (scaleLaw ν ρ i) H ε ζ δ := by
  obtain ⟨ε₀,h₀,he⟩ := small_violation_choice hρ hr
  refine ⟨ε₀,h₀,?_⟩
  intro ε hε hε' ζ hζ hζ' δ hδ
  filter_upwards [he ε hε hε' ζ hζ hζ' _ (half_pos hδ),
    eventually_ge_atTop (128:ℝ)] with S hS hs
  obtain ⟨U,hU⟩ := hS
  refine ⟨U,?_⟩
  intro ν hν i hi
  obtain ⟨H,hH,hh⟩ := hU ν hν i hi
  exact ⟨H,hH,small_violation_meeting hν hr hi.1 (hs.trans hH.1) hζ' hδ hh⟩

end FPP3
