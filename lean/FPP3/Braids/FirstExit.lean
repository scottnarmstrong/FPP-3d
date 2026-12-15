module

public import FPP3.Braids.ViolationLevels
public import FPP3.Braids.VisitPoints
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A rational first exit at a controlled radius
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
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ} {w' : RationalTrajectory}

theorem action_exit (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D)
    (hr : 0 < r) (ha : ‖w a‖ ≤ r) (hb : ‖w b‖ ≤ r)
    (h : ¬ TracksIn a b r w) :
    ∃ i ∈ Ioo a b, r < ‖w i‖ ∧ ‖w i‖ ≤ 2*r := by
  let S := {i ∈ Icc a b | r < ‖w i‖}
  have hs : S.Nonempty := by
    by_contra hn
    exact h fun i hi => le_of_not_gt fun he => hn ⟨i,hi,he⟩
  obtain ⟨δ,hδ,hu⟩ := action_uniform hX hab.le hw hr
  obtain ⟨d,e,hd,hde,he,hl,_,⟨i,hi,hdi,hdi'⟩,_⟩ :=
    visit_cuts (show S ⊆ Icc a b from fun _ hi => hi.1) hs hab hδ
  have hd' : d ∈ Icc a b := ⟨hd,hde.le.trans he⟩
  have h₁ : ‖w d‖ ≤ r := by
    by_contra! hh
    have h₀ := (hl d ⟨hd',hh⟩).resolve_right (lt_irrefl _)
    exact hh.not_ge (h₀ ▸ ha)
  have he' := hu d hd' i hi.1 hdi hdi'
  have h₂ : a < i := hi.1.1.lt_of_ne (by rintro h'; exact hi.2.not_ge (h' ▸ ha))
  have h₃ : i < b := hi.1.2.lt_of_ne (by rintro h'; exact hi.2.not_ge (h'.symm ▸ hb))
  refine ⟨i,⟨h₂,h₃⟩,hi.2,?_⟩
  have hf := dist_triangle 0 (w d) (w i)
  rw [dist_zero_left,dist_zero_left] at hf
  linarith only [hf,h₁,he']

theorem exit_penalty (hH : 128 ≤ H) (hζ : ζ ≤ 1/2)
    (hx : H/8 < ‖x‖) (hs : 0 < s) (hs' : s ≤ 1) (ht : 0 < t) :
    ζ*H ≤ kinetic s 0 x + kinetic t x 0 := by
  have hu : 0 < H := by linarith
  have he : H/2 ≤ kinetic s 0 x := by
    rw [kinetic,dist_zero_left,le_div_iff₀ (by positivity)]
    nlinarith only [mul_le_mul_of_nonneg_left hs' hu.le,
      pow_le_pow_left₀ (by positivity) hx.le 2,mul_le_mul_of_nonneg_left hH hu.le]
  linarith only [he,kinetic_nonneg ht x 0,mul_le_mul_of_nonneg_right hζ hu.le]

end FPP3
