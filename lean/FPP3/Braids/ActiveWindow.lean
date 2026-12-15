module

public import FPP3.Braids.ActiveTrack
public import FPP3.Braids.LocalPathWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-sided local action and modulus for a near path through a prescribed region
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


theorem FreeNear.local_window (h : FreeNear X ℓ p ξ w) (h₀ : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hξ : ξ ≤ K * localGauge ν r)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100)) (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist (w s) z ≤ H * localWidth ν r) (ha : localTime r t 0 ≤ a) (hb : b ≤ localTime r t 1)
    (hh : LocalHorizon r a b D)
    (hab : a ≤ b) (he : 1 ≤ (b:ℝ)-a ∨
      NearArc (localField ν hr t z X) a b 1 K (localTrack (localWidth ν r) r t z w)) :
    LocalPathWindow (localField ν hr t z X) a b L K D (visitRadius L K H B D)
      (localTrack (localWidth ν r) r t z w) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have he' := ((h.chord h₀ hu hℓ).localize hr hW hQ t z).restrict ha hb
  have hw := h.local_tracks h₀ hu hℓ hν hr hr' ht hX hc hL hK hξ hv hs' hH hB hs hx ha hb hh
  exact (he'.raise ((div_le_iff₀ hQ).mpr hξ)).window_control hc hL hK hh hab
    (visitRadius_one _ _ hH hB hh.1) hw he

theorem FreeNear.compact_window (h : FreeNear X ℓ p ξ w) (h₀ : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hξ : ξ ≤ K * localGauge ν r)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100)) (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist (w s) z ≤ H * localWidth ν r) (ha : localTime r t 0 ≤ a) (hb : b ≤ localTime r t 1)
    (hh : LocalHorizon r a b D)
    (he : 1 ≤ (b:ℝ)-a) :
    LocalPathWindow (localField ν hr t z X) a b L K D (visitRadius L K H B D)
      (localTrack (localWidth ν r) r t z w) :=
  h.local_window h₀ hu hℓ hν hr hr' ht hX hc hL hK hξ hv hs' hH hB hs hx ha hb hh
    (by exact_mod_cast sub_nonneg.mp (zero_le_one.trans he)) (Or.inl he)

end FPP3
