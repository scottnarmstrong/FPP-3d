module

public import FPP3.Braids.ArrivalDirected
public import FPP3.Braids.DepartureDirected
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One local comparison principle for both arrivals and free departures
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {f : ℚ → BraidSpace → ℝ} {a₃ b₃ : ℚ}


noncomputable def sitePrice (ν : ProbabilityMeasure RationalField) (r t : ℚ)
    (z : BraidSpace) (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (σ : Bool) :=
  if σ then localArrival ν r t z X ℓ p else localDeparture ν r t z X

theorem sitePrice_directed (h₀ : RegularField X)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hℓ : 0 ≤ ℓ) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (p : BraidSpace) (σ : Bool) :
    DirectedProfile (localField ν hr t z X) σ (localTime r t 0) (localTime r t 1)
      (sitePrice ν r t z X ℓ p σ) ((r:ℝ)^((21:ℝ)/100)) (mobilityFactor L 0) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  cases σ
  · exact (localDeparture_directed h₀ hν hr hr' ht hX hc hL).raise (by positivity) le_rfl
  exact (localArrival_directed h₀ hν hr hr' ht hX hc hL hℓ hv p).raise hv le_rfl

theorem sitePrice_continuous_space (h₀ : RegularField X) (hℓ : 0 ≤ ℓ)
    (ν : ProbabilityMeasure RationalField) (r t : ℚ) (z p : BraidSpace) (σ : Bool) (s : ℚ) :
    Continuous (sitePrice ν r t z X ℓ p σ s) := by
  have hh : Continuous (worldPoint (localWidth ν r) z) :=
    by
      unfold worldPoint
      fun_prop
  cases σ
  · exact ((departurePrice_continuous h₀.2.1 (worldTime r t s)).comp hh).div_const _
  exact ((arrivalPrice_continuous h₀.2.1 hℓ p (worldTime r t s)).comp hh).div_const _

end FPP3
