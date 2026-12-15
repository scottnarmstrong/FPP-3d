module

public import FPP3.Braids.ActiveWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The compact action estimate up to the initial or terminal time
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


theorem FreeNear.boundary_arc (h : FreeNear X ℓ p ξ w) (h₀ : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (hξ : ξ ≤ K * localGauge ν r) (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (ha : localTime r t 0 ≤ a) (hb : b ≤ localTime r t 1) (hab : a ≤ b)
    (he : a = localTime r t 0 ∨ b = localTime r t 1) (z : BraidSpace) :
    NearArc (localField ν hr t z X) a b 1 K (localTrack (localWidth ν r) r t z w) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hk := (div_le_iff₀ hQ).mpr hξ
  rcases he with rfl | rfl
  · have hh := h.prefix_arc h₀ hu hℓ (worldTime_mem hr (show b ∈ Icc
      (localTime r t 0) (localTime r t 1) from ⟨hab,hb⟩))
    have hg := hh.localize hr hW hQ t z
    rw [localTime_world hr] at hg
    exact hg.raise (hv.trans (Real.rpow_le_one hp.le hr' (by norm_num))) hk
  have hh := h.suffix_arc h₀ hu hℓ (worldTime_mem hr (show a ∈ Icc
    (localTime r t 0) (localTime r t 1) from ⟨ha,hab⟩))
  have hg := hh.localize hr hW hQ t z
  rw [localTime_world hr,localSlope_zero] at hg
  exact hg.raise zero_le_one hk

theorem FreeNear.boundary_window (h : FreeNear X ℓ p ξ w) (h₀ : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hξ : ξ ≤ K * localGauge ν r)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100)) (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist (w s) z ≤ H * localWidth ν r) (ha : localTime r t 0 ≤ a) (hb : b ≤ localTime r t 1)
    (hh : LocalHorizon r a b D)
    (hab : a ≤ b) (he : a = localTime r t 0 ∨ b = localTime r t 1) :
    LocalPathWindow (localField ν hr t z X) a b L K D (visitRadius L K H B D)
      (localTrack (localWidth ν r) r t z w) :=
  h.local_window h₀ hu hℓ hν hr hr' ht hX hc hL hK hξ hv hs' hH hB hs hx ha hb hh
    hab (Or.inr (h.boundary_arc h₀ hu hℓ hν hr hr' hξ hv ha hb hab he z))

end FPP3
