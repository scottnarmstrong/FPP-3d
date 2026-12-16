module

public import FPP3.Slow.SlowRate
public import FPP3.Braids.ViolationLevels
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing the level of a fast crossing in a general record law
-/

public section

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

theorem slow_uniform_violation (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ f : ℝ → ℝ, PowerBound f ∧ (∀ H, 0 ≤ f H) ∧ ∀ᶠ H : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ → ∀ o : ℚ, ∀ s t : ℝ, t ≤ s-24 →
        (ν : Measure RationalField).real (fastViolation o (3*H) s) ≤
          (5000*exp (-H))*unitTail ν H +
            f H * unitTail ν t := by
  obtain ⟨K,α,hK,ha,hh⟩ := slow_confined_tail hρ hr
  obtain ⟨C,hC,he⟩ := uniform_interpolation hρ (by linarith)
  refine ⟨_,powerBound_violationBudget hρ hC.le hK.le ha.le,violationBudget_nonneg _ _ _ _,?_⟩
  filter_upwards [hh,eventually_gt_atTop (0:ℝ)] with H hH h₀
  intro ν hν o s t ht
  have hs := hν.1
  exact interpolated_violation hs hρ hC.le hK.le h₀ (he _ hs o)
    ((hH ν hν).trans (unitTail_confined hs _ _)) ht

theorem slow_violation_levels (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hε : 0 < ε) (hζ : 0 < ζ) (hδ : 0 < δ) (hK : 0 < K) :
    ∀ᶠ H : ℝ in atTop, ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
      LevelPair (unitRate ν) H ε ζ K →
        SmallViolations ν H ε ζ δ := by
  obtain ⟨f,hf,hf',hh⟩ := slow_uniform_violation hρ hr
  filter_upwards [hh,suppression_factors hf hK hδ,eventually_ge_atTop (2:ℝ),
    eventually_ge_atTop (24/ε),eventually_ge_atTop (48/ζ)]
    with H hH hs h₂ he hz
  intro ν hν hl o
  have hp := unitTail_nonneg ν H
  have hu := hH ν hν o
  obtain ⟨h₁,h₃⟩ := slow_level_probabilities hν hρ hr h₂ hK hl
  obtain ⟨hs₁,hs₂,hs₃,hs₄⟩ := hs
  constructor
  · have hc : (1+ζ/2)*H ≤ (1+ζ)*H-24 := by linarith only [(div_le_iff₀ hζ).mp hz]
    exact (hu _ _ hc).trans (upper_suppression hp (hf' H) hs₁ hs₃ h₃)
  have hc : (1-2*ε)*H ≤ (1-ε)*H-24 := by linarith only [(div_le_iff₀ hε).mp he]
  exact (pow_le_pow_left₀ measureReal_nonneg
    ((measureReal_mono subset_union_left).trans (hu _ _ hc)) 2).trans
      (lower_suppression hp (unitTail_le_one _ _) hs₂ hs₄ h₁)

theorem slow_violation_choice (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ ζ : ℝ, 0 < ζ → ζ ≤ 1/2 →
      ∀ δ : ℝ, 0 < δ → ∀ᶠ S : ℝ in atTop, ∃ U : ℝ,
        ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
          ∃ H ∈ Icc S U, SmallViolations ν H ε ζ δ := by
  obtain ⟨ε₀,h₀,he⟩ := slow_record_levels hρ hr
  refine ⟨ε₀,h₀,?_⟩
  intro ε hε hε' ζ hζ hζ' δ hδ
  obtain ⟨K,hK,hh⟩ := he ζ hζ hζ'
  obtain ⟨T,ht⟩ := eventually_atTop.1 (slow_violation_levels hρ hr hε hζ hδ hK)
  filter_upwards [hh,eventually_ge_atTop T] with S hS hs
  obtain ⟨U,hU⟩ := hS
  refine ⟨U,?_⟩
  intro ν hν
  obtain ⟨H,hH,hl⟩ := hU ν hν
  exact ⟨H,hH,ht H (hs.trans hH.1) ν hν (hl ε hε')⟩

end FPP3
