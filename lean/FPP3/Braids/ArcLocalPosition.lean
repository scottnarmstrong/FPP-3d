module

public import FPP3.Braids.LocalMobility
public import FPP3.Braids.LocalHorizonTimes
public import FPP3.Braids.LocalSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A displacement bound for original paths in the units of any regular site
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


theorem ArcEnds.localTime (he : ArcEnds a b s l) (r t : ℚ) :
    ArcEnds (localTime r t a) (localTime r t b) (localTime r t s) (localTime r t l) := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact Or.inl ⟨rfl,rfl⟩
  exact Or.inr ⟨rfl,rfl⟩

theorem NearArc.local_position (hn : NearArc X a b v ξ w)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hξ : ξ ≤ K * localGauge ν r)
    (hv : localSlope ν r v ≤ (r:ℝ)^((21:ℝ)/100))
    (ha : 0 ≤ a) (hb : b ≤ 1) (he : ArcEnds a b s l)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist (w s) z ≤ H * localWidth ν r) (hu : o ∈ Icc a b) :
    dist (w o) z ≤ mobilityFactor L K * pathScale H (max B (arcDuration s o/(r:ℝ))) *
      localWidth ν r := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hh := (hn.localize hr hW hQ t z).raise le_rfl ((div_le_iff₀ hQ).mpr hξ)
  have he' : ‖localTrack (localWidth ν r) r t z w (localTime r t s)‖ ≤ H := by
    rw [localTrack_at hr,localPoint_norm hW]
    exact (div_le_iff₀ hW).mpr hx
  have hd := hh.position hX hc hL hK hr hv (localTime_window hr ht ha hb hB hs)
    (he.localTime r t) (localTime_short hr t ha hb) hH he' (localTime_mem hr t hu)
  rw [localTrack_at hr,localPoint_norm hW,arcScale,localTime_duration hr] at hd
  exact (div_le_iff₀ hW).mp hd

theorem localSlope_zero (ν : ProbabilityMeasure RationalField) (r : ℝ) :
    localSlope ν r 0 = 0 := by
  rw [localSlope,zero_mul,zero_div]

end FPP3
