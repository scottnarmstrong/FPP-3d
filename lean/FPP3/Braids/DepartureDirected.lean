module

public import FPP3.Braids.DirectedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Minimizing chords and local bounds for the departure profile
-/

public section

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


theorem localDeparture_directed (h₀ : RegularField X)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) :
    DirectedProfile (localField ν hr t z X) false (localTime r t 0) (localTime r t 1)
      (localDeparture ν r t z X) 0 (mobilityFactor L 0) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hm := worldTime_strict hr t
  refine ⟨?_,?_,?_⟩
  · intro x y
    rw [show profileBoundary false (localTime r t 0) (localTime r t 1) = localTime r t 1 from rfl,
      localDeparture,localDeparture,worldTime_local hr,departurePrice_one,departurePrice_one,
      sub_self,abs_zero,zero_mul]
  · intro s hs l hl hu x y
    have hu' : s < l := hu
    have ha := departurePrice_chord h₀.1 h₀.2.1 (hm hu') (worldTime_mem hr hl).2
      (worldPoint (localWidth ν r) z x) (worldPoint (localWidth ν r) z y)
    rw [arcCost_ordered _ hu'.le,localField_cost,localDeparture,localDeparture,← add_div]
    exact div_le_div_of_nonneg_right ha hQ.le
  intro s hs l hl hu H B hH hB hs' x hx
  have hu' : s < l := hu
  have hx' := worldTime_mem hr hs
  have hy' := worldTime_mem hr hl
  obtain ⟨w,hw⟩ := departurePrice_witness h₀.1 h₀.2.1
    (worldPoint (localWidth ν r) z x) hx'.2
  let y := localPoint (localWidth ν r) z (w (worldTime r t l))
  refine ⟨y,?_,?_⟩
  · have hh := hw.local_position h₀ hν hr hr' ht hX hc hL hx' hH hB
      (by rwa [localTime_world hr]) (by
        rw [worldPoint_distance hW]; exact mul_le_mul_of_nonneg_right hx hW.le)
      (show worldTime r t l ∈ Icc (worldTime r t s) 1 from ⟨(hm hu').le,hy'.2⟩)
    rw [← localTime_duration hr t,localTime_world hr,localTime_world hr] at hh
    exact (localPoint_norm hW z _).trans_le ((div_le_iff₀ hW).mpr hh)
  have he := hw.segment h₀.1 h₀.2.1 le_rfl (hm hu') hy'.2
  rw [hw.1] at he
  rw [arcCost_ordered _ hu'.le,localField_cost,localDeparture,localDeparture]
  unfold y
  rw [worldPoint_local hW,he,add_div]

end FPP3
