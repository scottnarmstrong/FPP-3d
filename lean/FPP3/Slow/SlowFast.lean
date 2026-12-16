module

public import FPP3.Slow.SlowClone
public import FPP3.Slow.SlowConfinement
public import FPP3.Braids.FastMeetingBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The narrow crossing and meeting estimate at slow records
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

variable {Λ : ℝ}

def SlowFastCrossing (ν : ProbabilityMeasure RationalField) (H ε ζ δ Λ : ℝ) : Prop :=
  ∀ o : ℚ,
    (ν : Measure RationalField).real (fastFailure o H ε ζ) ≤ δ*unitTail ν H ∧
    (1-δ)*unitTail ν H ≤ (ν : Measure RationalField).real
      (ballCrossing o (o+1) (√(Λ*H)/2) (-H))

theorem SlowBase.narrow_meeting (hν : SlowBase ν ρ)
    (hH : 128 ≤ H) (hΛ : Λ ∈ Ioc (0:ℝ) 1) (hζ : ζ ≤ Λ/4) (hδ : 0 < δ)
    (h : SmallViolations ν H ε ζ (δ/2)) :
    SlowFastCrossing ν H ε ζ δ Λ := by
  intro o
  have hp := unitTail_nonneg ν H
  constructor
  · have hh := hν.fast_clone (stepsAt o) (3*H) ((1-ε)*H)
    have he := (measureReal_mono (μ := (ν : Measure RationalField))
      (show {X | ¬ FastMeeting X o (3*H) ((1-ε)*H)} ⊆
        fastDisjointHit (stepsAt o) (3*H) ((1-ε)*H) from
        fun _ hf => of_not_not fun hn => hf (fast_meeting_of_no_disjoint hn))).trans
      (hh.trans (h o).2)
    exact (measureReal_union_le _ _).trans ((add_le_add (h o).1 he).trans_eq (by ring))
  exact (mul_le_mul_of_nonneg_right (by linarith : 1-δ ≤ 1-δ/2) hp).trans
    (h.narrow_crossing hν.scaled hH hΛ hζ o)

theorem slow_fast_crossings (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ Λ ∈ Ioc (0:ℝ) 1,
      ∀ ζ : ℝ, 0 < ζ → ζ ≤ Λ/4 → ∀ δ : ℝ, 0 < δ → ∀ᶠ S : ℝ in atTop,
        ∃ U : ℝ, ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
          ∃ H ∈ Icc S U, 0 < unitTail ν H ∧ SlowFastCrossing ν H ε ζ δ Λ := by
  have hr' : ρ ≤ 1/3 := by linarith
  obtain ⟨ε₀,h₀,he⟩ := slow_violation_choice hρ hr'
  refine ⟨ε₀,h₀,?_⟩
  intro ε hε hε' Λ hΛ ζ hζ hζ' δ hδ
  filter_upwards [he ε hε hε' ζ hζ (by linarith only [hΛ.2,hζ']) _ (half_pos hδ),
    eventually_ge_atTop (128:ℝ)] with S hS hs
  obtain ⟨U,hU⟩ := hS
  refine ⟨U,?_⟩
  intro ν hν
  obtain ⟨H,hH,hh⟩ := hU ν hν.record
  exact ⟨H,hH,hν.record.tail_positive hρ hr' H,
    hν.narrow_meeting (hs.trans hH.1) hΛ hζ' hδ hh⟩

theorem SlowLaw.fast (hν : SlowLaw ν ρ) (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ Λ ∈ Ioc (0:ℝ) 1,
      ∀ ζ : ℝ, 0 < ζ → ζ ≤ Λ/4 → ∀ δ : ℝ, 0 < δ → ∀ S : ℝ,
        ∃ H : ℝ, S ≤ H ∧ 0 < unitTail ν H ∧ SlowFastCrossing ν H ε ζ δ Λ := by
  obtain ⟨ε₀,h₀,he⟩ := slow_fast_crossings hρ hr
  refine ⟨ε₀,h₀,?_⟩
  intro ε hε hε' Λ hΛ ζ hζ hζ' δ hδ S
  obtain ⟨s,hs,U,hU⟩ := ((eventually_ge_atTop S).and (he ε hε hε' Λ hΛ ζ hζ hζ' δ hδ)).exists
  obtain ⟨H,hH,hh⟩ := hU ν hν.base
  exact ⟨H,hs.trans hH.1,hh⟩

end FPP3
