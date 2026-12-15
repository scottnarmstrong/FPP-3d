module

public import FPP3.Braids.ArcMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform spatial localization of both boundary optimizers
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem coupled_profile_radius (hw : Arrives X ℓ p a x w) (hz : Departs X a x w')
    (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R) :
    TracksIn 0 a (gateRadius ℓ p R K) w ∧ TracksIn a 1 (gateRadius ℓ p R K) w' := by
  have ha := hw.join hz hr.1 ht
  have he : throughPrice X ℓ p a x ≤ gateBudget ℓ p R K := by
    have hh := throughPrice_budget hr.1 hr.2.1 h (zero_le_one.trans hK)
      (zero_le_one.trans hℓ) ht p hx
    unfold gateBudget
    linarith only [hh,norm_nonneg p]
  have hb := priced_confinement h hK hℓ (ha.raise (sub_le_sub he le_rfl))
  constructor
  · intro t hu
    have hh := hb t ⟨hu.1,hu.2.trans ht.2⟩
    rwa [pathSplice_left _ _ _ hu.2] at hh
  intro t hu
  have hh := hb t ⟨ht.1.trans hu.1,hu.2⟩
  rwa [pathSplice_right (hw.1.trans hz.1.symm) hu.1] at hh

theorem Arrives.radius (hw : Arrives X ℓ p a x w) (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R) :
    TracksIn 0 a (gateRadius ℓ p R K) w := by
  obtain ⟨z,hz⟩ := departurePrice_witness hr.1 hr.2.1 x ht.2
  exact (coupled_profile_radius hw hz hr h hK hℓ ht hx).1

theorem Departs.radius (hw : Departs X a x w) (hr : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (ht : a ∈ Icc (0:ℚ) 1) (hx : ‖x‖ ≤ R)
    (p : BraidSpace) : TracksIn a 1 (gateRadius ℓ p R K) w := by
  obtain ⟨z,hz⟩ := arrivalPrice_witness hr.1 hr.2.1 (zero_le_one.trans hℓ) p x ht.1
  exact (coupled_profile_radius hz hw hr h hK hℓ ht hx).2

end FPP3
