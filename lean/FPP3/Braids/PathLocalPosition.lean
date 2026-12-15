module

public import FPP3.Braids.ArcLocalPosition
public import FPP3.Braids.FreeNearArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two-sided displacement for full paths and optimal profile paths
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


theorem FreeNear.local_position (h : FreeNear X ℓ p ξ w) (h₀ : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hξ : ξ ≤ K * localGauge ν r)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100)) (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist (w s) z ≤ H * localWidth ν r) (ho : o ∈ Icc (0:ℚ) 1) :
    dist (w o) z ≤ mobilityFactor L K * pathScale H (max B (arcDuration s o/(r:ℝ))) *
      localWidth ν r := by
  rcases le_total o s with he | he
  · exact (h.prefix_arc h₀ hu hℓ hs').local_position hν hr hr' ht hX hc hL hK hξ hv
      le_rfl hs'.2 (l:=0) (Or.inr ⟨rfl,rfl⟩) hH hB hs hx ⟨ho.1,he⟩
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  exact (h.suffix_arc h₀ hu hℓ hs').local_position hν hr hr' ht hX hc hL hK hξ
    (by rw [localSlope_zero];positivity) hs'.1 le_rfl (l:=1) (Or.inl ⟨rfl,rfl⟩)
    hH hB hs hx ⟨he,ho.2⟩

theorem Arrives.local_position (h : Arrives X ℓ p s x w) (h₀ : RegularField X) (hℓ : 0 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist x z ≤ H * localWidth ν r) (ho : o ∈ Icc (0:ℚ) s) :
    dist (w o) z ≤ mobilityFactor L 0 * pathScale H (max B (arcDuration s o/(r:ℝ))) *
      localWidth ν r := by
  have hn := (h.pricedArc h₀.1 h₀.2.1 hℓ le_rfl).near
  exact hn.local_position hν hr hr' ht hX hc hL le_rfl (by rw [zero_mul]) hv
    le_rfl hs'.2 (l:=0) (Or.inr ⟨rfl,rfl⟩) hH hB hs (by rwa [h.1]) ho

theorem Departs.local_position (h : Departs X s x w) (h₀ : RegularField X)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist x z ≤ H * localWidth ν r) (ho : o ∈ Icc s (1:ℚ)) :
    dist (w o) z ≤ mobilityFactor L 0 * pathScale H (max B (arcDuration s o/(r:ℝ))) *
      localWidth ν r := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hn := (h.pricedArc h₀.1 h₀.2.1 le_rfl).near
  exact hn.local_position hν hr hr' ht hX hc hL le_rfl (by rw [zero_mul])
    (by rw [localSlope_zero];positivity) hs'.1 le_rfl (l:=1) (Or.inl ⟨rfl,rfl⟩)
    hH hB hs (by rwa [h.1]) ho

end FPP3
