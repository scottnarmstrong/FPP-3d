module

public import FPP3.Braids.PathLocalPosition
public import FPP3.Braids.LocalAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single visit controls every position of the local path on compact windows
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


noncomputable def visitRadius (L K H B D : ℝ) :=
  mobilityFactor L K * pathScale H (B+D)

theorem visitRadius_one (L K : ℝ) (hH : 1 ≤ H) (hB : 1 ≤ B) (hD : 1 ≤ D) :
    1 ≤ visitRadius L K H B D := by
  exact one_le_mul_of_one_le_of_one_le (mobilityFactor_one _ _)
    (pathScale_one hH (by linarith only [hB,hD]))

theorem visit_time (hr : 0 < r) (hs : |(localTime r t s:ℝ)| ≤ B) (ho : |(o:ℝ)| ≤ D) :
    arcDuration s (worldTime r t o)/(r:ℝ) ≤ B+D := by
  rw [← localTime_duration hr t,localTime_world hr,arcDuration,abs_sub_comm]
  exact (abs_sub _ _).trans (add_le_add hs ho)

theorem FreeNear.local_tracks (h : FreeNear X ℓ p ξ w) (h₀ : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ)
    (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1) (ht : t ∈ Icc (0:ℚ) 1)
    (hX : GlobalEnvelope (localField ν hr t z X)) (hc : LocalCorrection (localField ν hr t z X) r L)
    (hL : 0 ≤ L) (hK : 0 ≤ K) (hξ : ξ ≤ K * localGauge ν r)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100)) (hs' : s ∈ Icc (0:ℚ) 1)
    (hH : 1 ≤ H) (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B)
    (hx : dist (w s) z ≤ H * localWidth ν r) (ha : localTime r t 0 ≤ a) (hb : b ≤ localTime r t 1)
    (hh : LocalHorizon r a b D) :
    TracksIn a b (visitRadius L K H B D) (localTrack (localWidth ν r) r t z w) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  intro o ho
  have ho' : |(o:ℝ)| ≤ D := abs_le.mpr
    ⟨hh.2.2.2.1.trans (by exact_mod_cast ho.1),(show (o:ℝ) ≤ b by exact_mod_cast ho.2).trans
      hh.2.2.2.2⟩
  have he := h.local_position h₀ hu hℓ hν hr hr' ht hX hc hL hK hξ hv hs' hH hB hs hx
    (worldTime_mem hr (Icc_subset_Icc ha hb ho))
  have hd := visit_time hr hs ho'
  have hu' := max_le (by linarith only [hh.1] : B ≤ B+D) hd
  rw [localTrack,localPoint_norm hW]
  exact ((div_le_iff₀ hW).mpr he).trans (mul_le_mul_of_nonneg_left
    (pathScale_mono H ((zero_le_one.trans hB).trans (le_max_left _ _)) hu')
    (zero_le_one.trans (mobilityFactor_one L K)))

end FPP3
