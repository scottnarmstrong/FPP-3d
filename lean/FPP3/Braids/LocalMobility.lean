module

public import FPP3.Braids.ArcEndpointResidual
public import FPP3.Braids.PathGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local displacement at every rational distance from either endpoint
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


theorem ArcTrial.residual (h : ArcTrial w a b s H B M) (hw : ArcWindow r a b s B)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hK : 0 ≤ K) (hn : NearArc X a b v K w)
    (hr : 0 < r) (hv : v ≤ (r:ℝ)^((21:ℝ)/100)) (he : ArcEnds a b s l)
    (ht : t ∈ Icc a b) (hu : arcDuration s l ≤ 1/(r:ℝ)) :
    ∃ d : ℝ, 2*dist (w s) (w t) ≤ pathDoubling*M*arcScale H B s t + d ∧
      d^2 ≤ arcAllowance L K * (M*(arcScale H B s t)^2) := by
  have hp := zero_le_one.trans (arcScale_one h.1 B s t)
  have hm := zero_le_one.trans h.2.2.1
  have hd := zero_le_one.trans pathDoubling_one
  have hh : 0 ≤ pathDoubling*M*arcScale H B s t := by positivity
  rcases eq_or_ne s t with rfl | hst
  · have ha := arcAllowance_nonneg hL hK
    refine ⟨0,?_,?_⟩
    · simpa using hh
    rw [zero_pow (by decide : 2 ≠ 0)]
    positivity
  rcases le_total (2*arcDuration s t) (arcDuration s l) with hl | hl
  · exact h.midpoint hw hc hL hK hn he ht hst hl
  exact ⟨2*dist (w s) (w t),le_add_of_nonneg_left hh,h.endpoint hw hc hL hK hn hr hv he ht hst hl hu⟩

theorem NearArc.displacement (hn : NearArc X a b v K w) (hX : GlobalEnvelope X)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hK : 0 ≤ K)
    (hr : 0 < r) (hv : v ≤ (r:ℝ)^((21:ℝ)/100))
    (hw : ArcWindow r a b s B) (he : ArcEnds a b s l)
    (hu : (b:ℝ)-a ≤ 1/(r:ℝ)) (hH : 1 ≤ H) (hx : ‖w s‖ ≤ H) :
    ∀ t ∈ Icc a b, dist (w s) (w t) ≤ pathBoost (arcAllowance L K) * arcScale H B s t := by
  by_cases hab : a ≤ b
  case neg => exact fun t ht => (hab (ht.1.trans ht.2)).elim
  refine path_maximal (nonempty_Icc.mpr hab) (hn.ratio_bounded hX hab hH B s)
    (fun t _ => zero_lt_one.trans_le (arcScale_one hH B s t)) ?_
  intro M hm hm' t ht
  have hh : ArcTrial w a b s H B M := ⟨hH,hw.1,hm,hx,hm'⟩
  exact hh.residual hw hc hL hK hn hr hv he ht ((he.width hab).trans_le hu)

noncomputable def mobilityFactor (L K : ℝ) := 1 + pathBoost (arcAllowance L K)

theorem mobilityFactor_one (L K : ℝ) : 1 ≤ mobilityFactor L K :=
  le_add_of_nonneg_right (zero_le_one.trans (pathBoost_one _))

theorem NearArc.position (hn : NearArc X a b v K w) (hX : GlobalEnvelope X)
    (hc : LocalCorrection X r L) (hL : 0 ≤ L) (hK : 0 ≤ K)
    (hr : 0 < r) (hv : v ≤ (r:ℝ)^((21:ℝ)/100))
    (hw : ArcWindow r a b s B) (he : ArcEnds a b s l)
    (hu : (b:ℝ)-a ≤ 1/(r:ℝ)) (hH : 1 ≤ H) (hx : ‖w s‖ ≤ H)
    (ht : t ∈ Icc a b) :
    ‖w t‖ ≤ mobilityFactor L K * arcScale H B s t := by
  have hd := hn.displacement hX hc hL hK hr hv hw he hu hH hx t ht
  have hh := dist_triangle (w t) (w s) 0
  rw [dist_zero_right,dist_zero_right,dist_comm (w t)] at hh
  have he' : ‖w s‖ ≤ arcScale H B s t :=
    hx.trans (pathScale_base H ((arcDuration_nonneg _ _).trans (le_max_right _ _)))
  unfold mobilityFactor
  linarith only [hd,hh,he']

end FPP3
