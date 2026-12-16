module

public import FPP3.Slow.SlowSuppression
public import FPP3.Slow.SlowStretch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fast crossings with a polynomial price and arbitrary inverse-power tolerance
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

theorem uniform_rate_power (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ N : ℕ, ∀ᶠ H : ℝ in atTop,
      ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
        H/2 ≤ unitRate ν H ∧ unitRate ν H ≤ H^N := by
  obtain ⟨K,α,T,hK,_,_,hh⟩ := slow_rate_growth hρ hr
  obtain ⟨N,hN⟩ := exists_nat_ge (1+α)
  refine ⟨N,?_⟩
  filter_upwards [eventually_ge_atTop T,eventually_ge_atTop K,eventually_ge_atTop (1:ℝ)]
    with H ht hk h₁ ν hν
  obtain ⟨hl,hu⟩ := (hh ν hν.record).2 H ht
  have hp := zero_lt_one.trans_le h₁
  refine ⟨hl,hu.trans ?_⟩
  calc
    K * H^α ≤ H * H^α := mul_le_mul_of_nonneg_right hk (by positivity)
    _ = H^(1+α) := by rw [Real.rpow_add hp,Real.rpow_one]
    _ ≤ H^(N:ℝ) := Real.rpow_le_rpow_of_exponent_le h₁ hN
    _ = H^N := Real.rpow_natCast _ _

theorem SlowLaw.fast_power (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ N : ℕ, ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε : ℝ, 0 < ε → ε ≤ ε₀ → ∀ Λ ∈ Ioc (0:ℝ) 1,
      ∀ ζ : ℝ, 0 < ζ → ζ ≤ Λ/4 → ∀ K : ℕ, ∀ S : ℝ,
      ∃ U : ℝ, ∀ ν : ProbabilityMeasure RationalField, SlowBase ν ρ →
        ∃ H : ℝ, S ≤ H ∧ H ≤ U ∧ 128 ≤ H ∧
        0 < unitTail ν H ∧ H/2 ≤ -Real.log (unitTail ν H) ∧ -Real.log (unitTail ν H) ≤ H^N ∧
        SlowFastCrossing ν H ε ζ (H^K)⁻¹ Λ := by
  have hr' : ρ ≤ 1/3 := by linarith
  obtain ⟨N,hN⟩ := uniform_rate_power hρ hr'
  obtain ⟨ε₀,h₀,he⟩ := slow_record_levels hρ hr'
  refine ⟨N,ε₀,h₀,?_⟩
  intro ε hε hε' Λ hΛ ζ hζ hζ' K S
  obtain ⟨c,hc,hh⟩ := he ζ hζ (by linarith only [hΛ.2,hζ'])
  obtain ⟨T,ht⟩ := eventually_atTop.1
    ((slow_power_violations hρ hr' hε hζ K hc).and hN)
  obtain ⟨s,⟨hs,ht',hs'⟩,U,hU⟩ :=
    (((eventually_ge_atTop S).and ((eventually_ge_atTop T).and
      (eventually_ge_atTop (128:ℝ)))).and hh).exists
  refine ⟨U,?_⟩
  intro ν hν
  obtain ⟨H,hH,hl⟩ := hU _ hν.record
  obtain ⟨h₁,hu⟩ := ht H (ht'.trans hH.1)
  obtain ⟨h₂,h₃⟩ := hu ν hν
  have hp := hs'.trans hH.1
  have h₀ : 0 < H := by linarith only [hp]
  exact ⟨H,hs.trans hH.1,hH.2,hp,hν.record.tail_positive hρ hr' H,h₂,h₃,
    hν.narrow_meeting hp hΛ hζ' (by positivity) (h₁ _ hν.record (hl ε hε'))⟩

end FPP3
